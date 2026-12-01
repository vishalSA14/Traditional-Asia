tableextension 50003 "Company Information Ext" extends "Company Information"
{
    fields
    {
        field(50008; "Credit Terms"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50001; "Picture 2"; Blob)
        {
            Caption = 'Picture 2';
            SubType = Bitmap;
            trigger OnValidate()
            begin

            end;
        }
        field(50002; "Upload GL Trade User"; code[20])
        {
            Caption = 'Upload GL Trade User';
            TableRelation = User."User Name";
            ValidateTableRelation = false;
        }
        field(50003; "Company Code"; code[20])
        {
            Caption = 'Company Code';
        }
        field(50004; "Cost Center Dimension Code"; code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = Dimension;
        }
        field(50005; "AP Dimension Code"; code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = Dimension;
        }
        field(50006; "AR Dimension Code"; code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = Dimension;
        }
        field(50007; "IC Dimension Code"; code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = Dimension;
        }
        field(50050; "AS400 Doc Length"; Integer)
        {
            DataClassification = ToBeClassified;
            Caption = 'AS400 Doc No Length';
            MaxValue = 6;
        }
        field(50051; "EXCHRATADJ AS400 Doc Length"; Integer)
        {
            DataClassification = ToBeClassified;
            Caption = 'EXCHRATADJ AS400 Doc No Length';
            MaxValue = 5;
        }
        field(50052; "EXCHRATADJ AS400 Doc Prefix"; Text[3])
        {
            DataClassification = ToBeClassified;
            Caption = 'EXCHRATADJ AS400 Doc Prefix';
        }
        field(50053; "Bus. Posting Group Site"; Code[20])
        {
            Caption = 'DOMESTIC Site';
        }
        field(50054; "FOREIGN Gen. Bus. Post. Group"; Code[20])
        {
            TableRelation = "Gen. Business Posting Group";
        }
        field(50055; "DOMESTIC Gen. Bus. Post. Group"; Code[20])
        {
            TableRelation = "Gen. Business Posting Group";
        }
        field(50056; "FOREIGN VAT Bus. Post. Group"; Code[20])
        {
            TableRelation = "VAT Business Posting Group";
        }
        field(50057; "DOMESTIC VAT Bus. Post. Group"; Code[20])
        {
            TableRelation = "VAT Business Posting Group";
        }
        field(50058; "Customer Posting Group"; Code[20])
        {
            TableRelation = "Customer Posting Group";
        }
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