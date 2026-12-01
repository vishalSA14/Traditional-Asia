pageextension 50017 BankAccExt extends Currencies
{
    layout
    {
        addlast(Control1)
        {
            field("Bank Account"; Rec."Bank Account")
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