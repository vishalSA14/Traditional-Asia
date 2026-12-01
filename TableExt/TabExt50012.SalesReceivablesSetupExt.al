tableextension 50012 "Sales Receivables Setup Ext" extends "Sales & Receivables Setup"
{
    fields
    {
        field(50000; "Discount Item"; Code[20])
        {
            Caption = 'Discount Item';
            TableRelation = Item;
            DataClassification = CustomerContent;
        }
        field(50001; "AS400 Sales Invoice Nos"; Code[20])
        {
            Caption = 'AS400 Sales Invoice Nos';
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }
        field(50002; "AS400 Posted Sales Invoice Nos"; Code[20])
        {
            Caption = 'AS400 Posted Sales Invoice Nos';
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }
        field(50003; "Posting Description Prefix"; Code[10])
        { }
        field(50004; "AS400 Invoice Auto Post"; Boolean)
        { }
        field(50005; "AS400 Payment Auto Post"; Boolean)
        { }
        field(50006; "Reconciliation Email To"; Text[250])
        {
            Caption = 'Reconciliation Email To';
            DataClassification = CustomerContent;
        }
        field(50007; "Reconciliation Email CC"; Text[250])
        {
            Caption = 'Reconciliation Email CC';
            DataClassification = CustomerContent;
        }
        //Start PR 25/06/2025
        field(50008; "Show GST Reg No."; Boolean)
        {
            Caption = 'Show GST Reg No.';
            DataClassification = CustomerContent;
        }
        field(50010; "Debit Note"; Boolean)
        {
            Caption = 'Enable Print Debit Note(No GST)';
        }
        field(50011; "Tax Invoice RHQ-GST"; Boolean)
        {
            Caption = 'Enable RHQ Management Fee(FC & GST)';
        }
        field(50012; "Tax Invoice RHQ-WHT"; Boolean)
        {
            Caption = 'Enable RHQ Management Fee(FC & WHT)';
        }
        //END PR 25/06/2025
        //Start MP 25/09/2025

        field(50013; "Currency Dimension"; Code[20])
        {
            Caption = 'Currency Dimension';
            TableRelation = Dimension.Code;
            DataClassification = CustomerContent;
        }
        //END MP 25/09/2025

    }
}
