tableextension 50106 "Bank Account Ext" extends "Bank Account"
{
    fields
    {
        field(50000; "As400 Bank Code"; Code[20])
        {
            Caption = 'As400 Bank Code';
            DataClassification = ToBeClassified;
        }
    }
}
