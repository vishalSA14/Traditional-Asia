tableextension 50100 SalesLineExt extends "Sales Line"
{
    fields
    {
        // Add changes to table fields here
        field(50099; "Posting Description"; Text[150])
        {

        }
        field(50100; "TradeID"; Code[10])
        {
            Caption = 'Trade ID';
            DataClassification = ToBeClassified;
        }
        field(50101; "TradeVerison"; Code[10])
        {
            Caption = 'Trade Verison';
            DataClassification = ToBeClassified;
        }
        field(50102; "Side (A/V)"; Code[10])
        {
            Caption = 'Side (A/V)';
            DataClassification = ToBeClassified;
        }
        field(50110; "AS400 Invoice ID"; Code[20])
        {
            Caption = 'AS400 Invoice ID';
            DataClassification = ToBeClassified;
        }
        field(50111; "CntrCustCode"; Code[20])
        {
            Caption = 'Cntr Customer Code';
            DataClassification = ToBeClassified;
        }
        field(50112; "CntrCustSite"; Code[20])
        {
            Caption = 'Cntr Customer Site';
            DataClassification = ToBeClassified;
        }
        field(50113; "Amount Brokerage"; Decimal)
        {
            Caption = 'Amount Brokerage';
            DataClassification = ToBeClassified;
        }
        field(50114; "brokerageCurrency"; Code[20])
        {
            Caption = 'Brokerage Currency';
            DataClassification = ToBeClassified;
        }
        field(50115; "USDToInvoiceCurrency"; Decimal)
        {
            Caption = 'USD To Invoice Currency';
            DataClassification = ToBeClassified;
        }
        field(50116; "DealCurrency1"; Code[10])
        {
            Caption = 'DealCurrency1';
            DataClassification = ToBeClassified;
        }
        field(50117; "ToUSDExchange"; Decimal)
        {
            Caption = 'To USD Exchange';
            DataClassification = ToBeClassified;
        }
        field(50118; "DealAmount1"; Code[20])
        {
            Caption = 'DealAmount1';
            DataClassification = ToBeClassified;
        }
        field(50119; "DealAmountUnit1"; Code[20])
        {
            Caption = 'DealAmountUnit1';
            DataClassification = ToBeClassified;
        }

        field(50120; "DealCurrency2"; Code[10])
        {
            Caption = 'DealCurrency2';
            DataClassification = ToBeClassified;
        }
        field(50121; "DealAmount2"; Code[20])
        {
            Caption = 'DealAmount2';
            DataClassification = ToBeClassified;
        }
        field(50122; "DealAmountUnit2"; Code[20])
        {
            Caption = 'Deal Amount Unit2';
            DataClassification = ToBeClassified;
        }
        field(50123; "Days"; Integer)
        {
            Caption = 'Days';
            DataClassification = ToBeClassified;
        }
        field(50124; "TradeDateYr"; Integer)
        {
            Caption = 'TradeDateYr';
            DataClassification = ToBeClassified;
        }
        field(50125; "TradeDateMth"; Integer)
        {
            Caption = 'Trade Date Month';
            DataClassification = ToBeClassified;
        }
        field(50126; "TradeDateDay"; Integer)
        {
            Caption = 'Trade Date Day';
            DataClassification = ToBeClassified;
        }
        field(50127; "SpotDateYear"; Integer)
        {
            Caption = 'SpotDateYear';
            DataClassification = ToBeClassified;
        }
        field(50128; "SpotDateMth"; Integer)
        {
            Caption = 'SpotDateMth';
            DataClassification = ToBeClassified;
        }
        field(50129; "SpotDateDay"; Integer)
        {
            Caption = 'SpotDateDay';
            DataClassification = ToBeClassified;
        }
        field(50130; "MaturityDateYr"; Integer)
        {
            Caption = 'MaturityDateYr';
            DataClassification = ToBeClassified;
        }
        field(50131; "MaturityDateMth"; Integer)
        {
            Caption = 'MaturityDateMth';
            DataClassification = ToBeClassified;
        }
        field(50132; "MaturityDateDay"; Integer)
        {
            Caption = 'MaturityDateDay';
            DataClassification = ToBeClassified;
        }
        field(50133; "Rate"; Decimal)
        {
            Caption = 'Rate';
            DataClassification = ToBeClassified;
        }
    }
}