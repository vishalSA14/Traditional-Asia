table 50103 AS400Payment
{
    Caption = 'AS400 Payment';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            AutoIncrement = true;
        }
        field(2; "TRADEID Year"; Integer)
        {
            Caption = 'TRADEID Year';
        }
        field(3; "TRADEID"; Code[10])
        {
            Caption = 'TRADEID';
        }
        field(4; TRADE_SEQUENCE; Integer)
        {
            Caption = 'TRADE_SEQUENCE';
        }
        field(5; SIDE; Text[20])
        {
            Caption = 'SIDE';
        }
        field(6; CUSTCODE; Code[20])
        {
            Caption = 'CUSTCODE';
        }
        field(7; CUSTSITE; Code[20])
        {
            Caption = 'CUSTSITE';
        }
        field(8; OUTSTANDING; Decimal)
        {
            Caption = 'OUTSTANDING';
        }
        field(9; APPLIED; Decimal)
        {
            Caption = 'APPLIED';
        }
        field(10; EXCH_TO_USD; Decimal)
        {
            Caption = 'EXCH_TO_USD';
        }
        field(11; EXCH_TO_RPTCURR; Decimal)
        {
            Caption = 'EXCH_TO_RPTCURR';
        }
        field(12; CURRENCY; Code[20])
        {
            Caption = 'CURRENCY';
        }
        field(13; PAYMENTID_YEAR; Integer)
        {
            Caption = 'PAYMENTID_YEAR';
        }
        field(14; "PAYMENTID"; Code[20])
        {
            Caption = 'PAYMENTID';
        }
        field(15; PAYMENTID_SEQUENCY; Integer)
        {
            Caption = 'PAYMENTID_SEQUENCY';
        }
        field(16; "BANK CODE"; Code[20])
        {
            Caption = 'BANK CODE';
        }
        field(17; "Payment No."; Text[100])
        {
            Caption = 'Payment No.';
        }
        field(18; "Payment Created DateTime"; DateTime)
        {
            Caption = 'Payment Created DateTime';
            Editable = false;
        }
        field(19; "Payment Created"; Boolean)
        {
            Caption = 'Payment Created';
            Editable = false;
        }
        field(20; "Error description"; Text[100])
        {
            Caption = 'Error description';
        }
        field(21; "File Name"; Text[100])
        {
            //Editable = false;
        }
        field(22; "Import DateTime"; DateTime)
        {
            Editable = false;
        }
        field(23; "Payment ID"; Code[20])
        { }
        field(24; "Payment Amount"; Decimal)
        { }
        field(26; PostDateYr; Integer)
        {
            Caption = 'PostDateYr';
        }
        field(27; PostDateMth; Integer)
        {
            Caption = 'PostDateMth';
        }
        field(28; PostDateDay; Integer)
        {
            Caption = 'PostDateDay';
        }
        field(30; "Posted Payment No."; Text[100])
        {
            Caption = 'Posted Payment No.';
        }
        field(31; PaymentDateYr; Integer)
        {
            Caption = 'PaymentDateYr';
        }
        field(32; PaymentDateMth; Integer)
        {
            Caption = 'PaymentDateMth';
        }
        field(33; PaymentDateDay; Integer)
        {
            Caption = 'PaymentDateDay';
        }
        field(34; TradeVerison; Code[10])
        {
            Caption = 'Link Verison';
            ObsoleteState = Removed;
        }
        field(35; UNIQUE_ID; Code[50])
        {
            Caption = 'UNIQUE_ID';
        }
        field(36; "Import Date"; Date)
        {
            // Editable = false;
        }
    }
    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(key2; "Payment ID", CUSTCODE, CUSTSITE, PostDateDay, PostDateMth, PostDateYr)
        { }
    }
    trigger OnInsert()
    var
        AS400Payment: Record AS400Payment;
    begin
        "Import DateTime" := CurrentDateTime;
        "Import Date" := WorkDate();
        AS400Payment.Reset();
        AS400Payment.SetRange("File Name", Rec."File Name");
        AS400Payment.SetFilter("Import Date", '<>%1', "Import Date");
        if AS400Payment.FindFirst() then
            Error('Duplicate file');
    end;
}
