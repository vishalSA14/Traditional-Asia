report 50004 "Tax Invoice RHQ-WHT"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    DefaultLayout = RDLC;
    RDLCLayout = './Report/Layout/TaxInvoiceRHQ-WHT.rdl';

    dataset
    {
        dataitem("Sales Invoice Header"; "Sales Invoice Header")
        {
            RequestFilterFields = "No.";
            column(No; "No.") { }
            column(CompanyInfoCity; CompanyInfo.City) { }
            column(CompanyInfoBankName; CompanyInfo."Bank Name") { }
            column(CompanyInfoPic; CompanyInfo.Picture) { }
            //column(CompanyInfo; CompanyInfo."Brand Color Code") { }
            column(CompanyInfoSwiftCode; CompanyInfo."SWIFT Code") { }
            column(Currency_Code; "Currency Code") { }
            column(CompanyNameCaption; CompanyNameCaption) { }
            column(CompanyInfoBankAcc; CompanyInfo."Bank Account No.") { }
            column(Posting_Date; Format("Posting Date", 0, '<Closing><Day> <Month Text> <Year4>')) { }
            column(InvoicePeriod; Format("Posting Date", 0, '<Month Text> <Year4>')) { }
            column(RegistrationNoCaption; RegistrationNoCaption) { }
            column(TaxInvCaption; TaxInvCaption) { }
            column(FaxCaption; FaxCaption) { }
            column(remittanceCaption; Strsubstno(remittanceCaption, currencycode)) { }
            column(PaytoCaption; PaytoCaption) { }
            column(swiftaddrCaption; swiftaddrCaption) { }
            column(bankaddrCaption; bankaddrCaption) { }
            column(favouringCaption; favouringCaption) { }
            column(BeneficiaryCaption; BeneficiaryCaption) { }
            column(AddrCaption; AddrCaption) { }
            column(amountCaption; amountCaption) { }
            column(cloud9caption; cloud9caption) { }
            column(totalCaption; totalCaption) { }
            column(dateCaption; dateCaption) { }
            column(debitnoteCaption; debitnoteCaption) { }
            column(managementCaption; managementCaption) { }
            column(TelephoneCaption; TelephoneCaption) { }
            column(IntercoCaption; IntercoCaption) { }
            column(exchangeRateCaption; exchangeRateCaption) { }
            column(RHQchargeCaption; RHQchargeCaption) { }
            column(InterCompanyCaption; InterCompanyCaption) { }
            column(TotalForCaption; TotalForCaption) { }
            column(currencysymbol; currencysymbol) { }
            column(currencycode; currencycode) { }
            column(Currency_Factor; "Currency Factor") { }
            column(CompanyAddr1; CompanyAddr[1]) { }
            column(CompanyAddr2; CompanyAddr[2]) { }
            column(CompanyAddr3; CompanyAddr[3]) { }
            column(CompanyAddr4; CompanyAddr[4]) { }
            column(CompanyAddr5; CompanyAddr[5]) { }
            column(CompanyAddr6; CompanyAddr[6]) { }
            column(CompanyAddr7; CompanyAddr[7]) { }
            column(CompanyAddr8; CompanyAddr[8]) { }
            column(CompanyAddr9; CompanyAddr[9]) { }
            column(CompanyAddr10; CompanyAddr[10]) { }
            column(BillToAddr1; BillToAddr[1]) { }
            column(BillToAddr2; BillToAddr[2]) { }
            column(BillToAddr3; BillToAddr[3]) { }
            column(BillToAddr4; BillToAddr[4]) { }
            //column(BillToAddr5; BillToAddr[5]) { }
            column(BillToAddr5; BillToAddr[5]) { }
            column(BillToAddr6; BillToAddr[6]) { }
            column(BillToAddr7; BillToAddr[7]) { }
            column(BillToAddr8; BillToAddr[8]) { }
            column(Bill_to_Contact; "Bill-to Contact") { }
            column(CurrencyCaption; CurrencyCaption) { }
            column(BankName; BankName) { }
            column(Bankcity; Bankcity) { }
            column(BankAccNo; BankAccNo) { }
            column(BankAddr; BankAddr) { }
            column(SwiftCode; SwiftCode) { }
            //column(LineAmount; LineAmount) { }
            //column(PrintCurrinLCY; PrintCurrinLCY) { }
            dataitem("Sales Invoice Line"; "Sales Invoice Line")
            {
                DataItemLink = "Document No." = field("No.");
                DataItemLinkReference = "Sales Invoice Header";
                DataItemTableView = where(type = filter(<> " "));
                column(Description; Description) { }
                column(Document_No_; "Document No.") { }
                column(Order_No_; "Order No.") { }
                column(Line_No_; "Line No.") { }
                column(VAT__; "VAT %") { }
                column(Line_Discount__; "Line Discount %") { }
                column(Inv__Discount_Amount; "Inv. Discount Amount") { }
                column(Line_Discount_Amount; "Line Discount Amount") { }
                column(No_; "No.") { }
                column(Line_Amount; "Line Amount") { }
                column(LineAmount; LineAmount) { }
                column(Amount; Amount) { }
                column(Amount_Including_VAT; "Amount Including VAT") { }
                column(TotalDCY; TotalDCY) { }
                column(TotalLCY; TotalLCY) { }
                column(AmountinDCY; AmountinDCY) { }
                column(AmountinLCY; AmountinLCY) { }
                column(GSTdcy; GSTdcy) { }
                column(GSTlcy; GSTlcy) { }
                trigger OnPreDataItem()
                begin

                end;

                trigger OnAfterGetRecord()
                var
                    currencyfactor: Decimal;
                    SIH2: Record "Sales Invoice Header";
                    SIL2: Record "Sales Invoice Line";
                begin
                    Clear(GstVar);
                    Clear(LineAmount);
                    SIL.Reset();
                    SIL.SetFilter("VAT %", '<>%1', 0);
                    if SIL.FindFirst() then
                        GstVar := SIL."VAT %";

                    SIH2.Reset();
                    if SIH2.Get("Sales Invoice Line"."Document No.") then
                        currencyfactor := SIH2."Currency Factor";
                    if currencyfactor = 0 then begin
                        LineAmount := "Line Amount" * 1.0;
                        Clear(TotalDCY);
                        Clear(AmountinDCY);
                        Clear(GSTdcy);
                        SIL.Reset();
                        SIL.SetRange("Document No.", SIH."No.");
                        SIL.SetRange("Document No.", "Sales Invoice Line"."Document No.");
                        if SIL.FindSet() then begin
                            SIL.CalcSums("Line Amount", "Amount Including VAT", "Inv. Discount Amount");
                        end;
                        TotalDCY := SIL."Amount Including VAT";
                        AmountinDCY := SIL."Line Amount";
                        Discountedtotal := AmountinDCY - SIL."Inv. Discount Amount";
                        GSTdcy := TotalDCY - Discountedtotal;
                    end
                    else begin
                        Clear(TotalLCY);
                        Clear(AmountinLCY);
                        Clear(GSTlcy);
                        Clear(LineAmount);
                        //LineAmount := "Line Amount" * currencyfactor;
                        Clear(TotalDCY);
                        Clear(AmountinDCY);
                        Clear(GSTdcy);
                        SIL.Reset();
                        SIL.SetRange("Document No.", SIH."No.");
                        SIL.SetRange("Document No.", "Sales Invoice Line"."Document No.");
                        if SIL.FindSet() then begin
                            SIL.CalcSums("Line Amount", "Amount Including VAT", "Inv. Discount Amount");
                        end;
                        TotalDCY := SIL."Amount Including VAT";
                        AmountinDCY := SIL."Line Amount";
                        Discountedtotal := AmountinDCY - SIL."Inv. Discount Amount";
                        GSTdcy := TotalDCY - Discountedtotal;
                        //Clear(currencycode);
                        //GLsetup.Get();                    
                        // SIH2.Reset();
                        // if SIH2.Get("Sales Invoice Line"."Document No.") then
                        //     currencyfactor := SIH2."Currency Factor";
                        //if currencyfactor <> 0 then begin
                        LineAmount := Round("Line Amount" * (1 / currencyfactor), 0.01);
                        AmountinLCY := Round("Sales Invoice Line"."Line Amount" * (1 / currencyfactor), 0.01);
                        TotalLCY := Round("Sales Invoice Line"."Amount Including VAT" * (1 / currencyfactor), 0.01);
                        GSTlcy := Round(GSTdcy * (1 / currencyfactor), 0.01);
                        //end;
                    end;

                end;

                trigger OnPostDataItem()
                begin

                end;
            }
            trigger OnPreDataItem()
            begin

            end;

            trigger OnAfterGetRecord()
            begin
                Clear(CompanyAddr);
                CompanyAddr[1] := CompanyInfo.Name;
                CompanyAddr[2] := CompanyInfo.Address;
                CompanyAddr[3] := CompanyInfo."Phone No.";
                CompanyAddr[4] := CompanyInfo."Fax No.";
                CompanyAddr[5] := CompanyInfo."E-Mail";
                CompanyAddr[6] := CompanyInfo."Home Page";
                CompanyAddr[7] := RegistrationNoCaption;
                CompanyAddr[8] := CompanyInfo."Registration No.";
                CompanyAddr[9] := CompanyInfo.City + ' ' + CompanyInfo."Post Code";
                CompanyAddr[10] := CompanyInfo."Address 2";
                Clear(BillToAddr);
                formataddr.SalesInvBillTo(BillToAddr, "Sales Invoice Header");
                CompressArray(BillToAddr);
                Clear(currencycode);
                //curr.get("Currency Factor");
                // if PrintCurrinLCY then begin
                if "Currency Code" = '' then begin
                    currencycode := GLsetup."LCY Code";
                    currencysymbol := GLsetup."Local Currency Symbol";
                end
                else begin
                    currencycode := "Currency Code";
                    currencyrecord.get(currencycode);
                    currencysymbol := currencyrecord.GetCurrencySymbol();
                end;

                // if "Currency Code" <> '' then begin
                //     CurrencyRec.get("Currency Code");
                //     if CurrencyRec."Bank Account" <> '' then begin
                //         BankAccount.get(CurrencyRec."Bank Account");
                //         BankName := BankAccount.Name;
                //         Bankcity := BankAccount.City;
                //         SwiftCode := BankAccount."SWIFT Code";
                //         BankAccNo := BankAccount."Bank Account No.";
                //         BankAddr := BankAccount.Address;
                //     end else begin
                //         BankName := Companyinfo."Bank Name";
                //         Bankcity := CompanyInfo.City;
                //         SwiftCode := CompanyInfo."SWIFT Code";
                //         BankAccNo := CompanyInfo."Bank Account No.";
                //         BankAddr := CompanyInfo.Address;
                //     end;
                // end else begin
                //     BankName := Companyinfo."Bank Name";
                //     Bankcity := CompanyInfo.City;
                //     SwiftCode := CompanyInfo."SWIFT Code";
                //     BankAccNo := CompanyInfo."Bank Account No.";
                //     BankAddr := CompanyInfo.Address;
                // end;
                // if "Currency Code" <> '' then begin
                //     CurrencyRec.get("Currency Code");
                //     if CurrencyRec."Bank Account" <> '' then begin
                //         BankAccount.get(CurrencyRec."Bank Account");
                //         BankName := BankAccount.Name;
                //         Bankcity := BankAccount.City;
                //         SwiftCode := BankAccount."SWIFT Code";
                //         BankAccNo := BankAccount."Bank Account No.";
                //         BankAddr := BankAccount.Address;
                //     end
                // end else begin
                //     BankAccount.get(SalesSetup."Blank Currency");
                //     BankName := BankAccount.Name;
                //     Bankcity := BankAccount.City;
                //     SwiftCode := BankAccount."SWIFT Code";
                //     BankAccNo := BankAccount."Bank Account No.";
                //     BankAddr := BankAccount.Address;
                // end;
            end;
            //     if "Currency Code" <> '' then begin
            //         CurrencyRec.get("Currency Code");
            //         if CurrencyRec."Bank Account" <> '' then begin
            //             BankAccount.get(CurrencyRec."Bank Account");
            //             BankName := BankAccount.Name;
            //             Bankcity := BankAccount.City;
            //             SwiftCode := BankAccount."SWIFT Code";
            //             BankAccNo := BankAccount."Bank Account No.";
            //             BankAddr := BankAccount.Address;
            //         end
            //     end else begin
            //         BankAccount.get(SalesSetup."Blank Currency");
            //         BankName := BankAccount.Name;
            //         Bankcity := BankAccount.City;
            //         SwiftCode := BankAccount."SWIFT Code";
            //         BankAccNo := BankAccount."Bank Account No.";
            //         BankAddr := BankAccount.Address;
            //     end;
            // end;

            trigger OnPostDataItem()
            begin

            end;
        }
    }

    requestpage
    {
        layout
        {
            area(Content)
            {
                group(GroupName)
                {
                    // field(Name; SourceExpression)
                    // {
                    //     ApplicationArea = All;

                    // }
                }
            }
        }

        actions
        {
            area(processing)
            {
                action(ActionName)
                {
                    ApplicationArea = All;

                }
            }
        }
    }
    trigger OnPreReport()
    begin
        CompanyInfo.Get();
        CompanyInfo.CalcFields(Picture);
        GLsetup.Get();
    end;

    trigger OnInitReport()
    begin

    end;

    trigger OnPostReport()
    begin

    end;

    var
        myInt: Integer;
        //curr: Record Currency;
        TotalDCY: Decimal;
        GstVar: Decimal;
        TotalLCY: Decimal;
        AmountinLCY: Decimal;
        AmountinDCY: Decimal;
        Discountedtotal: Decimal;
        PrintCurrinLCY: Boolean;
        GSTdcy: Decimal;
        GSTlcy: Decimal;
        LineAmount: Decimal;
        CompanyInfo: Record "Company Information";
        SIH: Record "Sales Invoice Header";
        SIL: Record "Sales Invoice Line";
        //General_Ledger_Setup: Record "General Ledger Setup";
        BillToAddr: array[8] of Text;
        DeliverToAddr: array[8] of Text;
        CompanyAddr: array[10] of Text;
        RegistrationNoCaption: Label 'GST registration No';
        formataddr: Codeunit "Format Address";
        currencycode: Code[20];
        currencyrecord: Record Currency;
        currencysymbol: Text;
        GLsetup: Record "General Ledger Setup";
        remittanceCaption: Label '%1 Remittance Details:';
        PaytoCaption: Label 'Pay To:';
        swiftaddrCaption: Label 'SWIFT ADDRESS:';
        bankaddrCaption: Label 'Bank Address:';
        favouringCaption: Label 'Favouring:Account Number';
        BeneficiaryCaption: Label 'Beneficiary Name:';
        AddrCaption: Label 'Address:';
        cloud9caption: Label 'Cloud 9 (Nov 2022 - July 2023)';
        amountCaption: Label 'Amount';
        totalCaption: Label 'Total';
        dateCaption: Label 'Invoice Date';
        debitnoteCaption: Label 'Debit Note No.';
        managementCaption: Label 'Management';
        TelephoneCaption: Label 'Tel:';
        IntercoCaption: Label 'Interco:';
        CompanyNameCaption: Label 'TRADITION ASIA PACIFIC (PTE.) LTD.';
        exchangeRateCaption: Label '/SGD exchange rate used =';
        FaxCaption: Label 'Fax:';
        TaxInvCaption: Label 'Tax Invoice No.';
        RHQchargeCaption: Label '% GST on RHQ charges only';
        InterCompanyCaption: Label 'INTERCOMPANY BILLING';
        TotalForCaption: Label 'TOTAL for';
        CurrencyCaption: Label 'SGD';
        BankAccount: Record "Bank Account";
        CurrencyRec: Record Currency;
        BankName: Text[100];
        Bankcity: Text[30];
        BankAccNo: Text[30];
        BankBranchNo: Text[20];
        SwiftCode: Code[20];
        BankAddr: Text[100];
}