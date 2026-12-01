//Start MP-10/12/2025
pageextension 50110 CustomerListExt extends "Customer List"
{

    layout
    {
        addafter(Name)
        {
            field("AS400 Intercom Customer"; Rec."AS400 Intercom Customer")
            {
                ApplicationArea = All;
                Importance = Additional;
            }
        }
    }
}


