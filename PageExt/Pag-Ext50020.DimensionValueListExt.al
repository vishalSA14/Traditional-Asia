pageextension 50020 "Dimension Values" extends "Dimension Values"
{
    layout
    {
        addafter(Blocked)
        {
            field("AS 400 Account No."; Rec."AS 400 Account No.")
            {
                ApplicationArea = all;
            }
            field("AS 400 Account Name"; Rec."AS 400 Account Name")
            {
                ApplicationArea = all;
            }
        }
    }
}
