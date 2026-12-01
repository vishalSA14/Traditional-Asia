tableextension 50008 "General Ledger Entry Ext" extends "G/L Entry"
{
    fields
    {
        field(50000; "Exported to AS400"; Boolean)
        {
            Caption = 'Exported to AS400 ';
            DataClassification = ToBeClassified;
        }
        field(50001; "Exported to AS400 By"; Code[50])
        {
            Caption = 'Exported to AS400 By';
            DataClassification = ToBeClassified;
        }
        field(50002; "Exported Date"; Date)
        {
            Caption = 'Exported Date';
            DataClassification = ToBeClassified;
        }
        field(50003; "AS400 Reference No."; Code[8])
        {
            Caption = 'AS400 Reference No.';
            DataClassification = ToBeClassified;
        }
        field(50004; "Realized Entry"; Boolean)
        {
            Caption = 'Realized Entry';
            DataClassification = ToBeClassified;
        }
        field(50005; "Posting Description"; Text[150]) { }
        field(50006; "AS400 Document"; Boolean)
        {
            Caption = 'AS400 Document';
            DataClassification = ToBeClassified;
        }
        field(50007; "Old AS400 Reference No."; Code[8])
        {
            Caption = 'OLD AS400 Reference No.';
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
        //Start MP-10/12/2025
        field(50114; UNIQUE_ID; Code[50])
        {
            Caption = 'UNIQUE_ID';
            DataClassification = ToBeClassified;
        }
        //End
    }
}
