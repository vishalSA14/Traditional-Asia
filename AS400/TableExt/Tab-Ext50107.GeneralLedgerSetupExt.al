tableextension 50107 "General Ledger Setup Ext" extends "General Ledger Setup"
{
    fields
    {
        field(50000; "AS400 Payment Template"; Code[20])
        {
            Caption = 'AS400 Payment Template';
            DataClassification = ToBeClassified;
            TableRelation = "Gen. Journal Template".Name;
        }
        field(50001; "AS400 Payment Batch"; Code[20])
        {
            Caption = 'AS400 Payment Batch';
            DataClassification = ToBeClassified;
            TableRelation = "Gen. Journal Batch".Name where("Journal Template Name" = field("AS400 Payment Template"));
        }
        field(50002; "AS400 Payment Diff Adjust A/C"; Code[20])
        {
            TableRelation = "G/L Account";
        }
        field(50003; "Use Diiference Adjustment"; Boolean)
        { }
        field(50004; "AS400 Cost Center Dimension"; Code[20])
        {
            Caption = 'AS400 Cost Center Dimension';
            DataClassification = ToBeClassified;
            TableRelation = Dimension.Code;
        }
        field(50005; "AS400 Cost Center Dim Value"; Code[20])
        {
            Caption = 'As400 Customer CC dimension value';
            DataClassification = ToBeClassified;
            TableRelation = "Dimension Value".Code where("Dimension Code" = field("AS400 Cost Center Dimension"));
        }
    }
}
