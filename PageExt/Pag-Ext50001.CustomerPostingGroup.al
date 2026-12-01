pageextension 50001 "Customer Posting Group" extends "Customer Posting Groups"
{
    layout
    {
        addafter("Credit Rounding Account")
        {
            field("Include AS 400 Account"; Rec."Include AS 400 Account")
            {
                ApplicationArea = all;
            }
        }
    }
}
