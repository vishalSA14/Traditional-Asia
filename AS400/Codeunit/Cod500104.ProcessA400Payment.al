codeunit 50104 ProcessA400Payment
{
    trigger OnRun()
    var
        AS400Payment: Record AS400Payment;
        ProcessAS400Payment: Codeunit ProcessA400Payment;
        paymentID: Code[20];
        CustomerCode: Code[20];
        CustomerSite: Code[20];
    begin
        Clear(paymentID);
        AS400Payment.Reset();
        AS400Payment.SetRange("Payment Created", false);
        if AS400Payment.FindSet() then
            repeat
                if ((paymentID = '') or (CustomerCode = '') or (CustomerSite = '')) or
                    ((paymentID <> AS400Payment."Payment ID") or (CustomerCode <> AS400Payment.CustCode) or (CustomerSite <> AS400Payment.CustSite)) then
                    ProcessAS400Payment.ProcessPayment(AS400Payment."Payment ID", AS400Payment.CustCode, AS400Payment.CustSite);

                paymentID := AS400Payment."Payment ID";
                CustomerCode := AS400Payment.CustCode;
                CustomerSite := AS400Payment.CustSite;
            until AS400Payment.Next() = 0;
    end;

    var
        GenLedSetup: Record "General Ledger Setup";
        GenJnlPostLine: Codeunit "Gen. Jnl.-Post Batch";//"Gen. Jnl.-Post Line";

    procedure ProcessPayment(paymentid: Code[20]; CustomerCode: Code[20]; CustomerSite: Code[20])
    var
        AS400Payment: Record AS400Payment;
        BankAccount: Record "Bank Account";
        Customer: Record Customer;
        // DocNo: Code[20];
        totalAmt: Decimal;
    begin
        GenLedSetup.Get();
        GenLedSetup.TestField("AS400 Payment Template");
        GenLedSetup.TestField("AS400 Payment Batch");
        GenLedSetup.TestField("AS400 Payment Diff Adjust A/C");
        Clear(totalAmt);
        // Clear(DocNo);
        AS400Payment.Reset();
        AS400Payment.SetRange("Payment ID", paymentid);
        AS400Payment.SetRange("Payment Created", false);
        AS400Payment.SetRange(CUSTCODE, CustomerCode);
        AS400Payment.SetRange(CUSTSITE, CustomerSite);
        if AS400Payment.FindSet() then begin
            BankAccount.Reset();
            BankAccount.SetRange("As400 Bank Code", AS400Payment."BANK CODE");
            if BankAccount.FindFirst() then;
            // DocNo := GenerateLineDocNo(GenLedSetup."AS400 Payment Batch", Today, GenLedSetup."AS400 Payment Template");
            repeat
                CheckData(AS400Payment);
            until AS400Payment.Next() = 0;
            if AS400Payment."Error Description" <> '' then begin
                if GuiAllowed then
                    Message(AS400Payment."Error Description");
                exit;
            end;
        end;
        AS400Payment.Reset();
        AS400Payment.SetRange("Payment ID", paymentid);
        AS400Payment.SetRange("Payment Created", false);
        AS400Payment.SetRange(CUSTCODE, CustomerCode);
        AS400Payment.SetRange(CUSTSITE, CustomerSite);
        if AS400Payment.FindSet() then begin
            repeat
                totalAmt += CalculateTotalInvoiceAmount(AS400Payment, Format(AS400Payment.PAYMENTID_YEAR) + '-' + paymentid);
                AS400Payment."Payment Created" := true;
                AS400Payment."Payment Created DateTime" := CurrentDateTime;
                AS400Payment."Payment No." := Format(AS400Payment.PAYMENTID_YEAR) + '-' + paymentid;
                AS400Payment.Modify();
            until AS400Payment.Next() = 0;

            //Insert Gen Journal Line for Bank
            IF Customer.get(AS400Payment.CustCode + '-' + AS400Payment.CustSite) and (Customer."AS400 Intercom Customer" <> '') then begin
                InsertGenJournalLines(AS400Payment, paymentid, Enum::"Gen. Journal Account Type"::Customer, AS400Payment.CustCode + '-' + AS400Payment.CustSite, Enum::"Gen. Journal Account Type"::"G/L Account", '', -(AS400Payment."Payment Amount"));
                InsertGenJournalLines(AS400Payment, paymentid, Enum::"Gen. Journal Account Type"::Customer, Customer."AS400 Intercom Customer", Enum::"Gen. Journal Account Type"::"G/L Account", '', AS400Payment."Payment Amount");
            end else begin
                if not GenLedSetup."Use Diiference Adjustment" then
                    InsertGenJournalLines(AS400Payment, paymentid, Enum::"Gen. Journal Account Type"::Customer, AS400Payment.CustCode + '-' + AS400Payment.CustSite, Enum::"Gen. Journal Account Type"::"Bank Account", BankAccount."No.", -(AS400Payment."Payment Amount"))
                else begin
                    InsertGenJournalLines(AS400Payment, paymentid, Enum::"Gen. Journal Account Type"::Customer, AS400Payment.CustCode + '-' + AS400Payment.CustSite, Enum::"Gen. Journal Account Type"::"Bank Account", BankAccount."No.", -(totalAmt));
                    //Insert Payment Diff Adjust A/C
                    if totalAmt <> AS400Payment."Payment Amount" then
                        InsertGenJournalLines(AS400Payment, paymentid, Enum::"Gen. Journal Account Type"::"G/L Account", GenLedSetup."AS400 Payment Diff Adjust A/C", Enum::"Gen. Journal Account Type"::"Bank Account", BankAccount."No.", (totalAmt) - AS400Payment."Payment Amount");
                end;
            end;
            PostGenJournalDocument(Format(AS400Payment.PAYMENTID_YEAR) + '-' + paymentid);
        end;
    end;

    procedure CheckData(var AS400Payment: Record AS400Payment): Boolean
    var
        BankAccount: Record "Bank Account";
        CustomerRec: Record Customer;
        ErrorMsg: Text;
        T0001: Label '%1 is blank.';
        T0002: Label '%1 is mismatched.';
    begin
        ErrorMsg := '';
        if AS400Payment.CustCode <> '' then begin
            if not CustomerRec.get(AS400Payment.CustCode + '-' + AS400Payment.CustSite) then
                ErrorMsg := ErrorMsg + StrSubstNo(T0002, AS400Payment.FieldCaption("CustCode"));
        end else
            ErrorMsg := ErrorMsg + StrSubstNo(T0001, AS400Payment.FieldCaption("CustCode"));

        if CustomerRec."AS400 Intercom Customer" = '' then
            if AS400Payment."BANK CODE" <> '' then begin
                BankAccount.Reset();
                BankAccount.SetRange("As400 Bank Code", AS400Payment."BANK CODE");
                if not BankAccount.FindFirst() then
                    ErrorMsg := ErrorMsg + StrSubstNo(T0002, AS400Payment.FieldCaption("BANK CODE"));
            end else
                ErrorMsg := ErrorMsg + StrSubstNo(T0001, AS400Payment.FieldCaption("BANK CODE"));

        if ErrorMsg <> '' then begin
            AS400Payment."Error Description" := ErrorMsg;
            AS400Payment.Modify();
            exit(true);
        end else begin
            AS400Payment."Error Description" := '';
            AS400Payment.Modify();
            exit(false);
        end;
    end;

    procedure InsertGenJournalLines(var AS400Payment: Record AS400Payment; pDocNo: Code[20]; Acctype: Enum "Gen. Journal Account Type"; Account: Code[20]; BalAcctype: Enum "Gen. Journal Account Type"; BalAccount: Code[20]; pamt: Decimal)
    var
        GenJouLine: Record "Gen. Journal Line";
    begin
        GenJouLine.Init();
        GenJouLine."Journal Template Name" := GenLedSetup."AS400 Payment Template";
        GenJouLine."Journal Batch Name" := GenLedSetup."AS400 Payment Batch";
        GenJouLine.Validate("Line No.", GenJouLine.GetNewLineNo(GenJouLine."Journal Template Name", GenJouLine."Journal Batch Name"));
        GenJouLine.Validate("Posting Date", DMY2Date(AS400Payment.PostDateDay, AS400Payment.PostDateMth, AS400Payment.PostDateYr));
        GenJouLine.Validate("Document No.", Format(AS400Payment.PAYMENTID_YEAR) + '-' + pDocNo);
        if (Acctype <> Acctype::"G/L Account") and (BalAccount <> '') then
            if pamt <= 0 then
                GenJouLine.Validate("Document Type", GenJouLine."Document Type"::Payment)
            else
                GenJouLine.Validate("Document Type", GenJouLine."Document Type"::Refund);
        GenJouLine."Account Type" := Acctype; //GenJouLine."Account Type"::Customer;
        GenJouLine.Validate("Account No.", Account); //AS400Payment.CustCode + '-' + AS400Payment.CustSite
        if BalAccount <> '' then begin
            GenJouLine.Validate("Bal. Account Type", BalAcctype);//GenJouLine."Bal. Account Type"::"Bank Account";
            GenJouLine.Validate("Bal. Account No.", BalAccount);
        end else
            GenJouLine.Validate("Currency Code", GenLedSetup."LCY Code" <> AS400Payment.CURRENCY ? AS400Payment.CURRENCY : '');

        GenJouLine.Validate(Amount, pamt);

        GenJouLine.Validate("Applies-to ID", GenJouLine."Document No.");
        GenJouLine."AS400 Invoice" := true;
        GenJouLine.CustCode := AS400Payment.CUSTCODE;
        GenJouLine.CustSite := AS400Payment.CUSTSITE;
        //Start MP-10/2/2025
        GenJouLine.UNIQUE_ID := AS400Payment.UNIQUE_ID;
        //End
        // GenJouLine.TRADE_SEQUENCE := AS400Payment.TRADE_SEQUENCE;
        GenJouLine.Insert(true);
    end;

    procedure GenerateLineDocNo(BatchName: Code[10]; PostingDate: Date; TemplateName: Code[20]) DocumentNo: Code[20]
    var
        GenJournalBatch: Record "Gen. Journal Batch";
        NoSeries: Codeunit "No. Series";
    begin
        GenJournalBatch.Get(TemplateName, BatchName);
        if GenJournalBatch."No. Series" <> '' then
            DocumentNo := NoSeries.PeekNextNo(GenJournalBatch."No. Series", PostingDate);
    end;

    procedure CalculateTotalInvoiceAmount(AS400Payment: Record AS400Payment; docNo: code[20]): Decimal
    var
        CustLedgerEntry: Record "Cust. Ledger Entry";
        TotalAmount: Decimal;
        UniqueIDExist: Boolean;
    begin
        TotalAmount := 0;

        UniqueIDExist := false;
        if AS400Payment.UNIQUE_ID <> '' then begin
            CustLedgerEntry.Reset();
            CustLedgerEntry.SetRange(UNIQUE_ID, AS400Payment.UNIQUE_ID);
            if not CustLedgerEntry.IsEmpty then
                UniqueIDExist := true;
        end;

        CustLedgerEntry.Reset();
        CustLedgerEntry.SetFilter("Document Type", '%1|%2', CustLedgerEntry."Document Type"::Invoice, CustLedgerEntry."Document Type"::"Credit Memo");
        if UniqueIDExist then
            CustLedgerEntry.SetRange(UNIQUE_ID, AS400Payment.UNIQUE_ID)
        else begin
            CustLedgerEntry.SetRange("Customer No.", AS400Payment.CustCode + '-' + AS400Payment.CustSite);
            CustLedgerEntry.SetRange(TradeID, AS400Payment.TRADEID);
            CustLedgerEntry.SetRange(TradeIDYr, AS400Payment."TRADEID Year");
            CustLedgerEntry.SetRange("Side (A/V)", AS400Payment.SIDE);
            CustLedgerEntry.SetRange(CustCode, AS400Payment.CUSTCODE);
            CustLedgerEntry.SetRange(CustSite, AS400Payment.CUSTSITE);
        end;
        CustLedgerEntry.SetRange(Open, true);
        if CustLedgerEntry.FindSet() then begin
            repeat
                CustLedgerEntry.CalcFields("Remaining Amount");
                TotalAmount += CustLedgerEntry."Remaining Amount";
                CustLedgerEntry.validate("Applies-to ID", docNo);
                CustLedgerEntry.Validate("Amount to Apply", AS400Payment.APPLIED); //CustLedgerEntry."Remaining Amount" //OUTSTANDING
                CustLedgerEntry.Modify();
            until CustLedgerEntry.Next() = 0;
        end;
        exit(TotalAmount);
    end;

    procedure PostGenJournalDocument(GenJournalDoc: Code[20])
    var
        SalesReceivablesSetup: Record "Sales & Receivables Setup";
        GenJouLine: Record "Gen. Journal Line";
        SalesDocID: RecordId;
        RecRef: RecordRef;
        DocNo: Code[20];
        DocType: Integer;
    begin
        SalesReceivablesSetup.Get();
        if SalesReceivablesSetup."AS400 Payment Auto Post" then begin
            GenJouLine.Reset();
            GenJouLine.SetRange("Journal Batch Name", GenLedSetup."AS400 Payment Batch");
            GenJouLine.SetRange("Journal Template Name", GenLedSetup."AS400 Payment Template");
            GenJouLine.SetRange("Document No.", GenJournalDoc);
            if GenJouLine.FindSet() then
                GenJnlPostLine.Run(GenJouLine);
        end;
    end;

}
