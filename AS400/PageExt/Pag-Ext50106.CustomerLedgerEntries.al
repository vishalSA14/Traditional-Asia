pageextension 50106 "Customer Ledger Entries Ext" extends "Customer Ledger Entries"
{
    layout
    {
        addlast(Control1)
        {
            field(TradeID; Rec.TradeID)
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
            field("AS400 Invoice"; Rec."AS400 Invoice")
            {
                ApplicationArea = all;
                Visible = false;
            }
            field(UNIQUE_ID; Rec.UNIQUE_ID)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the UNIQUE_ID field.', Comment = '%';
            }
        }
    }
}
