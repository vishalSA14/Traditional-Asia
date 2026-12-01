report 50011 "AS400 Payment Reconcilation"
{
    ApplicationArea = All;
    Caption = 'AS400 Payment Reconcilation';
    UsageCategory = ReportsAndAnalysis;
    RDLCLayout = './Report/Layout/AS400PaymentReconcilation.rdl';
    dataset
    {
        dataitem(AS400Payment; AS400Payment)
        {
            RequestFilterFields = PostDateDay, PostDateMth, PostDateYr;
            DataItemTableView = sorting("Payment ID", CUSTCODE, CUSTSITE, PostDateDay, PostDateMth, PostDateYr);
            column(applied; applied)
            {
            }
            column(Payment_ID; "Payment ID") { }
            column(PostingDate; PostingDate)
            {
            }
            column(COABalance; COABalance)
            { }
            column(UnpostedTrade; UnpostedTrade) { }
            trigger OnAfterGetRecord()
            begin
                PostingDate := DMY2Date(PostDateDay, PostDateMth, PostDateYr);
                if (tradeDay = 0) or (tradeDay <> PostDateDay) then
                    Clear(UnpostedTrade);
                if not "Payment Created" then
                    if UnpostedTrade = '' then
                        UnpostedTrade := TradeID
                    else begin
                        if StrPos(UnpostedTrade, TradeID) = 0 then
                            UnpostedTrade := UnpostedTrade + ',' + TradeID;
                    end;
                Clear(COABalance);

                if ((As400paymentID = '') or (CustomerCode = '') or (CustomerSite = '') or (gPostDateDay = 0) or (gPostDateMonth = 0) or (gPostDateYear = 0)) or
                                    ((As400paymentID <> AS400Payment."Payment ID") or (CustomerCode <> AS400Payment.CustCode) or (CustomerSite <> AS400Payment.CustSite)
                                    or (gPostDateDay <> AS400Payment.PostDateDay) or (gPostDateMonth <> AS400Payment.PostDateMth) or (gPostDateYear <> AS400Payment.PostDateYr)) then begin

                    CustLedgerEntry.Reset();
                    CustLedgerEntry.SetRange("Document No.", Format(PAYMENTID_YEAR) + '-' + "Payment ID");
                    CustLedgerEntry.SetRange("Posting Date", PostingDate);
                    CustLedgerEntry.SetRange("AS400 Invoice", true);
                    CustLedgerEntry.SetRange(CUSTCODE, CUSTCODE);
                    CustLedgerEntry.SetRange(CUSTSITE, CUSTSITE);
                    if CustLedgerEntry.FindSet() then
                        repeat
                            CustLedgerEntry.CalcFields(Amount);
                            COABalance := Abs(CustLedgerEntry.Amount);
                        until CustLedgerEntry.Next() = 0;
                end;

                As400paymentID := AS400Payment."Payment ID";
                CustomerCode := AS400Payment.CustCode;
                CustomerSite := AS400Payment.CustSite;
                gPostDateDay := PostDateDay;
                gPostDateMonth := PostDateMth;
                gPostDateYear := PostDateYr;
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
        CustLedgerEntry: Record "Cust. Ledger Entry";
        PostingDate: Date;
        COABalance: Decimal;
        UnpostedTrade: Text;
        tradeDay: Integer;
        As400paymentID: Code[20];
        CustomerCode: Code[20];
        CustomerSite: Code[20];
        gPostDateDay, gPostDateMonth, gPostDateYear : Integer;
}
