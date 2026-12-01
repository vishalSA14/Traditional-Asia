tableextension 50010 "Sales Header Ext" extends "Sales Header"
{
    fields
    {
        field(50000; "Po No."; Code[30])
        {
            Caption = 'PO No.';
            DataClassification = ToBeClassified;
        }
        field(50100; "TradeID"; Code[10])
        {
            Caption = 'Trade ID';
            DataClassification = ToBeClassified;
        }
        field(50101; "AS400 Invoice"; Boolean)
        {
            Caption = 'AS400 Invoice';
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
        // field(50110; "AS400 Invoice ID"; Code[20])
        // {
        //     Caption = 'AS400 Invoice ID';
        //     DataClassification = ToBeClassified;
        // }
        field(50111; CustCode; Code[20])
        {
            Caption = 'Customer Code';
        }
        field(50112; CustSite; Code[20])
        {
            Caption = 'Customer Site';
        }
        //Start MP-10/12/2025
        field(50113; UNIQUE_ID; Code[50])
        {
            Caption = 'UNIQUE_ID';
            DataClassification = ToBeClassified;
        }
        //End
    }
}
