tableextension 50101 "VAT Product Posting Group Ext" extends "VAT Product Posting Group"
{
    fields
    {
        field(50000; "AS400 Code"; Code[10])
        {
            Caption = 'AS400 Code';
            DataClassification = CustomerContent;
        }
    }
}
