pageextension 50021 "GL Entry Ext" extends "General Ledger Entries"
{
    layout
    {
        modify("Source Currency Code")
        {
            Visible = false;
        }
        modify("Source Currency Amount")
        {
            Visible = false;
        }
        addafter("Document No.")
        {
            field("AS400 Reference No."; Rec."AS400 Reference No.")
            {
                ApplicationArea = all;
            }
            field("Old AS400 Reference No."; Rec."Old AS400 Reference No.")
            {
                ApplicationArea = all;
            }
            field("AS400 Document"; Rec."AS400 Document")
            {
                ApplicationArea = all;
            }
            field(TradeID; Rec.TradeID)
            {
                ApplicationArea = all;
            }
            field("Posting Description"; Rec."Posting Description")
            {
                ApplicationArea = all;
            }
            field(TradeIDYr; Rec.TradeIDYr)
            {
                ApplicationArea = all;
                Visible = false;
            }
            field("Side (A/V)"; Rec."Side (A/V)")
            {
                ApplicationArea = all;
                Visible = false;
            }
            field(CustCode; Rec.CustCode)
            { ApplicationArea = all; Visible = false; }
            field(CustSite; Rec.CustSite)
            {
                ApplicationArea = all;
                Visible = false;
            }
            //Satrt MP-10/12/2025
            field(UNIQUE_ID; Rec.UNIQUE_ID)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the UNIQUE_ID field.', Comment = '%';
            }
            //End
        }
        addafter("Shortcut Dimension 8 Code")
        {
            field("Exported to AS400"; Rec."Exported to AS400")
            {
                ApplicationArea = all;
            }
            field("Exported to AS400 By"; Rec."Exported to AS400 By")
            {
                ApplicationArea = all;
            }
            field("Exported Date"; Rec."Exported Date")
            {
                ApplicationArea = all;
            }

        }
    }
    actions
    {
        addafter(ChangeDimensions)
        {
            action(GetAs400RefNo)
            {
                ApplicationArea = all;
                Caption = 'Get AS400 Ref No';
                Image = GetSourceDoc;

                trigger OnAction()
                var
                    CustomCode: Codeunit "Custom Code";
                begin
                    CustomCode.GetAs400RefNo(Rec);
                end;
            }
        }
        addafter(ChangeDimensions_Promoted)
        {
            actionref(GetAs400RefNo_promoted; GetAs400RefNo) { }
        }
    }
}
