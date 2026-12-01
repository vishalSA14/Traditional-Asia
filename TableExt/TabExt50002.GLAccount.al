tableextension 50002 GLExtend extends "G/L Account"
{
    fields
    {
        field(50000; "Group Account Code"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50001; "Group Account Name"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
    }

    var
        myInt: Integer;
}