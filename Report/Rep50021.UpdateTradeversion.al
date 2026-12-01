report 50021 "Update Tradeversion"
{
    ApplicationArea = All;
    Caption = 'Update Unique ID';
    UsageCategory = ReportsAndAnalysis;
    ProcessingOnly = true;
    Permissions = tabledata "Sales Cr.Memo Header" = RM,
                tabledata "Sales Invoice Header" = RM,
                tabledata "Cust. Ledger Entry" = RM,
                tabledata "G/L Entry" = RM;
    dataset
    {
        dataitem(AS400DataImport; AS400DataImport)
        {
            DataItemTableView = where("Invoice Created" = filter(true), UNIQUE_ID = filter(<> ''));
            trigger OnAfterGetRecord()
            var
                SalesInvHdr: Record "Sales Invoice Header";
                SalesCrMemo: Record "Sales Cr.Memo Header";
                CustLedgerEntry: Record "Cust. Ledger Entry";
                GLEntry: Record "G/L Entry";
                PostedNo: Code[20];
            begin
                if "Posted Sales Invoice No." <> '' then begin
                    // if SalesInvHdr.get("Posted Sales Invoice No.") then begin
                    //     SalesInvHdr.TradeVerison := TradeVerison;
                    //     SalesInvHdr.Modify();
                    // end;
                    PostedNo := "Posted Sales Invoice No.";
                end;
                if "Posted Sales Cr Memo No." <> '' then begin
                    // if SalesCrMemo.get("Posted Sales Cr Memo No.") then begin
                    //     SalesCrMemo.TradeVerison := TradeVerison;
                    //     SalesCrMemo.Modify();
                    // end;
                    PostedNo := "Posted Sales Cr Memo No.";

                end;
                CustLedgerEntry.Reset();
                CustLedgerEntry.SetRange("Document No.", PostedNo);
                if CustLedgerEntry.FindSet() then
                    repeat
                        // CustLedgerEntry.TradeVerison := TradeVerison;
                        CustLedgerEntry.UNIQUE_ID := UNIQUE_ID;
                        CustLedgerEntry.Modify();
                    until CustLedgerEntry.Next() = 0;

                GLEntry.Reset();
                GLEntry.SetRange("Document No.", PostedNo);
                if GLEntry.FindSet() then
                    repeat
                        // GLEntry.TradeVerison := TradeVerison;
                        GLEntry.UNIQUE_ID := UNIQUE_ID;
                        GLEntry.Modify();
                    until GLEntry.Next() = 0;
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

    trigger OnPostReport()
    begin
        Message('Update Completed');
    end;
}
