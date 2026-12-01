pageextension 50104 "Customer Card Ext" extends "Customer Card"
{
    layout
    {
        addafter(Statistics)
        {
            group(IMOS)
            {
                field("Address 3"; Rec."Address 3")
                {
                    ApplicationArea = all;
                }
                field("Address 4"; Rec."Address 4")
                {
                    ApplicationArea = all;
                }
                field(LEI; Rec.LEI)
                {
                    ApplicationArea = all;
                }
                field("GUC Code"; Rec."GUC Code")
                {
                    ApplicationArea = all;
                }
            }
        }
        //Start MP-10/12/2025
        addlast(General)
        {
            field("AS400 Intercom Customer"; Rec."AS400 Intercom Customer")
            {
                ApplicationArea = All;
            }
        }
        //End
    }
}
