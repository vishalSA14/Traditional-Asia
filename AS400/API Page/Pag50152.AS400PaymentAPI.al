page 50152 "AS400 Payment"
{
    Caption = 'AS400Payment';
    APIGroup = 'as400';
    APIPublisher = 'traditionalasia';
    APIVersion = 'v1.0';
    ApplicationArea = All;
    DelayedInsert = true;
    EntityName = 'as400PaymentList';
    EntitySetName = 'as400PaymentLists';
    PageType = API;
    SourceTable = AS400Payment;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(P7ANN2; Rec."TRADEID Year")
                {
                    Caption = 'TRADEID Year';
                }
                field(P7NOP2; Rec.TRADEID)
                {
                    Caption = 'TRADEID';
                }
                field(P7NS02; Rec.TRADE_SEQUENCE)
                {
                    Caption = 'TRADE_SEQUENCE';
                }
                field(P7TYM2; Rec.SIDE)
                {
                    Caption = 'SIDE';
                }
                field(P5CENT; Rec.CUSTCODE)
                {
                    Caption = 'CUSTCODE';
                }
                field(P5CVIL; Rec.CUSTSITE)
                {
                    Caption = 'CUSTSITE';
                }
                field(P7MNT1; Rec.OUTSTANDING)
                {
                    Caption = 'OUTSTANDING';
                }
                field(P7MNT2; Rec.APPLIED)
                {
                    Caption = 'APPLIED';
                }

                field(P5CRS2; Rec.EXCH_TO_USD)
                {
                    Caption = 'EXCH_TO_USD';
                }
                field(P5CRS3; Rec.EXCH_TO_RPTCURR)
                {
                    Caption = 'EXCH_TO_RPTCURR';
                }
                field(P7CDEV; Rec.CURRENCY)
                {
                    Caption = 'CURRENCY';
                }
                field(P7ANN1; Rec.PAYMENTID_YEAR)
                {
                    Caption = 'PAYMENTID_YEAR';
                }
                field(P7NOP1; Rec.PAYMENTID)
                {
                    Caption = 'PAYMENTID';
                }
                field(P7NSQ1; Rec.PAYMENTID_SEQUENCY)
                {
                    Caption = 'PAYMENTID_SEQUENCY';
                }
                field(P1COD4; Rec."BANK CODE")
                {
                    Caption = 'BANK CODE';
                }
                field(P5ANN1; Rec.PostDateYr)
                {
                    Caption = 'PostDateYr';
                }
                field(P5MOI1; Rec.PostDateMth)
                {
                    Caption = 'PostDateMth';
                }
                field(P5JOU1; Rec.PostDateDay)
                {
                    Caption = 'PostDateDay';
                }
                field(P5MNT2; Rec."Payment Amount")
                {
                    Caption = 'Payment Amount';
                }
                field(P1ANN1; Rec.PaymentDateYr)
                {
                    Caption = 'PaymentDateYr';
                }
                field(P1MOI1; Rec.PaymentDateMth)
                {
                    Caption = 'PaymentDateMth';
                }
                field(P1JOU1; Rec.PaymentDateDay)
                {
                    Caption = 'PaymentDateDay';
                }
                field(P5NOPR; Rec."Payment ID")
                {
                    Caption = 'Payment ID';
                }
                field(fileName; Rec."File Name")
                { }
                field(UNIQUE_ID; Rec.UNIQUE_ID)
                { }
            }
        }
    }
}
