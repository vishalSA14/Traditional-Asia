pageextension 50102 "Posted Sales Invoice Sub Ext" extends "Posted Sales Invoice Subform"
{
    layout
    {
        addlast(Control1)
        {
            field("Transaction Type"; Rec."Transaction Type")
            {
                ApplicationArea = all;
            }
            field(TradeID; Rec.TradeID)
            { ApplicationArea = all; }
            field(TradeVerison; Rec.TradeVerison)
            { ApplicationArea = all; }

            field("Side (A/V)"; Rec."Side (A/V)")
            {
                ApplicationArea = all;
            }
            field("AS400 Invoice ID"; Rec."AS400 Invoice ID")
            {
                ApplicationArea = all;
            }
            field("CntrCustCode"; Rec.CntrCustCode)
            {
                ApplicationArea = all;
            }
            field("CntrCustSite"; Rec.CntrCustSite)
            {
                ApplicationArea = all;
            }
            field("Amount Brokerage"; Rec."Amount Brokerage")
            {
                ApplicationArea = all;
            }
            field("brokerageCurrency"; Rec.brokerageCurrency)
            {
                ApplicationArea = all;
            }
            field("USDToInvoiceCurrency"; Rec.USDToInvoiceCurrency)
            {
                ApplicationArea = all;
            }
            field("DealCurrency1"; Rec.DealCurrency1)
            {
                ApplicationArea = all;
            }
            field("ToUSDExchange"; Rec.ToUSDExchange)
            {
                ApplicationArea = all;
            }
            field("DealAmount1"; Rec.DealAmount1)
            {
                ApplicationArea = all;
            }
            field("DealAmountUnit1"; Rec.DealAmountUnit1)
            {
                ApplicationArea = all;
            }

            field("DealCurrency2"; Rec.DealCurrency2)
            {
                ApplicationArea = all;
            }
            field("DealAmount2"; Rec.DealAmount2)
            {
                ApplicationArea = all;
            }
            field("DealAmountUnit2"; Rec.DealAmountUnit2)
            {
                ApplicationArea = all;
            }
            field("Days"; Rec.Days)
            {
                ApplicationArea = all;
            }
            field("TradeDateYr"; Rec.TradeDateYr)
            {
                ApplicationArea = all;
            }
            field("TradeDateMth"; Rec.TradeDateMth)
            {
                ApplicationArea = all;
            }
            field("TradeDateDay"; Rec.TradeDateDay)
            {
                ApplicationArea = all;
            }
            field("SpotDateYear"; Rec.SpotDateYear)
            {
                ApplicationArea = all;
            }
            field("SpotDateMth"; Rec.SpotDateMth)
            {
                ApplicationArea = all;
            }
            field("SpotDateDay"; Rec.SpotDateDay)
            {
                ApplicationArea = all;
            }
            field("MaturityDateYr"; Rec.MaturityDateYr)
            {
                ApplicationArea = all;
            }
            field("MaturityDateMth"; Rec.MaturityDateMth)
            {
                ApplicationArea = all;
            }
            field("MaturityDateDay"; Rec.MaturityDateDay)
            {
                ApplicationArea = all;
            }
            field("Rate"; Rec.Rate)
            {
                ApplicationArea = all;
            }

        }
    }
}
