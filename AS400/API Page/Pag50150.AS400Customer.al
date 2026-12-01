page 50150 AS400Customer
{
    APIGroup = 'as400';
    APIPublisher = 'traditionalasia';
    APIVersion = 'v1.0';
    ApplicationArea = All;
    Caption = 'as400Customer';
    DelayedInsert = true;
    EntityName = 'as400customer';
    EntitySetName = 'as400customers';
    PageType = API;
    SourceTable = AS400Customer;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(customerCode; Rec."Customer Code")
                {
                    Caption = 'Customer Code';
                }
                field(customerCodeCity; Rec."Customer Code City")
                {
                    Caption = 'Customer Code City';
                }
                field(customerName; Rec."Customer Name")
                {
                    Caption = 'Customer Name';
                }
                field(customerName2; Rec."Customer Name 2")
                {
                    Caption = 'Customer Name 2';
                }
                field(address; Rec.Address)
                {
                    Caption = 'Address';
                }
                field(address2; Rec."Address 2")
                {
                    Caption = 'Address 2';
                }
                field(address3; Rec."Address 3")
                {
                    Caption = 'Address 3';
                }
                field(address4; Rec."Address 4")
                {
                    Caption = 'Address 4';
                }
                field(postCode; Rec.PostCode)
                {
                    Caption = 'PostCode';
                }
                field(city; Rec.City)
                {
                    Caption = 'City';
                }
                field(country; Rec.Country)
                {
                    Caption = 'Country';
                }
                field(lei; Rec.LEI)
                {
                    Caption = 'LEI';
                }
                field(registrationID; Rec.RegistrationID)
                {
                    Caption = 'RegistrationID';
                }
                field(swiftCode; Rec.SwiftCode)
                {
                    Caption = 'SwiftCode';
                }
                field(gucCode; Rec."GUC Code")
                {
                    Caption = 'GUC Code';
                }
                field(changeDate; Rec.ChangeDate)
                {
                    Caption = 'Change Date';
                }
                field(changeTime; Rec.ChangeTime)
                {
                    Caption = 'Change Time';
                }
                field(fileName; Rec."File Name")
                {
                    Caption = 'File Name';
                }
            }
        }
    }
}
