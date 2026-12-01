pageextension 50016 "Company Information Ext" extends "Company Information"
{
    layout
    {
        addafter(Picture)
        {
            field("Picture 2"; Rec."Picture 2")
            {
                ApplicationArea = all;
                trigger OnValidate()
                begin
                    CurrPage.SaveRecord();
                end;
            }

        }
        addafter(BankAccountPostingGroup)
        {
            field("Credit Terms"; Rec."Credit Terms")
            {
                ApplicationArea = All;
            }
        }

        addlast(content)
        {
            group("AS400")
            {
                field("Bus. Posting Group Site"; Rec."Bus. Posting Group Site")
                {
                    ApplicationArea = All;
                }
                field("FOREIGN Gen. Bus. Post. Group"; Rec."FOREIGN Gen. Bus. Post. Group")
                { ApplicationArea = All; }
                field("DOMESTIC Gen. Bus. Post. Group"; Rec."DOMESTIC Gen. Bus. Post. Group") { ApplicationArea = All; }
                field("FOREIGN VAT Bus. Post. Group"; Rec."FOREIGN VAT Bus. Post. Group") { ApplicationArea = All; }
                field("DOMESTIC VAT Bus. Post. Group"; Rec."DOMESTIC VAT Bus. Post. Group") { ApplicationArea = All; }
                field("Customer Posting Group"; Rec."Customer Posting Group") { ApplicationArea = All; }
            }
            group("BC To AS400")
            {
                field("Upload GL Trade User"; Rec."Upload GL Trade User")
                {
                    ApplicationArea = All;
                }
                field("Company Code"; Rec."Company Code")
                {
                    ApplicationArea = all;
                }
                field("Cost Center Dimension Code"; Rec."Cost Center Dimension Code")
                {
                    ApplicationArea = all;
                }
                field("AP Dimension Code"; Rec."AP Dimension Code")
                {
                    ApplicationArea = all;
                }
                field("AR Dimension Code"; Rec."AR Dimension Code")
                {
                    ApplicationArea = all;
                }
                field("IC Dimension Code"; Rec."IC Dimension Code")
                {
                    ApplicationArea = all;
                }
                field("AS400 Doc Length"; Rec."AS400 Doc Length")
                {
                    ApplicationArea = all;
                }
                field("EXCHRATADJ AS400 Doc Length"; Rec."EXCHRATADJ AS400 Doc Length")
                {
                    ApplicationArea = all;
                }
                field("EXCHRATADJ AS400 Doc Prefix"; Rec."EXCHRATADJ AS400 Doc Prefix")
                {
                    ApplicationArea = all;
                }
            }
        }
    }



    actions
    {
        // Add changes to page actions here
    }

    var
        myInt: Integer;
}