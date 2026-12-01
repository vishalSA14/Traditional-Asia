tableextension 50103 "Ext_Customer" extends Customer
{
    fields
    {
        field(50100; "Address 3"; Text[100])
        {

        }
        field(50101; "Address 4"; Text[100])
        {

        }
        field(50102; LEI; code[50])
        {

        }
        field(50103; SwiftCode; Code[20])
        {

        }
        field(50104; "GUC Code"; Code[20])
        {
            Caption = 'GUC Code';
        }
        //Start MP-10/12/2025
        field(50105; "AS400 Intercom Customer"; Code[20])
        {
            Caption = 'AS400 Intercom Customer';
            TableRelation = Customer."No.";
            trigger OnValidate()
            begin
                if "AS400 Intercom Customer" = "No." then
                    Error('You can not select the same customer');
            end;
        }
        //End

    }

    keys
    {
        // Add changes to keys here
    }

    fieldgroups
    {
        // Add changes to field groups here
    }

    var
        myInt: Integer;
}