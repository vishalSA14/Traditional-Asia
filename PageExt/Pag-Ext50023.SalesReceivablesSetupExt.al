pageextension 50023 "Sales & Receivables SetupExt" extends "Sales & Receivables Setup"
{
    layout
    {
        addafter("Dynamics 365 Sales")
        {
            group(AS400)
            {
                field("Discount Item"; Rec."Discount Item")
                {
                    ApplicationArea = all;
                }
                field("AS400 Sales Invoice Nos"; Rec."AS400 Sales Invoice Nos")
                { ApplicationArea = all; }
                field("AS400 Posted Sales Invoice Nos"; Rec."AS400 Posted Sales Invoice Nos")
                { ApplicationArea = all; }
                field("Posting Description Prefix"; Rec."Posting Description Prefix")
                {
                    ApplicationArea = all;
                }
                field("AS400 Invoice Auto Post"; Rec."AS400 Invoice Auto Post")
                {
                    ApplicationArea = all;
                }
                field("AS400 Payment Auto Post"; Rec."AS400 Payment Auto Post")
                {
                    ApplicationArea = all;
                }
                field("Reconciliation Email To"; Rec."Reconciliation Email To")
                {
                    ApplicationArea = all;
                }
                field("Reconciliation Email CC"; Rec."Reconciliation Email CC")
                {
                    ApplicationArea = all;
                }
                //START PR 25/06/2025
                field("Show GST Reg No."; Rec."Show GST Reg No.")
                {
                    ApplicationArea = All;
                }
                field("Debit Note"; Rec."Debit Note")
                {
                    ApplicationArea = All;
                }
                field("Tax Invoice RHQ-GST"; Rec."Tax Invoice RHQ-GST")
                {
                    ApplicationArea = All;
                }
                field("Tax Invoice RHQ-WHT"; Rec."Tax Invoice RHQ-WHT")
                {
                    ApplicationArea = All;
                }
                // END PR 25/06/2025
                //START MP 25/09/2025
                field("Currency Dimension"; Rec."Currency Dimension")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Dimension to be used for Currency.';
                }
                //END MP 25/09/2025
            }
        }
    }
}
