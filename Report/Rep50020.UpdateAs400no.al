report 50020 UpdateAs400no
{
    ApplicationArea = All;
    Caption = 'UpdateAs400no';
    UsageCategory = ReportsAndAnalysis;
    ProcessingOnly = true;
    Permissions = tabledata "G/L Entry" = RM;

    dataset
    {
        dataitem(GLEntry; "G/L Entry")
        {
            DataItemTableView = where("AS400 Reference No." = filter(<> ''));

            trigger OnAfterGetRecord()
            begin
                GLEntry."Old AS400 Reference No." := GLEntry."AS400 Reference No.";
                GLEntry."AS400 Reference No." := CustomCode.GetAs400RefNo(GLEntry);
                GLEntry.Modify();
            end;
        }
    }
    requestpage
    {
        layout
        {
            area(Content)
            {
                group(GroupName)
                {
                }
            }
        }
        actions
        {
            area(Processing)
            {
            }
        }
    }

    var
        CustomCode: Codeunit "Custom Code";
}
