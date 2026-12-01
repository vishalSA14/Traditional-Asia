report 50010 "AS400 Invoice Reconcilation"
{
    ApplicationArea = All;
    Caption = 'AS400 Invoice Reconcilation';
    UsageCategory = ReportsAndAnalysis;
    RDLCLayout = './Report/Layout/AS400InvoiceReconcilation.rdl';
    dataset
    {
        dataitem(AS400DataImport; AS400DataImport)
        {
            RequestFilterFields = PostDayTrade, PostMthTrade, PostYrTrade;
            DataItemTableView = sorting(PostDayTrade, PostMthTrade, PostYrTrade);
            column(brokerage; invoiceBrokerage)
            {
            }
            column(PostingDate; PostingDate)
            {
            }
            column(COABalance; COABalance)
            { }
            column(UnpostedTrade; UnpostedTrade) { }
            trigger OnAfterGetRecord()
            begin
                PostingDate := DMY2Date(PostDayTrade, PostMthTrade, PostYrTrade);
                if (tradeDay = 0) or (tradeDay <> PostDayTrade) then
                    Clear(UnpostedTrade);
                if not "Invoice Created" then
                    if UnpostedTrade = '' then
                        UnpostedTrade := TradeID
                    else begin
                        if StrPos(UnpostedTrade, TradeID) = 0 then
                            UnpostedTrade := UnpostedTrade + ',' + TradeID;
                    end;
                Clear(COABalance);
                SalesInvHeader.Reset();
                SalesInvHeader.SetRange("Posting Date", PostingDate);
                SalesInvHeader.SetFilter(TradeID, '<>%1', '');
                if SalesInvHeader.FindSet() then
                    repeat
                        CustLedgerEntry.SetRange("Document No.", SalesInvHeader."No.");
                        CustLedgerEntry.SetRange("Posting Date", SalesInvHeader."Posting Date");
                        if CustLedgerEntry.FindSet() then
                            CustLedgerEntry.CalcFields("Amount (LCY)");
                        COABalance += CustLedgerEntry."Amount (LCY)";//SalesInvHeader."Amount Including VAT";
                    until SalesInvHeader.Next() = 0;
                SalesCrMemoHeader.Reset();
                SalesCrMemoHeader.SetRange("Posting Date", PostingDate);
                SalesCrMemoHeader.SetFilter(TradeID, '<>%1', '');
                if SalesCrMemoHeader.FindSet() then
                    repeat
                        //SalesCrMemoHeader.CalcFields(Amount, "Amount Including VAT");
                        CustLedgerEntry.SetRange("Document No.", SalesCrMemoHeader."No.");
                        CustLedgerEntry.SetRange("Posting Date", SalesCrMemoHeader."Posting Date");
                        if CustLedgerEntry.FindSet() then
                            CustLedgerEntry.CalcFields("Amount (LCY)");
                        COABalance -= Abs(CustLedgerEntry."Amount (LCY)"); //SalesCrMemoHeader."Amount Including VAT";
                    until SalesCrMemoHeader.Next() = 0;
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
                }
            }
        }
        actions
        {
            area(Processing)
            {
            }
        }
    }

    var
        SalesInvHeader: Record "Sales Invoice Header";
        SalesCrMemoHeader: Record "Sales Cr.Memo Header";
        CustLedgerEntry: Record "Cust. Ledger Entry";
        PostingDate: Date;
        COABalance: Decimal;
        UnpostedTrade: Text;
        tradeDay: Integer;
}
