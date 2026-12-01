page 50151 AS400Invoice
{
    APIGroup = 'as400';
    APIPublisher = 'traditionalasia';
    APIVersion = 'v1.0';
    ApplicationArea = All;
    Caption = 'as400Invoice';
    DelayedInsert = true;
    EntityName = 'as400Invoice';
    EntitySetName = 'as400Invoices';
    PageType = API;
    SourceTable = AS400DataImport;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(P5NBR3; Rec.VoucherID)
                {
                    Caption = 'Voucher ID';
                }
                field(P5CACT; Rec.ProductCode)
                {
                    Caption = 'Product Code';
                }
                field(P5ANNO; Rec.TradeIDYr)
                {
                    Caption = 'Trade ID Year';
                }
                field(P5NOPR; Rec.TradeID)
                {
                    Caption = 'Trade ID';
                }
                field(P5NSOP; Rec.TradeVerison)
                {
                    Caption = 'Trade Verison';
                }
                field(P5TYPM; Rec."Side (A/V)")
                {
                    Caption = 'Side (A/V)';
                }
                field(P5CENT; Rec.CustCode)
                {
                    Caption = 'Customer Code';
                }
                field(P5CVIL; Rec.CustSite)
                {
                    Caption = 'Customer Site';
                }
                field(P5CAGT; Rec.ActualCust)
                {
                    Caption = 'ActualCust';
                }
                field(P5VAGT; Rec.ActualCustsite)
                {
                    Caption = 'ActualCustsite';
                }
                field(P5TRADER; Rec.Trader)
                {
                    Caption = 'Trader';
                }
                field(P5AENT; Rec.CustName)
                {
                    Caption = 'Customer Name';
                }
                field(P5TYPD; Rec.InvoiceID)
                {
                    Caption = 'Invoice ID';
                }
                field(P5CEND; Rec.CntrCustCode)
                {
                    Caption = 'CntrCustomer Code';
                }
                field(P5CVID; Rec.CntrCustSite)
                {
                    Caption = 'CntrCustomer Site';
                }
                field(P5MNT1; Rec.brokerage)
                {
                    Caption = 'brokerage';
                }
                field(P5CDE1; Rec.brokerageCurrency)
                {
                    Caption = 'brokerageCurrency';
                }
                field(P5NDE3; Rec.VAT)
                {
                    Caption = 'VAT';
                }
                field(P5CRS3; Rec."VAT Amount")
                {
                    Caption = 'VAT Amount';
                }
                field(P5CRS2; Rec.broCurrToUSD)
                {
                    Caption = 'broCurrToUSD';
                }
                field(P5CDS3; Rec.USDToCenterCurrency)
                {
                    Caption = 'USDToCenterCurrency';
                }
                field(P1CDE1; Rec.DealCurrency1)
                {
                    Caption = 'DealCurrency1';
                }
                field(P1MNT1; Rec.DealAmount1)
                {
                    Caption = 'DealAmount1';
                }
                field(P1CUN1; Rec.DealAmountUnit1)
                {
                    Caption = 'DealAmountUnit1';
                }
                field(P1CDE2; Rec.DealCurrency2)
                {
                    Caption = 'DealCurrency2';
                }
                field(P1MNT2; Rec.DealAmount2)
                {
                    Caption = 'DealAmount2';
                }
                field(P1CUN2; Rec.DealAmountUnit2)
                {
                    Caption = 'DealAmountUnit2';
                }
                field(P1NBR1; Rec.Days)
                {
                    Caption = 'Days';
                }
                field(P1ANN1; Rec.TradeDateYr)
                {
                    Caption = 'TradeDateYr';
                }
                field(P1MOI1; Rec.TradeDateMth)
                {
                    Caption = 'TradeDateMth';
                }
                field(P1JOU1; Rec.TradeDateDay)
                {
                    Caption = 'TradeDateDay';
                }
                field(P1ANN2; Rec.SpotDateYear)
                {
                    Caption = 'SpotDateYear';
                }
                field(P1MOI2; Rec.SpotDateMth)
                {
                    Caption = 'SpotDateMth';
                }
                field(P1JOU2; Rec.SpotDateDay)
                {
                    Caption = 'SpotDateDay';
                }
                field(P1ANN3; Rec.MaturityDateYr)
                {
                    Caption = 'MaturityDateYr';
                }
                field(P1MOI3; Rec.MaturityDateMth)
                {
                    Caption = 'MaturityDateMth';
                }
                field(P1JOU3; Rec.MaturityDateDay)
                {
                    Caption = 'MaturityDateDay';
                }
                field(P1CRS5; Rec.Rate)
                {
                    Caption = 'Rate';
                }
                field(P5CUN4; Rec.Desk)
                {
                    Caption = 'Desk';
                }
                field(P5COP2; Rec.Broker)
                {
                    Caption = 'Broker';
                }
                field(S7DSK1; Rec."Split Desk1")
                {
                    Caption = 'Split Desk1';
                }
                field(S7DLR1; Rec."Split Broker1")
                {
                    Caption = 'Split Broker1';
                }
                field(S7PRC1; Rec."Split Percentage1")
                {
                    Caption = 'Split Percentage1';
                }
                field(S7DSK2; Rec."Split Desk2")
                {
                    Caption = 'Split Desk2';
                }
                field(S7DLR2; Rec."Split Broker2")
                {
                    Caption = 'Split Broker2';
                }
                field(S7PRC2; Rec."Split Percentage2")
                {
                    Caption = 'Split Percentage2';
                }
                field(S7DSK3; Rec."Split Desk3")
                {
                    Caption = 'Split Desk3';
                }
                field(S7DLR3; Rec."Split Broker3")
                {
                    Caption = 'Split Broker3';
                }
                field(S7PRC3; Rec."Split Percentage3")
                {
                    Caption = 'Split Percentage3';
                }
                field(S7DSK4; Rec."Split Desk4")
                {
                    Caption = 'Split Desk4';
                }
                field(S7DLR4; Rec."Split Broker4")
                {
                    Caption = 'Split Broker4';
                }
                field(S7PRC4; Rec."Split Percentage4")
                {
                    Caption = 'Split Percentage4';
                }
                field(S7DSK5; Rec."Split Desk5")
                {
                    Caption = 'Split Desk5';
                }
                field(S7DLR5; Rec."Split Broker5")
                {
                    Caption = 'Split Broker5';
                }
                field(S7PRC5; Rec."Split Percentage5")
                {
                    Caption = 'Split Percentage5';
                }
                field(P5ANN3; Rec.PostYrTrade)
                {
                    Caption = 'PostYrTrade';
                }
                field(P5MOI3; Rec.PostMthTrade)
                {
                    Caption = 'PostMthTrade';
                }
                field(P5JOU3; Rec.PostDayTrade)
                {
                    Caption = 'PostDayTrade';
                }
                field(P5FLG4; Rec."Discount (9)")
                {
                    Caption = 'Discount (9)';
                }
                field(invoiceBrokerage; Rec.invoiceBrokerage)
                {
                    Caption = 'invoiceBrokerage';
                }
                field(invoiceCurrency; Rec.invoiceCurrency)
                {
                    Caption = 'invoiceCurrency';
                }
                field(usdToInvoiceCurrency; Rec.USDToInvoiceCurrency)
                {
                    Caption = 'Invoice Exchange Rate to USD';
                }
                field(fileName; Rec."File Name")
                {
                    Caption = 'File Name';
                }
                field(linkVerison; Rec.LinkVerison)
                { }
                field(UNIQUE_ID; Rec.UNIQUE_ID)
                { }
            }
        }
    }
}
