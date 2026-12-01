page 50107 ProcessedAS400Payment
{
    Caption = 'Processed AS400 Payment';
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = AS400Payment;
    SourceTableView = where("Payment Created" = filter(true));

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
                field("Payment Amount"; Rec."Payment Amount")
                {
                    Caption = 'Payment Amount';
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
                field("Pay Created DateTime"; Rec."Payment Created DateTime")
                {
                    ToolTip = 'Specifies the value of the DateTime field.', Comment = '%';
                }
                field("Payment No."; Rec."Payment No.")
                {
                    ToolTip = 'Specifies the value of the File Name field.', Comment = '%';
                }
                field(PostDateYr; Rec.PostDateYr)
                { }
                field(PostDateMth; Rec.PostDateMth)
                { }
                field(PostDateDay; Rec.PostDateDay)
                { }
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
                field("Payment Created"; Rec."Payment Created")
                {
                    ToolTip = 'Specifies the value of the Payment Created field.', Comment = '%';
                }
                field("Payment Created DateTime"; Rec."Payment Created DateTime")
                {
                }
            }
        }
    }
}