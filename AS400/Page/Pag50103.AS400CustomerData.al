page 50103 AS400CustomerData
{
    ApplicationArea = All;
    Caption = 'AS400 Customer';
    PageType = List;
    SourceTable = AS400Customer;
    UsageCategory = Lists;
    SourceTableView = where(Processed = filter(false));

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
                field("Error Description"; Rec."Error Description")
                { }
            }

        }
    }
    actions
    {
        area(Processing)
        {
            action("&ImportData")
            {
                Caption = 'Import Data';
                ApplicationArea = all;
                Image = ImportExcel;
                trigger OnAction()
                var
                    Process: Codeunit AS400CustomerCodeUnit;
                begin
                    process.ReadExcelSheet();
                end;
            }
            action("&CreateCustomer")
            {
                Caption = 'Create Customer';
                ApplicationArea = all;
                Image = Customer;
                trigger OnAction()
                var
                    AS400Customer: Record AS400Customer;
                    AS400CustomerCu: Codeunit AS400CustomerCodeUnit;
                    TotalCust: Integer;
                    ProcessCust: Integer;
                begin
                    Clear(TotalCust);
                    Clear(ProcessCust);
                    CurrPage.SetSelectionFilter(AS400Customer);
                    if AS400Customer.FindSet() then begin
                        TotalCust := AS400Customer.Count;
                        repeat
                            AS400CustomerCu.ProcessEntry(AS400Customer);
                            if AS400Customer.Processed then
                                ProcessCust += 1;
                        until AS400Customer.Next() = 0;
                    end;
                    Message('Out of %1. %2 customer has been created successfully.', TotalCust, ProcessCust);
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {

                actionref("&ImportData_Promoted"; "&ImportData")
                {
                }
                actionref(CreateCustomer_Promoted; "&CreateCustomer")
                {
                }
            }
        }
    }

}
