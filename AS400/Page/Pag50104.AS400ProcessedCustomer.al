page 50104 AS400ProcessedCustomer
{
    PageType = List;
    Caption = 'Processed AS400 Customer';
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = AS400Customer;
    // Editable = false;
    SourceTableView = where(Processed = filter(true));

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Customer Code"; Rec."Customer Code")
                {
                    ToolTip = 'Specifies the value of the Customer Code field.', Comment = '%';
                }
                field("Customer Code City"; Rec."Customer Code City")
                {
                    ToolTip = 'Specifies the value of the Customer Code City field.', Comment = '%';
                }
                field("Customer Name"; Rec."Customer Name")
                {
                    ToolTip = 'Specifies the value of the Customer Name field.', Comment = '%';
                }
                field("Customer Name 2"; Rec."Customer Name 2")
                {
                    ToolTip = 'Specifies the value of the Customer Name 2 field.', Comment = '%';
                }
                field(Address; Rec.Address)
                {
                    ToolTip = 'Specifies the value of the Address field.', Comment = '%';
                }
                field("Address 2"; Rec."Address 2")
                {
                    ToolTip = 'Specifies the value of the Address 2 field.', Comment = '%';
                }
                field("Address 3"; Rec."Address 3")
                {
                    ToolTip = 'Specifies the value of the Address 3 field.', Comment = '%';
                }
                field("Address 4"; Rec."Address 4")
                {
                    ToolTip = 'Specifies the value of the Address 4 field.', Comment = '%';
                }
                field(PostCode; Rec.PostCode)
                {
                    ToolTip = 'Specifies the value of the PostCode field.', Comment = '%';
                }
                field(City; Rec.City)
                {
                    ToolTip = 'Specifies the value of the City field.', Comment = '%';
                }
                field(Country; Rec.Country)
                {
                    ToolTip = 'Specifies the value of the Country field.', Comment = '%';
                }
                field(LEI; Rec.LEI)
                {
                    ToolTip = 'Specifies the value of the LEI field.', Comment = '%';
                }
                field(RegistrationID; Rec.RegistrationID)
                {
                    ToolTip = 'Specifies the value of the RegistrationID field.', Comment = '%';
                }
                field(SwiftCode; Rec.SwiftCode)
                {
                    ToolTip = 'Specifies the value of the SwiftCode field.', Comment = '%';
                }
                field("GUC Code"; Rec."GUC Code")
                {
                    ToolTip = 'Specifies the value of the AR Dimension field.', Comment = '%';
                }
                field(ChangeDate; Rec.ChangeDate)
                {
                    ToolTip = 'Specifies the value of the ChangeDate field.', Comment = '%';
                }
                field(ChangeTime; Rec.ChangeTime)
                {
                    ToolTip = 'Specifies the value of the ChangeTime field.', Comment = '%';
                }
                field("File Name"; Rec."File Name")
                { }
                field("Import DateTime"; Rec."Import DateTime")
                { }
                field("Customer No."; Rec."BC Customer No.")
                { }
                field(Processed; Rec.Processed)
                { }
                field("Processed DateTime"; Rec."Processed DateTime")
                { }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action("Customer Card")
            {
                ApplicationArea = all;
                Image = PostedTaxInvoice;
                RunObject = page "Customer Card";
                RunPageLink = "No." = field("BC Customer No.");
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                actionref("Customer Card_promoted"; "Customer Card") { }
            }
        }
    }
}