pageextension 50012 GLExtended extends "G/L Account Card"
{
    layout
    {
        addlast(General)
        {
            field("Group Account Code"; Rec."Group Account Code")
            {
                ApplicationArea = All;
            }
            field("Group Account Name"; Rec."Group Account Name")
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        // Add changes to page actions here
    }

    var
        myInt: Integer;
}