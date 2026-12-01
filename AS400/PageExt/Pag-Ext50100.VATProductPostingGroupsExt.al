pageextension 50100 "VAT Product Posting Groups Ext" extends "VAT Product Posting Groups"
{
    layout
    {
        addafter(Description)
        {
            field("AS400 Code"; Rec."AS400 Code")
            {
                ApplicationArea = all;
            }
        }
    }
}
