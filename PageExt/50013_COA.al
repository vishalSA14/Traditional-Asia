pageextension 50013 COAExtended extends "Chart of Accounts"
{
    layout
    {
        addafter(Totaling)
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