table 50101 AS400Customer
{
    Caption = 'AS400 Customer';
    DataClassification = ToBeClassified;
    // LookupPageId = 

    fields
    {
        field(1; "Customer Code"; Code[20])
        {
            Caption = 'Customer Code';
        }
        field(2; "Customer Code City"; Code[30])
        {
            Caption = 'Customer Code City';
        }
        field(3; "Customer Name"; Text[100])
        {
            Caption = 'Customer Name';
        }
        field(4; "Customer Name 2"; Text[50])
        {
            Caption = 'Customer Name 2';
        }
        field(5; Address; Text[100])
        {
            Caption = 'Address';
        }
        field(6; "Address 2"; Text[100])
        {
            Caption = 'Address 2';
        }
        field(7; "Address 3"; Text[100])
        {
            Caption = 'Address 3';
        }
        field(8; "Address 4"; Text[100])
        {
            Caption = 'Address 4';
        }
        field(9; PostCode; Code[50])
        {
            Caption = 'PostCode';
        }
        field(10; City; Text[30])
        {
            Caption = 'City';
        }
        field(11; Country; Text[30])
        {
            Caption = 'Country';
        }
        field(12; LEI; Code[50])
        {
            Caption = 'LEI';
        }
        field(13; RegistrationID; Text[50])
        {
            Caption = 'RegistrationID';
        }
        field(14; SwiftCode; Code[20])
        {
            Caption = 'SwiftCode';
        }
        field(15; "GUC Code"; Code[20])
        {
            Caption = 'GUC Code';
        }
        field(16; ChangeDate; Date)
        {
            Caption = 'Change Date';
        }
        field(17; ChangeTime; Time)
        {
            Caption = 'Change Time';
        }
        field(18; "Processed"; Boolean)
        { Editable = false; }
        field(19; "Processed DateTime"; DateTime)
        { Editable = false; }
        field(20; "File Name"; Text[100])
        { //Editable = false; 
        }
        field(21; "Import DateTime"; DateTime) { Editable = false; }
        field(22; "BC Customer No."; Code[20])
        { Editable = false; }
        field(23; "Error Description"; Code[100])
        {
            Caption = 'Error Description';
        }
    }
    keys
    {
        key(PK; "Customer Code", "Customer Code City", ChangeDate)
        {
            Clustered = true;
        }
    }
    trigger OnInsert()
    begin
        "Import DateTime" := CurrentDateTime;
    end;
}
