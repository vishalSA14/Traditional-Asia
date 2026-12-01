report 50009 "Update Cust Led Entries"
{
    ApplicationArea = All;
    Caption = 'Update Cust Led Entries';
    UsageCategory = ReportsAndAnalysis;
    ProcessingOnly = true;
    Permissions = tabledata "Cust. Ledger Entry" = RM;
    dataset
    {
        dataitem(SalesInvoiceHeader; "Sales Invoice Header")
        {
            DataItemTableView = where(TradeID = filter(<> ''));
            trigger OnAfterGetRecord()
            var
                CustLedEntry: Record "Cust. Ledger Entry";
            begin
                CustLedEntry.Reset();
                CustLedEntry.SetRange("Document No.", "No.");
                CustLedEntry.SetRange("Posting Date", "Posting Date");
                if CustLedEntry.FindSet() then begin
                    CustLedEntry.TradeID := TradeID;
                    CustLedEntry.TradeIDYr := TradeIDYr;
                    CustLedEntry."Side (A/V)" := "Side (A/V)";
                    CustLedEntry.CustCode := CustCode;
                    CustLedEntry.CustSite := CustSite;
                    CustLedEntry."AS400 Invoice" := true;
                    CustLedEntry.Modify();
                end;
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
}
