pageextension 50109 "Applied Customer Entries Ext" extends "Applied Customer Entries"
{
    layout
    {
        addafter("Salesperson Code")
        {
            field("TradeID"; Rec."TradeID")
            { ApplicationArea = all; }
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
        }

    }
}
