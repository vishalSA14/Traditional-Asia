table 50100 AS400DataImport
{
    Caption = 'AS400DataImport';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; VoucherID; Code[35])
        {
            Caption = 'Voucher ID';
        }
        field(2; ProductCode; Code[20])
        {
            Caption = 'Product Code';
        }
        field(3; TradeIDYr; Integer)
        {
            Caption = 'Trade ID Year';
        }
        field(4; TradeID; Code[10])
        {
            Caption = 'Trade ID';
        }
        field(5; TradeVerison; Code[10])
        {
            Caption = 'Trade Verison';
        }
        field(6; "Side (A/V)"; Text[10])
        {
            Caption = 'Side (A/V)';
        }
        field(7; CustCode; Code[20])
        {
            Caption = 'Customer Code';
        }
        field(8; CustSite; Code[20])
        {
            Caption = 'Customer Site';
        }
        field(9; CustName; Text[100])
        {
            Caption = 'Customer Name';
        }
        field(10; InvoiceID; Code[20])
        {
            Caption = 'Invoice ID';
        }
        field(11; CntrCustCode; Code[20])
        {
            Caption = 'CntrCustomer Code';
        }
        field(12; CntrCustSite; Code[20])
        {
            Caption = 'CntrCustomer Site';
        }
        field(13; brokerage; Decimal)
        {
            Caption = 'brokerage';

        }
        field(14; brokerageCurrency; Code[20])
        {
            Caption = 'brokerageCurrency';
        }
        field(15; ToUSDExchange; Decimal)
        {
            Caption = 'ToUSDExchange';
            DecimalPlaces = 0 : 15;
            MinValue = 0;
        }
        field(16; invoiceBrokerage; Decimal)
        {
            Caption = 'invoiceBrokerage';
        }
        field(17; invoiceCurrency; Code[20])
        {
            Caption = 'invoiceCurrency';
        }
        field(18; USDToInvoiceCurrency; Decimal)
        {
            Caption = 'Invoice Exchange Rate to USD';
            DecimalPlaces = 0 : 15;
            MinValue = 0;
        }
        field(19; DealCurrency1; Code[10])
        {
            Caption = 'DealCurrency1';
        }
        field(20; DealAmount1; Code[20])
        {
            Caption = 'DealAmount1';
        }
        field(21; DealAmountUnit1; Code[20])
        {
            Caption = 'DealAmountUnit1';
        }
        field(22; DealCurrency2; Code[20])
        {
            Caption = 'DealCurrency2';
        }
        field(23; DealAmount2; Code[20])
        {
            Caption = 'DealAmount2';
        }
        field(24; DealAmountUnit2; Code[20])
        {
            Caption = 'DealAmountUnit2';
        }
        field(25; Days; Integer)
        {
            Caption = 'Days';
        }
        field(26; TradeDateYr; Integer)
        {
            Caption = 'TradeDateYr';
        }
        field(27; TradeDateMth; Integer)
        {
            Caption = 'TradeDateMth';
        }
        field(28; TradeDateDay; Integer)
        {
            Caption = 'TradeDateDay';
        }
        field(29; SpotDateYear; Integer)
        {
            Caption = 'SpotDateYear';
        }
        field(30; SpotDateMth; Integer)
        {
            Caption = 'SpotDateMth';
        }
        field(31; SpotDateDay; Integer)
        {
            Caption = 'SpotDateDay';
        }
        field(32; MaturityDateYr; Integer)
        {
            Caption = 'MaturityDateYr';
        }
        field(33; MaturityDateMth; Integer)
        {
            Caption = 'MaturityDateMth';
        }
        field(34; MaturityDateDay; Integer)
        {
            Caption = 'MaturityDateDay';
        }
        field(35; Rate; Decimal)
        {
            Caption = 'Rate';
        }
        field(36; Desk; Code[20])
        {
            Caption = 'Desk';
        }
        field(37; Broker; Code[20])
        {
            Caption = 'Broker';
        }
        field(38; "Split Desk1"; Code[20])
        {
            Caption = 'Split Desk1';
        }
        field(39; "Split Broker1"; Code[20])
        {
            Caption = 'Split Broker1';
        }
        field(40; "Split Percentage1"; Decimal)
        {
            Caption = 'Split Percentage1';
        }
        field(41; "Split Desk2"; Code[20])
        {
            Caption = 'Split Desk2';
        }
        field(42; "Split Broker2"; Code[20])
        {
            Caption = 'Split Broker2';
        }
        field(43; "Split Percentage2"; Decimal)
        {
            Caption = 'Split Percentage2';
        }
        field(44; "Split Desk3"; Code[20])
        {
            Caption = 'Split Desk3';
        }
        field(45; "Split Broker3"; Code[20])
        {
            Caption = 'Split Broker3';
        }
        field(46; "Split Percentage3"; Decimal)
        {
            Caption = 'Split Percentage3';
        }
        field(47; "Split Desk4"; Code[20])
        {
            Caption = 'Split Desk4';
        }
        field(48; "Split Broker4"; Code[20])
        {
            Caption = 'Split Broker4';
        }
        field(49; "Split Percentage4"; Decimal)
        {
            Caption = 'Split Percentage4';
        }
        field(50; "Split Desk5"; Code[20])
        {
            Caption = 'Split Desk5';
        }
        field(51; "Split Broker5"; Code[20])
        {
            Caption = 'Split Broker5';
        }
        field(52; "Split Percentage5"; Decimal)
        {
            Caption = 'Split Percentage5';
        }
        field(53; PostYrTrade; Integer)
        {
            Caption = 'PostYrTrade';
        }
        field(54; PostMthTrade; Integer)
        {
            Caption = 'PostMthTrade';
        }
        field(55; PostDayTrade; Integer)
        {
            Caption = 'PostDayTrade';
        }
        field(56; "Discount (9)"; Code[1])
        {
            Caption = 'Discount (9)';
        }
        field(57; "Invoice Created"; Boolean)
        {
            Caption = 'Invoice Created';
            Editable = false;
        }
        field(58; "Sales Document No."; Code[20])
        {
            Caption = 'Sales Document No.';
            Editable = false;
        }
        field(59; "Invoice Created DateTime"; DateTime)
        {
            Caption = 'Invoice Created Date';
            Editable = false;
        }
        // field(60; "Invoice Creation Time"; Time)
        // {
        //     Caption = 'Invoice Creation Time';
        // }
        field(61; "Error Description"; Code[100])
        {
            Caption = 'Error Description';
        }
        field(62; "VAT"; Code[10]) { }
        field(63; "VAT Amount"; Decimal) { }
        field(64; "ActualCust"; Code[20]) { }
        field(65; "ActualCustsite"; Code[20]) { }
        field(66; Trader; Text[100]) { }
        field(67; broCurrToUSD; Decimal)
        {
            DecimalPlaces = 0 : 15;
            MinValue = 0;
        }
        field(68; USDToCenterCurrency; Decimal)
        {
            DecimalPlaces = 0 : 15;
            MinValue = 0;
        }
        field(69; "File Name"; Text[100])
        { //Editable = false; 
        }
        field(70; "Import DateTime"; DateTime) { Editable = false; }
        field(71; LinkVerison; Code[10])
        {
            Caption = 'Link Verison';
        }
        field(100; "Entry No."; Integer)
        {
            AutoIncrement = true;
        }
        field(101; "Posted Sales Invoice No."; Code[20])
        { Editable = false; }
        field(102; "Posted Sales Cr Memo No."; Code[20])
        { Editable = false; }
        field(103; UNIQUE_ID; Code[50])
        {
            Caption = 'UNIQUE_ID';
        }

    }
    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(key1; TradeIDYr, TradeID, TradeVerison, "Side (A/V)", CustCode, CustSite, UNIQUE_ID)
        {
            SumIndexFields = brokerage;
        }
        key(key2; PostDayTrade, PostMthTrade, PostYrTrade)
        { }
    }

    trigger OnInsert()
    begin
        "Import DateTime" := CurrentDateTime;
    end;
}
