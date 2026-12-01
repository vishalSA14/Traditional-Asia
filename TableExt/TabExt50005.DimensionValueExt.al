tableextension 50005 "Dimension Value_Ext" extends "Dimension Value"
{
    fields
    {
        field(50000; "AS 400 Account No."; Code[20])
        {
            Caption = 'AS 400 Account No.';
            DataClassification = ToBeClassified;
        }
        field(50001; "AS 400 Account Name"; Text[100])
        {
            Caption = 'AS 400 Account Name';
            DataClassification = ToBeClassified;
        }
    }
}
