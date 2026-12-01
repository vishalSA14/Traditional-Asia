page 50105 "AS400 Trade Document Buffer"
{
    ApplicationArea = All;
    Caption = 'AS400 Trade Document Buffer';
    PageType = List;
    SourceTable = "AS400 Trade Document Buffer";
    InsertAllowed = false;
    Editable = false;
    DeleteAllowed = false;
    ModifyAllowed = false;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Document Type"; Rec."Document Type")
                {
                    ToolTip = 'Specifies the value of the Document Type field.', Comment = '%';
                }
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the value of the No. field.', Comment = '%';
                }
                field("Sell-to Customer No."; Rec."Sell-to Customer No.")
                {
                    ToolTip = 'Specifies the value of the Sell-to Customer No. field.', Comment = '%';
                }
                field("Order Date"; Rec."Order Date")
                {
                    ToolTip = 'Specifies the value of the Order Date field.', Comment = '%';
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ToolTip = 'Specifies the value of the Posting Date field.', Comment = '%';
                }
                field("Shortcut Dimension 1 Code"; Rec."Shortcut Dimension 1 Code")
                {
                    ToolTip = 'Specifies the value of the Shortcut Dimension 1 Code field.', Comment = '%';
                }
                field("Shortcut Dimension 2 Code"; Rec."Shortcut Dimension 2 Code")
                {
                    ToolTip = 'Specifies the value of the Shortcut Dimension 2 Code field.', Comment = '%';
                }
                field(Amount; Rec.Amount)
                {
                    ToolTip = 'Specifies the value of the Amount field.', Comment = '%';
                }
                field("Amount Including VAT"; Rec."Amount Including VAT")
                {
                    ToolTip = 'Specifies the value of the Amount Including VAT field.', Comment = '%';
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action("Show Document")
            {
                ApplicationArea = all;
                Image = Document;

                trigger OnAction()
                var
                    SIH: Record "Sales Invoice Header";
                    SCH: Record "Sales Cr.Memo Header";
                begin
                    if Rec."Document Type" = Rec."Document Type"::Invoice then begin
                        SIH.Reset();
                        SIH.SetRange("No.", Rec."No.");
                        if SIH.FindSet() then
                            Page.Run(Page::"Posted Sales Invoice", SIH);
                    end else if Rec."Document Type" = Rec."Document Type"::"Credit Memo" then begin
                        SCH.Reset();
                        SCH.SetRange("No.", Rec."No.");
                        if SCH.FindSet() then
                            Page.Run(Page::"Posted Sales Credit Memo", SCH);
                    end;
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                actionref("Show Document_promoted"; "Show Document") { }
            }
        }
    }
}
