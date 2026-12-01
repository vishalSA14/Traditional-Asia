page 50106 AS400Payment
{
    ApplicationArea = All;
    Caption = 'AS400 Payment';
    PageType = List;
    UsageCategory = Lists;
    SourceTable = AS400Payment;
    SourceTableView = where("Payment Created" = filter(false));

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("TRADEID"; Rec."TRADEID")
                {
                    ToolTip = 'Specifies the value of the TRADEID field.', Comment = '%';
                }
                field("TRADEID Year"; Rec."TRADEID Year")
                {
                    ToolTip = 'Specifies the value of the TRADEID Year field.', Comment = '%';
                }
                field(TRADE_SEQUENCE; Rec.TRADE_SEQUENCE)
                {
                    ToolTip = 'Specifies the value of the TRADE_SEQUENCE field.', Comment = '%';
                }
                field(SIDE; Rec.SIDE)
                {
                    ToolTip = 'Specifies the value of the SIDE field.', Comment = '%';
                }
                field(CUSTCODE; Rec.CUSTCODE)
                {
                    ToolTip = 'Specifies the value of the CUSTCODE field.', Comment = '%';
                }
                field(CUSTSITE; Rec.CUSTSITE)
                {
                    ToolTip = 'Specifies the value of the CUSTSITE field.', Comment = '%';
                }
                field(OUTSTANDING; Rec.OUTSTANDING)
                {
                    ToolTip = 'Specifies the value of the OUTSTANDING field.', Comment = '%';
                }
                field(APPLIED; Rec.APPLIED)
                {
                    ToolTip = 'Specifies the value of the APPLIED field.', Comment = '%';
                }
                field(EXCH_TO_USD; Rec.EXCH_TO_USD)
                {
                    ToolTip = 'Specifies the value of the EXCH_TO_USD field.', Comment = '%';
                }
                field(EXCH_TO_RPTCURR; Rec.EXCH_TO_RPTCURR)
                {
                    ToolTip = 'Specifies the value of the EXCH_TO_RPTCURR field.', Comment = '%';
                }
                field(CURRENCY; Rec.CURRENCY)
                {
                    ToolTip = 'Specifies the value of the CURRENCY field.', Comment = '%';
                }
                field(PAYMENTID_YEAR; Rec.PAYMENTID_YEAR)
                {
                    ToolTip = 'Specifies the value of the PAYMENTID_YEAR field.', Comment = '%';
                }
                field(PAYMENTID; Rec.PAYMENTID)
                {
                    ToolTip = 'Specifies the value of the PAYMENTID field.', Comment = '%';
                }
                field(PAYMENTID_SEQUENCY; Rec.PAYMENTID_SEQUENCY)
                {
                    ToolTip = 'Specifies the value of the PAYMENTID_SEQUENCY field.', Comment = '%';
                }
                field("BANK CODE"; Rec."BANK CODE")
                {
                    ToolTip = 'Specifies the value of the BANK CODE field.', Comment = '%';
                }
                field(PostDateYr; Rec.PostDateYr)
                { }
                field(PostDateMth; Rec.PostDateMth)
                { }
                field(PostDateDay; Rec.PostDateDay)
                { }
                field("Payment Amount"; Rec."Payment Amount")
                {
                    Caption = 'Payment Amount';
                }
                field(PaymentDateYr; Rec.PaymentDateYr)
                {
                    Caption = 'PaymentDateYr';
                }
                field(PaymentDateMth; Rec.PaymentDateMth)
                {
                    Caption = 'PaymentDateMth';
                }
                field(PaymentDateDay; Rec.PaymentDateDay)
                {
                    Caption = 'PaymentDateDay';
                }
                field("Payment ID"; Rec."Payment ID")
                {
                    Caption = 'Payment ID';
                }
                field("File Name"; Rec."File Name")
                { }
                //Start MP-10/12/2025
                field(UNIQUE_ID; Rec.UNIQUE_ID)
                {
                    ToolTip = 'Specifies the value of the UNIQUE_ID field.', Comment = '%';
                }
                //End
                field("Error description"; Rec."Error description")
                {
                    ToolTip = 'Specifies the value of the Error description field.', Comment = '%';
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action("&ImportData")
            {
                Caption = 'ImportData';
                ApplicationArea = all;
                Image = ImportExcel;
                trigger OnAction()
                var
                    ImportAS400File: Codeunit ImportAS400File;
                begin
                    ImportAS400File.ReadInsertExcelSheet();
                    ImportAS400File.ImportPayment();
                end;
            }
            action("&Process")
            {
                Caption = 'Process';
                ApplicationArea = all;
                Image = Process;
                trigger OnAction()
                var
                    AS400Payment: Record AS400Payment;
                    ProcessAS400Payment: Codeunit ProcessA400Payment;
                    paymentID: Code[20];
                    CustomerCode: Code[20];
                    CustomerSite: Code[20];
                begin
                    Clear(paymentID);
                    Clear(CustomerCode);
                    Clear(CustomerSite);
                    CurrPage.SetSelectionFilter(AS400Payment);
                    if AS400Payment.FindSet() then
                        repeat
                            if ((paymentID = '') or (CustomerCode = '') or (CustomerSite = '')) or
                                ((paymentID <> AS400Payment."Payment ID") or (CustomerCode <> AS400Payment.CustCode) or (CustomerSite <> AS400Payment.CustSite)) then
                                ProcessAS400Payment.ProcessPayment(AS400Payment."Payment ID", AS400Payment.CustCode, AS400Payment.CustSite);

                            paymentID := AS400Payment."Payment ID";
                            CustomerCode := AS400Payment.CustCode;
                            CustomerSite := AS400Payment.CustSite;
                        until AS400Payment.Next() = 0;
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("&ImportData_Promoted"; "&ImportData")
                {
                }
                actionref("&Process_Promoted"; "&Process")
                {
                }
            }
        }
    }
}
