pageextension 50022 "Sales Invoice Ext" extends "Sales Invoice"
{
    layout
    {
        addafter("External Document No.")
        {
            field("Po No."; Rec."Po No.")
            {
                ApplicationArea = all;
            }
        }
    }
}
