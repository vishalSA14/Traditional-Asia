pageextension 50015 "Posted Sales Credit Memo Ext" extends "Posted Sales Credit Memo"
{

    actions
    {
        addlast(processing)
        {
            group("DN Report")
            {
                action("Print Sales Report CN")
                {
                    Caption = 'Print Credit Note(No GST)';
                    ApplicationArea = All;
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedCategory = Category7;
                    Image = PrintReport;
                    trigger OnAction()
                    var
                        SCMH: Record "Sales Cr.Memo Header";
                    begin
                        SCMH.Reset();
                        SCMH.SetRange("No.", Rec."No.");
                        if SCMH.FindFirst() then
                            Report.Run(Report::"Credit Note(No GST)", true, false, SCMH);
                    end;
                }
                action("Related Trade Document")
                {
                    Caption = 'Related Trade Document';
                    ApplicationArea = All;
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedCategory = Process;
                    Image = RelatedInformation;
                    trigger OnAction()
                    var
                        AS400TradeDocument: Codeunit AS400TradeDocument;
                    begin
                        Rec.TestField(TradeID);
                        AS400TradeDocument.GetAS400RelatedPostedDoc(Rec.TradeID, Rec.TradeIDYr, Rec."Side (A/V)", Rec.CustCode, Rec.CustSite, Rec.TradeVerison);
                    end;
                }
            }
        }
    }
}