tableextension 50001 EmpExtended extends Employee
{
    fields
    {
        field(50000; "Desk Code"; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(50001; "Desk Name"; Text[80])
        {
            DataClassification = ToBeClassified;
        }
    }

    var
        myInt: Integer;
}