codeunit 50002 "Custom Code"
{
    Permissions = tabledata "G/L Entry" = rm;
    [EventSubscriber(ObjectType::Codeunit, codeunit::"Gen. Jnl.-Post Line", 'OnPostDtldCVLedgEntryOnBeforeCreateGLEntryGainLoss', '', false, false)]
    local procedure OnPostDtldCVLedgEntryOnBeforeCreateGLEntryGainLoss(var GenJournalLine: Record "Gen. Journal Line"; DtldCVLedgEntryBuffer: Record "Detailed CV Ledg. Entry Buffer"; var Unapply: Boolean; var AccNo: Code[20]; var IsHandled: Boolean)
    begin
        if DtldCVLedgEntryBuffer."Entry Type" in [DtldCVLedgEntryBuffer."Entry Type"::"Realized Loss", DtldCVLedgEntryBuffer."Entry Type"::"Realized Gain"] then
            GenJournalLine."Realized Entry" := true;
    end;

    [EventSubscriber(ObjectType::Codeunit, codeunit::"Gen. Jnl.-Post Line", 'OnBeforeCreateGLEntryGainLossInsertGLEntry', '', false, false)]
    local procedure OnBeforeCreateGLEntryGainLossInsertGLEntry(var GenJnlLine: Record "Gen. Journal Line"; var GLEntry: Record "G/L Entry")
    begin
        GLEntry."Realized Entry" := GenJnlLine."Realized Entry";
    end;

    [EventSubscriber(ObjectType::Table, Database::"G/L Entry", 'OnAfterCopyGLEntryFromGenJnlLine', '', false, false)]
    local procedure OnAfterCopyGLEntryFromGenJnlLine(var GLEntry: Record "G/L Entry"; var GenJournalLine: Record "Gen. Journal Line")
    var
        Compinfo: Record "Company Information";
        StartPos: Integer;
    begin
        // GLEntry."AS400 Reference No." := GetAs400RefNo(GLEntry);
        GLEntry."AS400 Document" := GenJournalLine."AS400 Invoice";
        if GenJournalLine."AS400 Invoice" then
            GLEntry."Exported to AS400" := true;
        GLEntry."Posting Description" := GenJournalLine."Posting Description";
        GLEntry.TradeID := GenJournalLine.TradeID;
        GLEntry.TradeIDYr := GenJournalLine.TradeIDYr;
        GLEntry.CustCode := GenJournalLine.CustCode;
        GLEntry.CustSite := GenJournalLine.CustSite;
        GLEntry.TradeVerison := GenJournalLine.TradeVerison;
        GLEntry."Side (A/V)" := GenJournalLine."Side (A/V)";
        GLEntry.TRADE_SEQUENCE := GenJournalLine.TRADE_SEQUENCE;
        GLEntry.UNIQUE_ID := GenJournalLine.UNIQUE_ID;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Gen. Journal Line", 'OnAfterCopyGenJnlLineFromSalesHeader', '', false, false)]
    local procedure OnAfterCopyGenJnlLineFromSalesHeader(SalesHeader: Record "Sales Header"; var GenJournalLine: Record "Gen. Journal Line")
    begin
        GenJournalLine."AS400 Invoice" := SalesHeader."AS400 Invoice";
        GenJournalLine.TradeID := SalesHeader.TradeID;
        GenJournalLine.TradeIDYr := SalesHeader.TradeIDYr;
        GenJournalLine."Side (A/V)" := SalesHeader."Side (A/V)";
        GenJournalLine.CustCode := SalesHeader.CustCode;
        GenJournalLine.CustSite := SalesHeader.CustSite;
        GenJournalLine.TradeVerison := SalesHeader.TradeVerison;
        GenJournalLine.UNIQUE_ID := SalesHeader.UNIQUE_ID;
    end;

    procedure GetAs400RefNo(GLEntry: Record "G/L Entry"): Text
    var
        Compinfo: Record "Company Information";
        StartPos: Integer;
        Month: Integer;
        MonthLength: Integer;
        RefDocNo: Code[8];
        ReadLen: Integer;
    begin
        Compinfo.get();
        IF (GLEntry."Source Code" = 'EXCHRATADJ') then begin
            Compinfo.TestField("EXCHRATADJ AS400 Doc Length");
            Compinfo.TestField("EXCHRATADJ AS400 Doc Prefix");
            ReadLen := Compinfo."EXCHRATADJ AS400 Doc Length";
        end else begin
            Compinfo.TestField("AS400 Doc Length");
            ReadLen := Compinfo."AS400 Doc Length";
        end;

        StartPos := (StrLen(GLEntry."Document No.") - ReadLen);
        if StartPos < 0 then
            StartPos := 0;
        RefDocNo := CopyStr(GLEntry."Document No.", StartPos + 1, ReadLen);

        StartPos := StrPos(RefDocNo, '-');
        while StartPos <> 0 do begin
            StartPos := StrPos(RefDocNo, '-');
            if StartPos <> 0 then
                RefDocNo := CopyStr(RefDocNo, StartPos + 1, StrLen(RefDocNo));
        end;
        IF (GLEntry."Source Code" <> 'EXCHRATADJ') then begin
            Month := Date2DMY(GLEntry."Posting Date", 2); //Today
            if StrLen(Format(Month)) = 1 then
                RefDocNo := RefDocNo + '0' + Format(Month)
            else
                RefDocNo := RefDocNo + Format(Month);
        end else
            RefDocNo := Compinfo."EXCHRATADJ AS400 Doc Prefix" + RefDocNo;

        exit(RefDocNo);
    end;

    //Code for Table "Invoice Posting Buffer"
    // [EventSubscriber(ObjectType::Table, Database::"Invoice Posting Buffer", OnAfterPrepareSales, '', false, false)]
    // local procedure OnAfterPrepareSales(var SalesLine: Record "Sales Line"; var InvoicePostingBuffer: Record "Invoice Posting Buffer")
    // var
    //     recCustomer: Record Customer;
    // begin
    //     InvoicePostingBuffer."Posting Description" := SalesLine."Posting Description";
    // end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales Post Invoice Events", OnAfterPrepareInvoicePostingBuffer, '', false, false)]
    local procedure OnAfterPrepareInvoicePostingBuffer(var SalesLine: Record "Sales Line"; var InvoicePostingBuffer: Record "Invoice Posting Buffer")
    begin
        InvoicePostingBuffer."Posting Description" := SalesLine."Posting Description";
    end;

    [EventSubscriber(ObjectType::Table, database::"Invoice Posting Buffer", 'OnAfterCopyToGenJnlLine', '', false, false)]
    local procedure OnAfterCopyToGenJnlLine(var GenJnlLine: Record "Gen. Journal Line"; InvoicePostingBuffer: Record "Invoice Posting Buffer");
    begin
        GenJnlLine."Posting Description" := InvoicePostingBuffer."Posting Description";
    end;

    [EventSubscriber(ObjectType::Table, Database::"Cust. Ledger Entry", 'OnAfterCopyCustLedgerEntryFromGenJnlLine', '', true, true)]
    local procedure CLE_OnAfterCopyCustLedgerEntryFromGenJnlLine(var CustLedgerEntry: Record "Cust. Ledger Entry"; GenJournalLine: Record "Gen. Journal Line")
    begin
        CustLedgerEntry.TradeID := GenJournalLine.TradeID;
        CustLedgerEntry.TradeIDYr := GenJournalLine.TradeIDYr;
        CustLedgerEntry."Side (A/V)" := GenJournalLine."Side (A/V)";
        CustLedgerEntry.CustCode := GenJournalLine.CustCode;
        CustLedgerEntry.CustSite := GenJournalLine.CustSite;
        CustLedgerEntry.TradeVerison := GenJournalLine.TradeVerison;
        CustLedgerEntry."AS400 Invoice" := GenJournalLine."AS400 Invoice";
        CustLedgerEntry.UNIQUE_ID := GenJournalLine.UNIQUE_ID;
    end;

    [EventSubscriber(ObjectType::Codeunit, codeunit::"Gen. Jnl.-Post Line", 'OnAfterGLFinishPosting', '', true, true)]
    local procedure OnAfterGLFinishPosting(GLEntry: Record "G/L Entry"; var GenJnlLine: Record "Gen. Journal Line"; var IsTransactionConsistent: Boolean; FirstTransactionNo: Integer; var GLRegister: Record "G/L Register"; var TempGLEntryBuf: Record "G/L Entry" temporary; var NextEntryNo: Integer; var NextTransactionNo: Integer)
    var
        AS400Payment: Record AS400Payment;
    begin
        AS400Payment.Reset();
        AS400Payment.SetRange(TRADEID, GLEntry.TradeID);
        AS400Payment.SetRange(TRADE_SEQUENCE, GLEntry.TRADE_SEQUENCE);
        AS400Payment.SetRange(SIDE, GLEntry."Side (A/V)");
        AS400Payment.SetRange(CUSTCODE, GLEntry.CustCode);
        AS400Payment.SetRange(CUSTSITE, GLEntry.CustSite);
        if AS400Payment.FindFirst() then begin
            AS400Payment."Posted Payment No." := GLEntry."Document No.";
            AS400Payment.Modify();
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, codeunit::"Gen. Jnl.-Post Line", OnPostDeferralPostBufferOnBeforeInsertGLEntryForGLAccount, '', true, true)]
    local procedure OnPostDeferralPostBufferOnBeforeInsertGLEntryForGLAccount(GenJournalLine: Record "Gen. Journal Line"; DeferralPostingBuffer: Record "Deferral Posting Buffer"; var GLEntry: Record "G/L Entry")
    begin
        GLEntry."AS400 Reference No." := GetAs400RefNo(GLEntry);
    end;

    [EventSubscriber(ObjectType::Codeunit, codeunit::"Gen. Jnl.-Post Line", OnPostDeferralPostBufferOnBeforeInsertGLEntryForDeferralAccount, '', true, true)]
    local procedure OnPostDeferralPostBufferOnBeforeInsertGLEntryForDeferralAccount(GenJournalLine: Record "Gen. Journal Line"; DeferralPostingBuffer: Record "Deferral Posting Buffer"; var GLEntry: Record "G/L Entry")
    begin
        GLEntry."AS400 Reference No." := GetAs400RefNo(GLEntry);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Line", 'OnAfterInsertGlobalGLEntry', '', true, true)]
    local procedure "Gen. Jnl.-Post Line_OnAfterInsertGlobalGLEntry"(var GLEntry: Record "G/L Entry"; var TempGLEntryBuf: Record "G/L Entry"; var NextEntryNo: Integer; GenJnlLine: Record "Gen. Journal Line")
    var
    begin
        GLEntry."AS400 Reference No." := GetAs400RefNo(GLEntry);
        GLEntry.Modify();
    end;
}
