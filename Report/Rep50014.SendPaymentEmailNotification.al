report 50014 "Send Payment Notification"
{
    Caption = 'Send Payment Email Notification';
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

                // ToList.Add(SalesSetup."Reconciliation Email To");
                // CCList.Add(SalesSetup."Reconciliation Email CC");

                SendInvEmailNotification.ValidateEmail(SalesSetup."Reconciliation Email To", ToList);
                SendInvEmailNotification.ValidateEmail(SalesSetup."Reconciliation Email CC", CCList);

                //Send Invoice Reconcilation Email
                Clear(EmailbodyLayout);

                TempBlob.CreateOutStream(OutStreamValue, TextEncoding::UTF8);
                EmailbodyLayout.SetLayout('payment');
                EmailbodyLayout.SaveAs('', ReportFormat::Html, OutStreamValue, RecRef);
                //Report.SaveAs(Report::SaleInvoiceEmailbody, '', ReportFormat::Html, OutStreamValue, RecRef);
                TempBlob.CreateInStream(InStreamValue);
                InStreamValue.ReadText(BodyTxt);
                pSubject := 'Payment Reconciliation ' + Format(WorkDate(), 0, '<Month Text>') + ' ' + Format(WorkDate(), 0, '<Year>') + ' - ' + CompanyName;

                FirstDayOfMonth := Date2DMY(CalcDate('<-CM>', WorkDate()), 1);

                CurrentDay := Date2DMY(WorkDate(), 1);
                As400Payment.Reset();
                As400Payment.SetRange(PostDateDay, FirstDayOfMonth, CurrentDay);
                As400Payment.SetRange(PostDateMth, Date2DMY(WorkDate(), 2));
                As400Payment.SetRange(PostDateYr, Date2DMY(WorkDate(), 3));
                if As400Payment.FindSet() then;

                RecRef.GetTable(As400Payment);
                Clear(AS400InvoiceTempblob);
                Clear(AS400InvoiceInStream);
                Clear(AS400InvoiceInStream);

                AS400InvoiceTempblob.CreateOutStream(AS400InvoiceOutStream, TextEncoding::UTF8);
                Report.SaveAs(Report::"AS400 Payment Reconcilation", '', ReportFormat::Excel, AS400InvoiceOutStream, RecRef);

                FileName := 'Payment Reconciliation ' + Format(WorkDate(), 0, '<Month Text>') + Format(WorkDate(), 0, '<Year>') + '.xlsx';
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
        As400Payment: Record AS400Payment;
        Tempblob: Codeunit "Temp Blob";
        AS400InvoiceTempblob: Codeunit "Temp Blob";
        Email: Codeunit Email;
        EmailMessage: Codeunit "Email Message";
        EmailbodyLayout: Report "EmailBody Layout";
        SendInvEmailNotification: Report "Send Inv Email Notification";
        OutStreamValue: OutStream;
        InStreamValue: InStream;
        AS400InvoiceOutStream: OutStream;
        AS400InvoiceInStream: InStream;
        RecRef: RecordRef;
        ToList, BccList, CCList : List of [Text];
        BodyTxt: Text;
        pSubject: Text;
}
