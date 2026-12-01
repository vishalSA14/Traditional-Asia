report 50013 "Send Inv Email Notification"
{
    Caption = 'Send Invoice Email Notification';
    ProcessingOnly = true;
    UseRequestPage = false;
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;

    dataset
    {
        dataitem(Integer; "Integer")
        {
            DataItemTableView = where(Number = const(1));

            trigger OnAfterGetRecord()
            var
                FileName: Text;
                FirstDayOfMonth: Integer;
                CurrentDay: Integer;
            begin
                SalesSetup.Get();
                SalesSetup.TestField("Reconciliation Email To");
                SalesSetup.TestField("Reconciliation Email CC");

                // ToList.Add( SalesSetup."Reconciliation Email To");
                // CCList.Add(SalesSetup."Reconciliation Email CC");

                ValidateEmail(SalesSetup."Reconciliation Email To", ToList);
                ValidateEmail(SalesSetup."Reconciliation Email CC", CCList);
                //Send Invoice Reconcilation Email
                Clear(EmailbodyLayout);

                TempBlob.CreateOutStream(OutStreamValue, TextEncoding::UTF8);
                EmailbodyLayout.SetLayout('Invoice');
                EmailbodyLayout.SaveAs('', ReportFormat::Html, OutStreamValue, RecRef);
                //Report.SaveAs(Report::SaleInvoiceEmailbody, '', ReportFormat::Html, OutStreamValue, RecRef);
                TempBlob.CreateInStream(InStreamValue);
                InStreamValue.ReadText(BodyTxt);
                pSubject := 'Invoice Reconciliation ' + Format(WorkDate(), 0, '<Month Text>') + ' ' + Format(WorkDate(), 0, '<Year>') + ' - ' + CompanyName;

                FirstDayOfMonth := Date2DMY(CalcDate('<-CM>', WorkDate()), 1);

                CurrentDay := Date2DMY(WorkDate(), 1);
                AS400DataImport.Reset();
                AS400DataImport.SetRange(PostDayTrade, FirstDayOfMonth, CurrentDay);
                AS400DataImport.SetRange(PostMthTrade, Date2DMY(WorkDate(), 2));
                AS400DataImport.SetRange(PostYrTrade, Date2DMY(WorkDate(), 3));
                if AS400DataImport.FindSet() then;
                RecRef.GetTable(AS400DataImport);
                Clear(AS400InvoiceTempblob);
                Clear(AS400InvoiceInStream);
                Clear(AS400InvoiceInStream);

                AS400InvoiceTempblob.CreateOutStream(AS400InvoiceOutStream, TextEncoding::UTF8);
                Report.SaveAs(Report::"AS400 Invoice Reconcilation", '', ReportFormat::Excel, AS400InvoiceOutStream, RecRef);

                FileName := 'Invoice Reconciliation ' + Format(WorkDate(), 0, '<Month Text>') + Format(WorkDate(), 0, '<Year>') + '.xlsx';
                AS400InvoiceTempblob.CreateInStream(AS400InvoiceInStream);

                EmailMessage.Create(ToList, pSubject, BodyTxt, true, CCList, BccList);

                if AS400InvoiceTempblob.HasValue() then
                    EmailMessage.AddAttachment(FileName, '.xlsx', AS400InvoiceInStream);
                //Email.OpenInEditor(EmailMessage);
                Email.Send(EmailMessage);
            end;
        }
    }

    var
        SalesSetup: Record "Sales & Receivables Setup";
        AS400DataImport: Record AS400DataImport;
        Tempblob: Codeunit "Temp Blob";
        AS400InvoiceTempblob: Codeunit "Temp Blob";
        Email: Codeunit Email;
        EmailMessage: Codeunit "Email Message";
        EmailbodyLayout: Report "EmailBody Layout";
        OutStreamValue: OutStream;
        InStreamValue: InStream;
        AS400InvoiceOutStream: OutStream;
        AS400InvoiceInStream: InStream;
        RecRef: RecordRef;
        ToList, BccList, CCList : List of [Text];
        BodyTxt: Text;
        pSubject: Text;

    procedure ValidateEmail(EmailText: Text; var pEmailID: List of [text])
    var
        I: Integer;
        Pos: Integer;
        SubStr: Text;
        StringLen: Integer;
        ValidatedText: Text;
    begin
        i := 1;
        SubStr := '';
        SubStr := CopyStr(EmailText, i, StrLen(EmailText));
        repeat
            Pos := 0;
            Pos := StrPos(SubStr, ';');
            if Pos <> 0 then begin
                ValidatedText := '';
                //if ValidatedText = '' then
                ValidatedText := CopyStr(SubStr, 1, Pos - 1);
                // else
                //     ValidatedText += '; ' + CopyStr(SubStr, 1, EndPos - 1);
                if ValidatedText <> '' then
                    pEmailID.Add(ValidatedText);
            end else begin
                pEmailID.Add(SubStr);
            end;
            substr := CopyStr(SubStr, Pos + 1, StrLen(SubStr))
        until (Pos = 0);
        // exit(ValidatedText);
    end;

}
