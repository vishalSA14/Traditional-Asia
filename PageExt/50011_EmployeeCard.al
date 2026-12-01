pageextension 50011 EmpCardExtended extends "Employee Card"
{
    layout
    {
        addafter("Job Title")
        {
            field("Desk Code"; Rec."Desk Code")
            {
                ApplicationArea = All;
            }
            field("Desk Name"; Rec."Desk Name")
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