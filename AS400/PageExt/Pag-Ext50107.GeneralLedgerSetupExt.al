pageextension 50107 "General Ledger Setup Ext" extends "General Ledger Setup"
{
    layout
    {
        addafter("Payroll Transaction Import")
        {
            group(AS400)
            {
                field("AS400 Payment Template"; Rec."AS400 Payment Template")
                {
                    ApplicationArea = all;
                }
                field("AS400 Payment Batch"; Rec."AS400 Payment Batch")
                {
                    ApplicationArea = all;
                }
                field("AS400 Payment Diff Adjust A/C"; Rec."AS400 Payment Diff Adjust A/C")
                {
                    ApplicationArea = all;
                }
                field("Use Diiference Adjustment"; Rec."Use Diiference Adjustment")
                {
                    ApplicationArea = all;
                }
                field("AS400 Cost Center Dimension"; Rec."AS400 Cost Center Dimension")
                {
                    ApplicationArea = all;
                }
                field("AS400 Cost Center Dim Value"; Rec."AS400 Cost Center Dim Value")
                {
                    ApplicationArea = all;
                }
            }
        }
    }
}
