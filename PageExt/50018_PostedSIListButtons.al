pageextension 50018 PostedSalesInvListExt extends "Posted Sales Invoices"
{

    actions
    {
        addlast(processing)
        {
            group("DN Report")
            {
                action("Print Sales Report DN")
                {
                    Caption = 'Print Debit Note(No GST)';
                    ApplicationArea = All;
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedCategory = Category7;
                    Image = PrintReport;
                    Visible = ShowDebitNote; //PR 25/06/2025
                    trigger OnAction()
                    var
                        SIH: Record "Sales Invoice Header";
                    begin
                        SIH.Reset();
                        SIH.SetRange("No.", Rec."No.");
                        if SIH.FindFirst() then
                            Report.Run(Report::"Debit Note(No GST)", true, false, SIH);
                    end;
                }
            }
            group("Tax Invoice")
            {
                action("Tax Invoice RHQ-GST")
                {
                    Caption = 'RHQ Management Fee(FC & GST)';
                    ApplicationArea = All;
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedCategory = Category7;
                    Image = PrintReport;
                    Visible = ShowAcRHQGST; //PR 25/06/2025
                    trigger OnAction()
                    var
                        SIH: Record "Sales Invoice Header";
                    begin
                        SIH.Reset();
                        SIH.SetRange("No.", Rec."No.");
                        if SIH.FindFirst() then
                            Report.Run(Report::"Tax Invoice RHQ-GST", true, false, SIH);
                    end;
                }
                action("Tax Invoice RHQ-WHT")
                {
                    Caption = 'RHQ Management Fee(FC & WHT)';
                    ApplicationArea = All;
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedCategory = Category7;
                    Image = PrintReport;
                    Visible = ShowAcRHQWHT; //PR 25/06/2025
                    trigger OnAction()
                    var
                        SIH: Record "Sales Invoice Header";
                    begin
                        SIH.Reset();
                        SIH.SetRange("No.", Rec."No.");
                        if SIH.FindFirst() then
                            Report.Run(Report::"Tax Invoice RHQ-WHT", true, false, SIH);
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
    trigger OnOpenPage()
    begin
        //START PR 25/06/2025
        SalesSetup.get();
        ShowDebitNote := SalesSetup."Debit Note";
        ShowAcRHQGST := SalesSetup."Tax Invoice RHQ-GST";
        ShowAcRHQWHT := SalesSetup."Tax Invoice RHQ-WHT";
        //END PR 25/06/2025
    end;

    var
        SalesSetup: Record "Sales & Receivables Setup";// PR 25/06/2025
        ShowDebitNote, ShowAcRHQGST, ShowAcRHQWHT : Boolean; //PR 25/06/2025

}