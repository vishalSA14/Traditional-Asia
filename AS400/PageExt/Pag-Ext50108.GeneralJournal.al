pageextension 50108 "General Journal" extends "General Journal"
{
    layout
    {
        addafter("Applies-to Doc. No.")
        {
            field("TradeID"; Rec."TradeID")
            {
                ApplicationArea = all;

            }
        }
    }
}
