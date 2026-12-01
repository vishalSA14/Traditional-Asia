pageextension 50025 "IC General Journal Ext" extends "IC General Journal"
{
    layout
    {
        addafter(Amount)
        {
            field("Amount (LCY)"; Rec."Amount (LCY)")
            {
                ApplicationArea = all;
            }
        }
    }
}
