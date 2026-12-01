codeunit 50101 "Process AS400 Data"
{
    trigger OnRun()
    var
        AS400Data: Record AS400DataImport;
        // SalesDocList: List of [Code[20]];
        SalesDocList: List of [Code[20]];
    begin
        AS400Data.Reset();
        AS400Data.SetCurrentKey(TradeIDYr, TradeID, TradeVerison, "Side (A/V)", CustCode, CustSite, UNIQUE_ID);
        AS400Data.SetRange("Invoice Created", false);
        if AS400Data.FindSet() then
            repeat
                if ((TradeID = '') or (TradeIDYr = 0) or (SideAV = '') or (CustomerCode = '') or (CustomerSite = '') or (TradeVerison = '') or (UniqueID = '')) or
                ((TradeID <> AS400Data.TradeID) or (TradeIDYr <> AS400Data.TradeIDYr) or (SideAV <> AS400Data."Side (A/V)") or (CustomerCode <> AS400Data.CustCode) or (CustomerSite <> AS400Data.CustSite)
                or (TradeVerison <> AS400Data.TradeVerison) or (UniqueID <> AS400Data.UNIQUE_ID)) then
                    ProcessEntry(AS400Data, SalesDocList);
            until AS400Data.Next() = 0;
        PostSalesDocument(SalesDocList);
    end;

    var
        GLSetup: Record "General Ledger Setup";
        SalesReceivablesSetup: Record "Sales & Receivables Setup";
        SalesHeader: Record "Sales Header";
        noseriesCu: Codeunit "No. Series";
        SalesPost: Codeunit "Sales-Post";
        TradeIDYr: Integer;
        TradeID: Code[20];
        SideAV: Code[10];
        TradeVerison: Code[10];
        CustomerCode: Code[20];
        CustomerSite: Code[20];
        UniqueID: Code[50];

    procedure ProcessEntry(var pAS400Data: Record AS400DataImport; var SalesDocList: List of [Code[20]])
    var
        SplitbrokerageAmt: Decimal;
        As400Invoiceprocess: Record AS400DataImport;
    begin
        // Clear(SalesHeader);
        GLSetup.Get();
        SalesReceivablesSetup.Get();
        SalesReceivablesSetup.TestField("AS400 Sales Invoice Nos");
        SalesReceivablesSetup.TestField("AS400 Posted Sales Invoice Nos");
        SalesReceivablesSetup.TestField("Posting Description Prefix");
        SalesReceivablesSetup.TestField("Currency Dimension");

        if not CheckData(pAS400Data) then begin
            As400Invoiceprocess.Reset();
            As400Invoiceprocess.SetRange(TradeIDYr, pAS400Data.TradeIDYr);
            As400Invoiceprocess.SetRange(TradeID, pAS400Data.TradeID);
            As400Invoiceprocess.SetRange("Side (A/V)", pAS400Data."Side (A/V)");
            As400Invoiceprocess.SetRange("Invoice Created", false);
            As400Invoiceprocess.SetRange(TradeVerison, pAS400Data.TradeVerison);
            As400Invoiceprocess.SetRange(CustCode, pAS400Data.CustCode);
            As400Invoiceprocess.SetRange(CustSite, pAS400Data.CustSite);
            As400Invoiceprocess.SetRange(UNIQUE_ID, pAS400Data.UNIQUE_ID);
            if As400Invoiceprocess.FindSet() then
                repeat
                    //Insert Sales Header
                    if ((TradeID = '') or (TradeIDYr = 0) or (SideAV = '') or (CustomerCode = '') or (CustomerSite = '') or (TradeVerison = '') or (UniqueID = '')) or
                        ((TradeID <> As400Invoiceprocess.TradeID) or (TradeIDYr <> As400Invoiceprocess.TradeIDYr) or (SideAV <> As400Invoiceprocess."Side (A/V)") or (CustomerCode <> As400Invoiceprocess.CustCode) or (CustomerSite <> As400Invoiceprocess.CustSite)
                        or (TradeVerison <> As400Invoiceprocess.TradeVerison) or (UniqueID <> As400Invoiceprocess.UNIQUE_ID)) then
                        InsertHeaderDetail(As400Invoiceprocess, SalesHeader, SalesDocList);

                    //Insert Sales line 
                    if As400Invoiceprocess."Split Broker1" = '' then
                        InsertLineDetail(As400Invoiceprocess, SalesHeader, As400Invoiceprocess.brokerage, As400Invoiceprocess.Desk, As400Invoiceprocess.Broker)
                    else begin
                        SplitbrokerageAmt := (As400Invoiceprocess.brokerage * As400Invoiceprocess."Split Percentage1") / 100;
                        InsertLineDetail(As400Invoiceprocess, SalesHeader, SplitbrokerageAmt, As400Invoiceprocess."Split Desk1", As400Invoiceprocess."Split Broker1");

                        if As400Invoiceprocess."Split Broker2" <> '' then begin
                            SplitbrokerageAmt := (As400Invoiceprocess.brokerage * As400Invoiceprocess."Split Percentage2") / 100;
                            InsertLineDetail(As400Invoiceprocess, SalesHeader, SplitbrokerageAmt, As400Invoiceprocess."Split Desk2", As400Invoiceprocess."Split Broker2");

                            if As400Invoiceprocess."Split Broker3" <> '' then begin
                                SplitbrokerageAmt := (As400Invoiceprocess.brokerage * As400Invoiceprocess."Split Percentage3") / 100;
                                InsertLineDetail(As400Invoiceprocess, SalesHeader, SplitbrokerageAmt, As400Invoiceprocess."Split Desk3", As400Invoiceprocess."Split Broker3");

                                if As400Invoiceprocess."Split Broker4" <> '' then begin
                                    SplitbrokerageAmt := (As400Invoiceprocess.brokerage * As400Invoiceprocess."Split Percentage4") / 100;
                                    InsertLineDetail(As400Invoiceprocess, SalesHeader, SplitbrokerageAmt, As400Invoiceprocess."Split Desk4", As400Invoiceprocess."Split Broker4");

                                    if As400Invoiceprocess."Split Broker5" <> '' then begin
                                        SplitbrokerageAmt := (As400Invoiceprocess.brokerage * As400Invoiceprocess."Split Percentage5") / 100;
                                        InsertLineDetail(As400Invoiceprocess, SalesHeader, SplitbrokerageAmt, As400Invoiceprocess."Split Desk5", As400Invoiceprocess."Split Broker5");
                                    end;
                                end;
                            end;
                        end;
                    end;

                    As400Invoiceprocess."Invoice Created" := true;
                    As400Invoiceprocess."Invoice Created DateTime" := CurrentDateTime;
                    As400Invoiceprocess."Sales Document No." := SalesHeader."No.";
                    As400Invoiceprocess.Modify();

                    TradeIDYr := As400Invoiceprocess.TradeIDYr;
                    TradeID := As400Invoiceprocess.TradeID;
                    SideAV := As400Invoiceprocess."Side (A/V)";
                    CustomerCode := As400Invoiceprocess.CustCode;
                    CustomerSite := As400Invoiceprocess.CustSite;
                    TradeVerison := As400Invoiceprocess.TradeVerison;
                    UniqueID := As400Invoiceprocess.UNIQUE_ID;
                until As400Invoiceprocess.Next() = 0;

            // Commit();
        end;
    end;

    procedure CheckData(var pAS400Data: Record AS400DataImport): Boolean
    var
        //START TA-MP 25/09/2025
        SalesRecSetup: Record "Sales & Receivables Setup";
        DimValue: Record "Dimension Value";
        DimCode: Code[20];
        DimValueCode1: Code[20];
        DimValueCode2: Code[20];
        //END TA-MP 25/09/2025
        ItemRec: Record Item;
        CustomerRec: Record Customer;
        CurrencyRec: Record Currency;
        AS400InvoiceCheck: Record AS400DataImport;
        ErrorMsg: Text;
        IsError: Boolean;
        T0001: Label '%1 is blank.';
        T0002: Label '%1 is mismatched.';
        T0003: Label '%1 %2 is mismatched.';
        T0004: Label '';
    begin
        ErrorMsg := '';
        IsError := false;

        //Check Duplicate Entry
        AS400InvoiceCheck.Reset();
        AS400InvoiceCheck.SetRange(TradeIDYr, pAS400Data.TradeIDYr);
        AS400InvoiceCheck.SetRange(TradeID, pAS400Data.TradeID);
        AS400InvoiceCheck.SetRange("Side (A/V)", pAS400Data."Side (A/V)");
        AS400InvoiceCheck.SetRange("Invoice Created", true);
        AS400InvoiceCheck.SetRange(TradeVerison, pAS400Data.TradeVerison);
        AS400InvoiceCheck.SetRange(CustCode, pAS400Data.CustCode);
        AS400InvoiceCheck.SetRange(CustSite, pAS400Data.CustSite);
        AS400InvoiceCheck.SetRange(UNIQUE_ID, pAS400Data.UNIQUE_ID);
        if AS400InvoiceCheck.FindSet() then begin
            if AS400InvoiceCheck."Posted Sales Invoice No." <> '' then
                ErrorMsg := StrSubstNo('Trade ID Invoice %1 already created ', AS400InvoiceCheck."Posted Sales Invoice No.")
            else if AS400InvoiceCheck."Posted Sales Cr Memo No." <> '' then
                ErrorMsg := StrSubstNo('Trade ID Cr Memo %1 already created ', AS400InvoiceCheck."Posted Sales Invoice No.")
            else
                ErrorMsg := StrSubstNo('Trade ID already created with document %1 ', AS400InvoiceCheck."Sales Document No.")
        end;

        //Validate Data
        AS400InvoiceCheck.Reset();
        AS400InvoiceCheck.SetRange(TradeIDYr, pAS400Data.TradeIDYr);
        AS400InvoiceCheck.SetRange(TradeID, pAS400Data.TradeID);
        AS400InvoiceCheck.SetRange("Side (A/V)", pAS400Data."Side (A/V)");
        AS400InvoiceCheck.SetRange("Invoice Created", false);
        AS400InvoiceCheck.SetRange(TradeVerison, pAS400Data.TradeVerison);
        AS400InvoiceCheck.SetRange(CustCode, pAS400Data.CustCode);
        AS400InvoiceCheck.SetRange(CustSite, pAS400Data.CustSite);
        AS400InvoiceCheck.SetRange(UNIQUE_ID, pAS400Data.UNIQUE_ID);
        if AS400InvoiceCheck.FindSet() then
            repeat
                if ErrorMsg = '' then begin
                    if AS400InvoiceCheck.ProductCode <> '' then begin
                        if AS400InvoiceCheck."Split Broker1" = '' then begin
                            if not ItemRec.Get(AS400InvoiceCheck.ProductCode + ' ' + AS400InvoiceCheck.Desk) then
                                ErrorMsg := ErrorMsg + StrSubstNo(T0003, AS400InvoiceCheck.FieldCaption("ProductCode"), AS400InvoiceCheck.ProductCode + ' ' + AS400InvoiceCheck.Desk);
                        end else begin
                            if not ItemRec.Get(AS400InvoiceCheck.ProductCode + ' ' + AS400InvoiceCheck."Split Desk1") then
                                ErrorMsg := ErrorMsg + StrSubstNo(T0003, AS400InvoiceCheck.FieldCaption("ProductCode"), AS400InvoiceCheck.ProductCode + ' ' + AS400InvoiceCheck."Split Desk1");
                            if AS400InvoiceCheck."Split Broker2" <> '' then begin
                                if not ItemRec.Get(AS400InvoiceCheck.ProductCode + ' ' + AS400InvoiceCheck."Split Desk2") then
                                    ErrorMsg := ErrorMsg + StrSubstNo(T0003, AS400InvoiceCheck.FieldCaption("ProductCode"), AS400InvoiceCheck.ProductCode + ' ' + AS400InvoiceCheck."Split Desk2");
                                if AS400InvoiceCheck."Split Broker3" <> '' then begin
                                    if not ItemRec.Get(AS400InvoiceCheck.ProductCode + ' ' + AS400InvoiceCheck."Split Desk3") then
                                        ErrorMsg := ErrorMsg + StrSubstNo(T0003, AS400InvoiceCheck.FieldCaption("ProductCode"), AS400InvoiceCheck.ProductCode + ' ' + AS400InvoiceCheck."Split Desk3");
                                    if AS400InvoiceCheck."Split Broker4" <> '' then begin
                                        if not ItemRec.Get(AS400InvoiceCheck.ProductCode + ' ' + AS400InvoiceCheck."Split Desk4") then
                                            ErrorMsg := ErrorMsg + StrSubstNo(T0003, AS400InvoiceCheck.FieldCaption("ProductCode"), AS400InvoiceCheck.ProductCode + ' ' + AS400InvoiceCheck."Split Desk4");
                                        if AS400InvoiceCheck."Split Broker5" <> '' then begin
                                            if not ItemRec.Get(AS400InvoiceCheck.ProductCode + ' ' + AS400InvoiceCheck."Split Desk5") then
                                                ErrorMsg := ErrorMsg + StrSubstNo(T0003, AS400InvoiceCheck.FieldCaption("ProductCode"), AS400InvoiceCheck.ProductCode + ' ' + AS400InvoiceCheck."Split Desk5");
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end else
                        ErrorMsg := ErrorMsg + StrSubstNo(T0001, AS400InvoiceCheck.FieldCaption("ProductCode"));

                    if AS400InvoiceCheck.CustCode <> '' then begin
                        if not CustomerRec.get(AS400InvoiceCheck.CustCode + '-' + AS400InvoiceCheck.CustSite) then
                            ErrorMsg := ErrorMsg + StrSubstNo(T0002, AS400InvoiceCheck.FieldCaption("CustCode"));
                    end else
                        ErrorMsg := ErrorMsg + StrSubstNo(T0001, AS400InvoiceCheck.FieldCaption("CustCode"));

                    if AS400InvoiceCheck.brokerageCurrency <> '' then begin
                        if not CurrencyRec.get(AS400InvoiceCheck.brokerageCurrency) then
                            if GLSetup."LCY Code" <> AS400InvoiceCheck.brokerageCurrency then
                                ErrorMsg := ErrorMsg + StrSubstNo(T0002, AS400InvoiceCheck.FieldCaption("brokerageCurrency"));
                    end else
                        ErrorMsg := ErrorMsg + StrSubstNo(T0001, AS400InvoiceCheck.FieldCaption("brokerageCurrency"));
                    if AS400InvoiceCheck.DealCurrency1 = '' then
                        ErrorMsg := ErrorMsg + StrSubstNo(T0001, AS400InvoiceCheck.FieldCaption("DealCurrency1"));
                    if (AS400InvoiceCheck."DealCurrency1" <> '') and (AS400InvoiceCheck."DealCurrency2" <> '') then begin
                        if GetCurrencyDimCodes(AS400InvoiceCheck, SalesRecSetup, DimCode, DimValueCode1, DimValueCode2) then begin
                            if not (DimValue.Get(DimCode, DimValueCode1) or DimValue.Get(DimCode, DimValueCode2)) then
                                ErrorMsg += StrSubstNo(
                                    'Combination of %1 and %2 not found in Dimension %3.',
                                    AS400InvoiceCheck."DealCurrency1",
                                    AS400InvoiceCheck."DealCurrency2",
                                    DimCode);
                        end else
                            ErrorMsg += 'Currency Dimension is not defined in Sales & Receivables Setup.';
                    end;
                end;
                if ErrorMsg <> '' then begin
                    AS400InvoiceCheck."Error Description" := CopyStr(ErrorMsg, 1, 1024);
                    AS400InvoiceCheck.Modify();
                    IsError := true;
                end else begin
                    AS400InvoiceCheck."Error Description" := '';
                    AS400InvoiceCheck.Modify();
                    // exit(false);
                end;
            until AS400InvoiceCheck.Next() = 0;
        exit(IsError);
    end;

    local procedure InsertHeaderDetail(var AS400Data: Record AS400DataImport; var SalesHeader: Record "Sales Header"; var SalesDocList: List of [Code[20]])
    var
        RecAS400Data: Record AS400DataImport;
        CustLedgerEntry: Record "Cust. Ledger Entry";
        BrokerageAmt: Decimal;
        SalesRecSetup: Record "Sales & Receivables Setup";
        DimValue: Record "Dimension Value";
        DimValueCode1: Code[20];
        DimValueCode2: Code[20];
        DimCode: Code[20];

    begin
        // TradeIDYr, TradeID, "Side (A/V)", CustCode, CustSite
        RecAS400Data.Reset();
        RecAS400Data.SetRange(TradeIDYr, AS400Data.TradeIDYr);
        RecAS400Data.SetRange(TradeID, AS400Data.TradeID);
        RecAS400Data.SetRange("Side (A/V)", AS400Data."Side (A/V)");
        RecAS400Data.SetRange(CustCode, AS400Data.CustCode);
        RecAS400Data.SetRange(CustSite, AS400Data.CustSite);
        RecAS400Data.SetRange(TradeVerison, AS400Data.TradeVerison);
        RecAS400Data.SetRange("Invoice Created", false);
        RecAS400Data.SetRange(UNIQUE_ID, AS400Data.UNIQUE_ID);
        if RecAS400Data.FindSet() then begin
            RecAS400Data.CalcSums(brokerage);
            BrokerageAmt := RecAS400Data.brokerage;
        end;

        SalesHeader.Init();
        if BrokerageAmt > 0 then
            SalesHeader."Document Type" := SalesHeader."Document Type"::Invoice
        else
            SalesHeader."Document Type" := SalesHeader."Document Type"::"Credit Memo";
        SalesHeader."No." := noseriesCu.GetNextNo(SalesReceivablesSetup."AS400 Sales Invoice Nos", SalesHeader."Posting Date");
        SalesHeader.Insert(true);
        SalesHeader.Validate("Sell-to Customer No.", AS400Data.CustCode + '-' + AS400Data.CustSite);
        SalesHeader.Validate("External Document No.", AS400Data.VoucherID);
        SalesHeader.Validate("Posting Date", DMY2Date(AS400Data.PostDayTrade, AS400Data.PostMthTrade, AS400Data.PostYrTrade));
        SalesHeader.Validate(TradeIDYr, AS400Data.TradeIDYr);
        if GLSetup."LCY Code" <> AS400Data.brokerageCurrency then begin
            SalesHeader.Validate("Currency Code", AS400Data.brokerageCurrency);
            SalesHeader.Validate("Currency Factor", AS400Data.broCurrToUSD / AS400Data.USDToCenterCurrency); //AS400Data.USDToCenterCurrency / AS400Data.broCurrToUSD
        end;
        SalesHeader.Validate("Prices Including VAT", true);
        // TradeIDYr, TradeID, "Side (A/V)", CustCode, CustSite
        SalesHeader.Validate(TradeID, AS400Data.TradeID);
        //Start MP-10/12/2025
        SalesHeader.Validate(UNIQUE_ID, AS400Data.UNIQUE_ID);
        //End 
        SalesHeader.Validate(CustCode, AS400Data.CustCode);
        SalesHeader.Validate(CustSite, AS400Data.CustSite);
        SalesHeader.Validate("Side (A/V)", AS400Data."Side (A/V)");
        SalesHeader.TradeVerison := AS400Data.TradeVerison;
        SalesHeader.Validate("AS400 Invoice", true);
        SalesHeader.Validate("Posting No. Series", SalesReceivablesSetup."AS400 Posted Sales Invoice Nos");
        if AS400Data.LinkVerison <> '' then begin
            CustLedgerEntry.SetRange(TradeID, AS400Data.TradeID);
            CustLedgerEntry.SetRange(TradeIDYr, AS400Data.TradeIDYr);
            CustLedgerEntry.SetRange("Side (A/V)", AS400Data."Side (A/V)");
            CustLedgerEntry.SetRange(CustCode, AS400Data.CustCode);
            CustLedgerEntry.SetRange(CustSite, AS400Data.CustSite);
            CustLedgerEntry.SetRange("AS400 Invoice", true);
            CustLedgerEntry.SetRange(TradeVerison, AS400Data.LinkVerison);
            CustLedgerEntry.SetRange(UNIQUE_ID, AS400Data.UNIQUE_ID); //Meena
            if CustLedgerEntry.FindSet() then begin
                CustLedgerEntry.CalcFields("Remaining Amount");
                if CustLedgerEntry."Remaining Amount" <> 0 then begin
                    SalesHeader.Validate("Applies-to Doc. Type", CustLedgerEntry."Document Type");
                    SalesHeader.Validate("Applies-to Doc. No.", CustLedgerEntry."Document No.");
                end;
            end;
        end;
        //START TA-MP 25/09/2025 #Insert Header with update Dimension
        if GetCurrencyDimCodes(AS400Data, SalesRecSetup, DimCode, DimValueCode1, DimValueCode2) then begin
            if DimValue.Get(DimCode, DimValueCode1) then
                UpdateHeaderDimension(DimCode, DimValueCode1, SalesHeader)
            else if DimValue.Get(DimCode, DimValueCode2) then
                UpdateHeaderDimension(DimCode, DimValueCode2, SalesHeader);
        end;
        //END TA-MP 25/09/2025
        SalesHeader.Modify();
        SalesDocList.Add(SalesHeader."No.");
    end;

    local procedure InsertLineDetail(var AS400Data: Record AS400DataImport; SalesHeader: Record "Sales Header"; unitprice: Decimal; pDesk: Code[20]; PBroker: Code[20])
    var
        SalesLine: Record "Sales Line";
        SalesSetup: Record "Sales & Receivables Setup";
        VatProdPostingGroup: Record "VAT Product Posting Group";
    begin
        SalesLine.Init();
        SalesLine."Document Type" := SalesHeader."Document Type";
        SalesLine."Document No." := SalesHeader."No.";
        SalesLine."Line No." := GetNextNo(SalesHeader);
        SalesLine.Validate(Type, SalesLine.Type::Item);
        if AS400Data."Discount (9)" <> '9' then
            SalesLine.Validate("No.", AS400Data.ProductCode + ' ' + pDesk)
        else begin
            SalesSetup.Get();
            SalesSetup.TestField("Discount Item");
            SalesLine.Validate("No.", SalesSetup."Discount Item");
        end;
        VatProdPostingGroup.Reset();
        VatProdPostingGroup.SetRange("AS400 Code", AS400Data.VAT);
        if VatProdPostingGroup.FindFirst() then
            SalesLine.Validate("VAT Prod. Posting Group", VatProdPostingGroup.Code);

        SalesLine.Validate(Quantity, 1);
        if SalesLine."Document Type" = SalesLine."Document Type"::"Credit Memo" then
            SalesLine.Validate("Unit Price", -(unitprice))
        else
            SalesLine.Validate("Unit Price", (unitprice));

        SalesLine.Validate(TradeID, AS400Data.TradeID);
        SalesLine.Validate("TradeVerison", AS400Data.TradeVerison);
        SalesLine.Validate("Side (A/V)", AS400Data."Side (A/V)");

        SalesLine.Validate("AS400 Invoice ID", AS400Data.InvoiceID);
        SalesLine.Validate("CntrCustCode", AS400Data.CntrCustCode);
        SalesLine.Validate("CntrCustSite", AS400Data.CntrCustSite);
        // SalesLine.Validate("Amount Brokerage", AS400Data.brokerage);
        SalesLine.Validate("brokerageCurrency", AS400Data.brokerageCurrency);
        SalesLine.Validate("ToUSDExchange", AS400Data.ToUSDExchange);
        SalesLine.Validate(USDToInvoiceCurrency, AS400Data.USDToInvoiceCurrency);
        SalesLine.Validate(DealCurrency1, AS400Data.DealCurrency1);
        SalesLine.DealAmount1 := AS400Data.DealAmount1;
        SalesLine.DealAmountUnit1 := AS400Data.DealAmountUnit1;
        SalesLine.DealCurrency2 := AS400Data.DealCurrency2;
        SalesLine.DealAmount2 := AS400Data.DealAmount2;
        SalesLine.DealAmountUnit2 := AS400Data.DealAmountUnit2;
        SalesLine.Days := AS400Data.Days;
        SalesLine.TradeDateYr := AS400Data.TradeDateYr;
        SalesLine.TradeDateMth := AS400Data.TradeDateMth;
        SalesLine.TradeDateDay := AS400Data.TradeDateDay;
        SalesLine.SpotDateYear := AS400Data.SpotDateYear;
        SalesLine.SpotDateMth := AS400Data.SpotDateMth;
        SalesLine.SpotDateDay := AS400Data.SpotDateDay;
        SalesLine.MaturityDateYr := AS400Data.MaturityDateYr;
        SalesLine.MaturityDateMth := AS400Data.MaturityDateMth;
        SalesLine.MaturityDateDay := AS400Data.MaturityDateDay;
        SalesLine.Rate := AS400Data.Rate;
        SalesLine."Posting Description" := SalesReceivablesSetup."Posting Description Prefix" + '-' + SalesLine.Description + '-' + Format(SalesHeader."Posting Date");
        SalesLine.Insert();
        UpdateDimension(pDesk, PBroker, SalesLine);
    end;
    //START TA-MP 25/09/2025 #UPDATE DIMENSION
    local procedure UpdateHeaderDimension(CurrencyDimCode: Code[20]; CurrencyDimValue: Code[20]; var SalesHeader: Record "Sales Header")
    var
        TempDimSetEntry: Record "Dimension Set Entry" temporary;
        DimSetEntry: Record "Dimension Set Entry";
        DimMgt: Codeunit DimensionManagement;
    begin
        DimSetEntry.SetRange("Dimension Set ID", SalesHeader."Dimension Set ID");
        if DimSetEntry.FindSet() then
            repeat
                TempDimSetEntry.Init();
                TempDimSetEntry.TransferFields(DimSetEntry);
                TempDimSetEntry.Insert();
            until DimSetEntry.Next() = 0;


        TempDimSetEntry.Reset();
        TempDimSetEntry.SetRange("Dimension Code", CurrencyDimCode);
        if TempDimSetEntry.FindFirst() then begin
            TempDimSetEntry.Validate("Dimension Value Code", CurrencyDimValue);
            TempDimSetEntry.Modify();
        end else begin
            TempDimSetEntry.Init();
            // TempDimSetEntry.Validate("Dimension Set ID", SalesHeader."Dimension Set ID");
            TempDimSetEntry.Validate("Dimension Code", CurrencyDimCode);
            TempDimSetEntry.Validate("Dimension Value Code", CurrencyDimValue);
            TempDimSetEntry.Insert();
        end;
        SalesHeader.Validate("Dimension Set ID", DimMgt.GetDimensionSetID(TempDimSetEntry));
    end;
    //END TA-MP 25/09/2025

    //START TA-MP 25/09/2025 #CREATE COMBINATION OF CURRENCIES BY GETTING SALES SETUP VALUE
    local procedure GetCurrencyDimCodes(var AS400Data: Record AS400DataImport; var SalesRecSetup: Record "Sales & Receivables Setup"; var DimCode: Code[20]; var DimValueCode1: Code[20]; var DimValueCode2: Code[20]): Boolean
    begin
        if not SalesRecSetup.Get() then
            exit(false);

        if SalesRecSetup."Currency Dimension" = '' then
            exit(false);

        DimCode := SalesRecSetup."Currency Dimension";

        if (AS400Data."DealCurrency1" <> '') and (AS400Data."DealCurrency2" = '') then begin
            DimValueCode1 := AS400Data."DealCurrency1";
            DimValueCode2 := '';
        end else begin
            DimValueCode1 := AS400Data."DealCurrency1" + '/' + AS400Data."DealCurrency2";
            DimValueCode2 := AS400Data."DealCurrency2" + '/' + AS400Data."DealCurrency1";
        end;
        exit(true);
    end;
    //END TA-MP 25/09/2025

    local procedure GetNextNo(SalesHeader: Record "Sales Header"): Integer
    Var
        SalesLine: Record "Sales Line";
    begin
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        if SalesLine.FindLast() then
            exit(SalesLine."Line No." + 10000);
        exit(10000);
    end;

    local procedure UpdateDimension(DeskDimCode: Code[20]; BrokerDimCode: code[20]; var SalesLine: Record "Sales Line")
    var
        GenLedgerSetup: Record "General Ledger Setup";
        TempDimensionSetEntry: Record "Dimension Set Entry" temporary;
        DimensionSetEnrty: Record "Dimension Set Entry";
        DimensionMgt: codeunit DimensionManagement;
    begin
        GenLedgerSetup.Get();
        DimensionSetEnrty.SetRange("Dimension Set ID", SalesLine."Dimension Set ID");
        if DimensionSetEnrty.FindSet() then
            repeat
                TempDimensionSetEntry.Init();
                TempDimensionSetEntry.TransferFields(DimensionSetEnrty);
                TempDimensionSetEntry.Insert();
            until DimensionSetEnrty.next() = 0;

        //Insert Desk Dimension
        TempDimensionSetEntry.Reset();
        TempDimensionSetEntry.Setrange("Dimension Set ID", SalesLine."Dimension Set ID");
        TempDimensionSetEntry.Setrange("Dimension Code", GenLedgerSetup."Shortcut Dimension 1 Code");
        if TempDimensionSetEntry.FindFirst() then begin
            TempDimensionSetEntry.Validate("Dimension Value Code", DeskDimCode); //Outlet
            TempDimensionSetEntry.Modify();
        end else begin
            TempDimensionSetEntry.Init();
            TempDimensionSetEntry.Validate("Dimension Set ID", SalesLine."Dimension Set ID");
            TempDimensionSetEntry.Validate("Dimension Code", GenLedgerSetup."Shortcut Dimension 1 Code");// GeneralLedgerSetup."Shortcut Dimension 3 Code");
            TempDimensionSetEntry.Validate("Dimension Value Code", DeskDimCode); // Outlet
            TempDimensionSetEntry.Insert();
        end;
        //Insert Brokage Dimension
        TempDimensionSetEntry.Reset();
        TempDimensionSetEntry.Setrange("Dimension Set ID", SalesLine."Dimension Set ID");
        TempDimensionSetEntry.Setrange("Dimension Code", GenLedgerSetup."Shortcut Dimension 4 Code");
        if TempDimensionSetEntry.FindFirst() then begin
            TempDimensionSetEntry.Validate("Dimension Value Code", BrokerDimCode);
            TempDimensionSetEntry.Modify();
        end else begin
            TempDimensionSetEntry.Init();
            TempDimensionSetEntry.Validate("Dimension Set ID", SalesLine."Dimension Set ID");
            TempDimensionSetEntry.Validate("Dimension Code", GenLedgerSetup."Shortcut Dimension 4 Code");
            TempDimensionSetEntry.Validate("Dimension Value Code", BrokerDimCode);
            TempDimensionSetEntry.Insert();
        end;

        SalesLine.Validate("Dimension Set ID", DimensionMgt.GetDimensionSetID(TempDimensionSetEntry));
        SalesLine.Modify();
    end;

    [EventSubscriber(ObjectType::Codeunit, codeunit::"Sales-Post", 'OnAfterPostSalesDoc', '', false, false)]
    local procedure OnAfterPostSalesDoc(var SalesHeader: Record "Sales Header"; var GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line"; SalesShptHdrNo: Code[20]; RetRcpHdrNo: Code[20]; SalesInvHdrNo: Code[20]; SalesCrMemoHdrNo: Code[20]; CommitIsSuppressed: Boolean; InvtPickPutaway: Boolean; var CustLedgerEntry: Record "Cust. Ledger Entry"; WhseShip: Boolean; WhseReceiv: Boolean; PreviewMode: Boolean)
    var
        As400Data: Record AS400DataImport;
    begin
        if not (SalesHeader."Document Type" in [SalesHeader."Document Type"::Invoice, SalesHeader."Document Type"::"Credit Memo"]) then
            exit;
        As400Data.Reset();
        As400Data.SetRange("Sales Document No.", SalesHeader."No.");
        if As400Data.FindSet() then begin
            As400Data.ModifyAll("Posted Sales Invoice No.", SalesInvHdrNo);
            As400Data.ModifyAll("Posted Sales Cr Memo No.", SalesCrMemoHdrNo);
        end;
    end;

    procedure PostSalesDocument(SalesDocList: List of [Code[20]])
    var
        RecSalesHeader: Record "Sales Header";
        SalesDocID: Code[20];
        RecRef: RecordRef;
        DocNo: Code[20];
        DocType: Integer;
        Varient: Variant;
    begin
        SalesReceivablesSetup.Get();
        if SalesReceivablesSetup."AS400 Invoice Auto Post" then begin
            if SalesDocList.Count > 0 then begin
                foreach SalesDocID in SalesDocList do begin
                    // RecRef := SalesDocID.GetRecord();
                    // Varient := RecRef;
                    // RecSalesHeader := varient;
                    RecSalesHeader.Reset();
                    RecSalesHeader.SetFilter("Document Type", '%1|%2', RecSalesHeader."Document Type"::"Credit Memo", RecSalesHeader."Document Type"::Invoice);
                    RecSalesHeader.SetRange("No.", SalesDocID);
                    RecSalesHeader.FindFirst();
                    //RecSalesHeader.get(RecSalesHeader."Document Type"::Invoice, SalesDocID);
                    RecSalesHeader.Invoice := true;
                    SalesPost.SetSuppressCommit(true);
                    SalesPost.Run(RecSalesHeader);
                end;
            end;
        end;
    end;

    procedure checkDuplicateDoc(var AS400Data: Record AS400DataImport)
    var
        AS400DataCheckDup: Record AS400DataImport;
        ErrorMsg: Text;
    begin
        Clear(ErrorMsg);
        AS400DataCheckDup.Reset();
        AS400DataCheckDup.SetRange(TradeIDYr, AS400Data.TradeIDYr);
        AS400DataCheckDup.SetRange(TradeID, AS400Data.TradeID);
        AS400DataCheckDup.SetRange("Side (A/V)", AS400Data."Side (A/V)");
        AS400DataCheckDup.SetRange("Invoice Created", true);
        AS400DataCheckDup.SetRange(TradeVerison, AS400Data.TradeVerison);
        AS400DataCheckDup.SetRange(CustCode, AS400Data.CustCode);
        AS400DataCheckDup.SetRange(CustSite, AS400Data.CustSite);
        if AS400DataCheckDup.FindSet() then begin
            if AS400DataCheckDup."Posted Sales Invoice No." <> '' then
                ErrorMsg := StrSubstNo('Trade ID Invoice %1 already created ', AS400DataCheckDup."Posted Sales Invoice No.")
            else if AS400DataCheckDup."Posted Sales Cr Memo No." <> '' then
                ErrorMsg := StrSubstNo('Trade ID Cr Memo %1 already created ', AS400DataCheckDup."Posted Sales Invoice No.")
            else
                ErrorMsg := StrSubstNo('Trade ID already created with document %1 ', AS400DataCheckDup."Sales Document No.")
        end;

        if ErrorMsg <> '' then begin
            AS400Data."Error Description" := ErrorMsg;
            AS400Data.Modify();
        end;
    end;
}
