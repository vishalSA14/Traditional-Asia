report 50012 "EmailBody Layout"
{
    Caption = 'EmailBody Layout';
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = Word;
    UseRequestPage = false;
    WordLayout = './Report/Layout/EmailbodyLayout.docx';

    dataset
    {
        dataitem(Integer; "Integer")
        {
            DataItemTableView = where(Number = const(1));
            column(Dearlbl; Dearlbl) { }
            column(Bodytextlbl; bodytext) { }
            column(RegardsLbl; RegardsLbl) { }
            column(BCAdminLbl; BCAdminLbl) { }

            trigger OnAfterGetRecord()
            var
                Month: Text[20];
            begin
                Month := Format(WorkDate(), 0, '<Month Text>');
                // Message(Month);
                bodytext := StrSubstNo(bodytextlbl, Reportlayouttext, Month, Format(Date2DMY(WorkDate(), 3)));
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
        Reportlayouttext: Text[250];
        bodytext: Text;
        Dearlbl: Label 'Dear Sir,';
        bodytextlbl: Label 'Please find attached the Reconciliation %1 report for %2 %3.';
        RegardsLbl: Label 'Regards,';
        BCAdminLbl: Label 'BC Admin';


    procedure SetLayout(pReportlayouttext: Text[250])
    begin
        Reportlayouttext := pReportlayouttext;
    end;
}
