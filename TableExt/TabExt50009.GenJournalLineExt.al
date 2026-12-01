tableextension 50009 "Gen. Journal Line Ext" extends "Gen. Journal Line"
{
    fields
    {
        field(50000; "Realized Entry"; Boolean)
        {
            Caption = 'Realized Entry';
            DataClassification = ToBeClassified;
        }
        field(50099; "Posting Description"; Text[150])
        {

        }
        field(50101; "AS400 Invoice"; Boolean)
        {
            Caption = 'AS400 Invoice';
            DataClassification = ToBeClassified;
        }
        field(50100; "TradeID"; Code[10])
        {
            Caption = 'Trade ID';
            DataClassification = ToBeClassified;
        }
        field(50102; "Side (A/V)"; Code[10])
        {
            Caption = 'Side (A/V)';
            DataClassification = ToBeClassified;
        }
        field(50103; "TradeVerison"; Code[10])
        {
            Caption = 'Trade Verison';
            DataClassification = ToBeClassified;
        }
        field(50109; TradeIDYr; Integer)
        {
            Caption = 'Trade ID Year';
        }
        field(50111; CustCode; Code[20])
        {
            Caption = 'Customer Code';
        }
        field(50112; CustSite; Code[20])
        {
            Caption = 'Customer Site';
        }
        field(50113; "TRADE_SEQUENCE"; Integer)
        {
            Caption = 'TRADE_SEQUENCE';
            DataClassification = ToBeClassified;
        }
        //Start MP
        field(50114; UNIQUE_ID; Code[50])
        {
            Caption = 'UNIQUE_ID';
        }
        //End
    }
}
