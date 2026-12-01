report 50008 "Export G/L Trades"
{
    UsageCategory = Administration;
    ApplicationArea = All;
    ProcessingOnly = true;
    dataset
    {

    }

    requestpage
    {
        layout
        {
            area(Content)
            {
                group(Filters)
                {
                    field(StartDate; StartDate)
                    {
                        ApplicationArea = All;
                        Caption = 'Start Date';
                    }
                    field(EndDate; EndDate)
                    {
                        ApplicationArea = All;
                        Caption = 'End Date';
                    }
                    field(AccountNo; AccountNo)
                    {
                        ApplicationArea = all;
                        Caption = 'Document No.';
                        // TableRelation = "G/L Account";
                    }
                }
            }
        }
    }

    trigger OnPostReport()
    begin
        Clear(UploadGLTrade);
        UploadGLTrade.SetFilter(StartDate, EndDate, AccountNo);
        UploadGLTrade.Run();
    end;



    var
        StartDate: Date;
        EndDate: Date;
        AccountNo: Code[20];
        UploadGLTrade: Codeunit "Upload GL Trade MIS";
}