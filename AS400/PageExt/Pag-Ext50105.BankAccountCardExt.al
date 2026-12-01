pageextension 50105 "Bank Account Card Ext" extends "Bank Account Card"
{
    layout
    {
        addlast(General)
        {
            field("As400 Bank Code"; Rec."As400 Bank Code")
            {
                ApplicationArea = all;
            }
        }
    }
}
