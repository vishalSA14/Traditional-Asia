pageextension 50002 "Vendor Posting Groups" extends "Vendor Posting Groups"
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
