page 50102 AS400Data
{
    ApplicationArea = All;
    Caption = 'AS400 Imported Invoice';
    PageType = List;
    UsageCategory = Lists;
    SourceTable = AS400DataImport;
    SourceTableView = where("Invoice Created" = filter(false));

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(VoucherID; Rec.VoucherID)
                {
                    ToolTip = 'Specifies the value of the VoucherID field.', Comment = '%';
                }
                field(ProductCode; Rec.ProductCode)
                {
                    ToolTip = 'Specifies the value of the ProductCode field.', Comment = '%';
                }
                field(TradeID; Rec.TradeID)
                {
                    ToolTip = 'Specifies the value of the TradeID field.', Comment = '%';
                }
                field(TradeIDYr; Rec.TradeIDYr)
                {
                    ToolTip = 'Specifies the value of the TradeIDYr field.', Comment = '%';
                }
                field(TradeVerison; Rec.TradeVerison)
                {
                    ToolTip = 'Specifies the value of the TradeVerison field.', Comment = '%';
                }
                field("Side (A/V) "; Rec."Side (A/V)")
                {
                    ToolTip = 'Specifies the value of the Side (A/V) field.', Comment = '%';
                }
                field(CustCode; Rec.CustCode)
                {
                    ToolTip = 'Specifies the value of the CustCode field.', Comment = '%';
                }
                field(CustSite; Rec.CustSite)
                {
                    ToolTip = 'Specifies the value of the CustSite field.', Comment = '%';
                }
                field(CustName; Rec.CustName)
                {
                    ToolTip = 'Specifies the value of the CustName field.', Comment = '%';
                }
                field(InvoiceID; Rec.InvoiceID)
                {
                    ToolTip = 'Specifies the value of the InvoiceID field.', Comment = '%';
                }
                field(CntrCustCode; Rec.CntrCustCode)
                {
                    ToolTip = 'Specifies the value of the CntrCustCode field.', Comment = '%';
                }
                field(CntrCustSite; Rec.CntrCustSite)
                {
                    ToolTip = 'Specifies the value of the CntrCustSite field.', Comment = '%';
                }
                field(ToUSDExchange; Rec.ToUSDExchange)
                {
                    ToolTip = 'Specifies the value of the ToUSDExchange field.', Comment = '%';
                }
                field(brokerageCurrency; Rec.brokerageCurrency)
                {
                    ToolTip = 'Specifies the value of the brokerageCurrency field.', Comment = '%';
                }
                field(brokerage; Rec.brokerage)
                {

                }
                field(invoiceBrokerage; Rec.invoiceBrokerage)
                {
                    ToolTip = 'Specifies the value of the invoiceBrokerage field.', Comment = '%';
                }
                field(invoiceCurrency; Rec.invoiceCurrency)
                {
                    ToolTip = 'Specifies the value of the invoiceCurrency field.', Comment = '%';
                }
                field(USDToInvoiceCurrency; Rec.USDToInvoiceCurrency)
                {
                    ToolTip = 'Specifies the value of the USDToInvoiceCurrency field.', Comment = '%';
                }
                field(VAT; Rec.VAT)
                { }
                field("VAT Amount"; Rec."vat amount")
                { }
                field("broCurrToUSD"; Rec.broCurrToUSD)
                { }
                field("USDToCenterCurrency"; Rec.USDToCenterCurrency)
                { }
                field(DealCurrency1; Rec.DealCurrency1)
                {
                    ToolTip = 'Specifies the value of the DealCurrency1 field.', Comment = '%';
                }
                field(DealAmount1; Rec.DealAmount1)
                {
                    ToolTip = 'Specifies the value of the DealAmount1 field.', Comment = '%';
                }
                field(DealAmountUnit1; Rec.DealAmountUnit1)
                {
                    ToolTip = 'Specifies the value of the DealAmountUnit1 field.', Comment = '%';
                }
                field(DealCurrency2; Rec.DealCurrency2)
                {
                    ToolTip = 'Specifies the value of the DealCurrency2 field.', Comment = '%';
                }
                field(DealAmount2; Rec.DealAmount2)
                {
                    ToolTip = 'Specifies the value of the DealAmount2 field.', Comment = '%';
                }
                field(DealAmountUnit2; Rec.DealAmountUnit2)
                {
                    ToolTip = 'Specifies the value of the DealAmountUnit2 field.', Comment = '%';
                }
                field(Days; Rec.Days)
                {
                    ToolTip = 'Specifies the value of the Days field.', Comment = '%';
                }
                field(TradeDateYr; Rec.TradeDateYr)
                {
                    ToolTip = 'Specifies the value of the TradeDateYr field.', Comment = '%';
                }
                field(TradeDateMth; Rec.TradeDateMth)
                {
                    ToolTip = 'Specifies the value of the TradeDateMth field.', Comment = '%';
                }
                field(TradeDateDay; Rec.TradeDateDay)
                {
                    ToolTip = 'Specifies the value of the TradeDateDay field.', Comment = '%';
                }
                field(SpotDateYear; Rec.SpotDateYear)
                {
                    ToolTip = 'Specifies the value of the SpotDateYear field.', Comment = '%';
                }
                field(SpotDateMth; Rec.SpotDateMth)
                {
                    ToolTip = 'Specifies the value of the SpotDateMth field.', Comment = '%';
                }
                field(SpotDateDay; Rec.SpotDateDay)
                {
                    ToolTip = 'Specifies the value of the SpotDateDay field.', Comment = '%';
                }
                field(MaturityDateYr; Rec.MaturityDateYr)
                {
                    ToolTip = 'Specifies the value of the MaturityDateYr field.', Comment = '%';
                }
                field(MaturityDateMth; Rec.MaturityDateMth)
                {
                    ToolTip = 'Specifies the value of the MaturityDateMth field.', Comment = '%';
                }
                field(MaturityDateDay; Rec.MaturityDateDay)
                {
                    ToolTip = 'Specifies the value of the MaturityDateDay field.', Comment = '%';
                }
                field(Rate; Rec.Rate)
                {
                    ToolTip = 'Specifies the value of the Rate field.', Comment = '%';
                }
                field(Desk; Rec.Desk)
                {
                    ToolTip = 'Specifies the value of the Desk field.', Comment = '%';
                }
                field(Broker; Rec.Broker)
                {
                    ToolTip = 'Specifies the value of the Broker field.', Comment = '%';
                }
                field("Split Desk1"; Rec."Split Desk1")
                {
                    ToolTip = 'Specifies the value of the Split Desk1 field.', Comment = '%';
                }
                field("Split Broker1"; Rec."Split Broker1")
                {
                    ToolTip = 'Specifies the value of the Split Broker1 field.', Comment = '%';
                }
                field("Split Percentage1"; Rec."Split Percentage1")
                {
                    ToolTip = 'Specifies the value of the Split Percentage1 field.', Comment = '%';
                }
                field("Split Desk2"; Rec."Split Desk2")
                {
                    ToolTip = 'Specifies the value of the Split Desk2 field.', Comment = '%';
                }
                field("Split Broker2"; Rec."Split Broker2")
                {
                    ToolTip = 'Specifies the value of the Split Broker2 field.', Comment = '%';
                }
                field("Split Percentage2"; Rec."Split Percentage2")
                {
                    ToolTip = 'Specifies the value of the Split Percentage2 field.', Comment = '%';
                }
                field("Split Desk3"; Rec."Split Desk3")
                {
                    ToolTip = 'Specifies the value of the Split Desk3 field.', Comment = '%';
                }
                field("Split Broker3"; Rec."Split Broker3")
                {
                    ToolTip = 'Specifies the value of the Split Broker3 field.', Comment = '%';
                }
                field("Split Percentage3"; Rec."Split Percentage3")
                {
                    ToolTip = 'Specifies the value of the Split Percentage3 field.', Comment = '%';
                }
                field("Split Desk4"; Rec."Split Desk4")
                {
                    ToolTip = 'Specifies the value of the Split Desk4 field.', Comment = '%';
                }
                field("Split Broker4"; Rec."Split Broker4")
                {
                    ToolTip = 'Specifies the value of the Split Broker4 field.', Comment = '%';
                }
                field("Split Percentage4"; Rec."Split Percentage4")
                {
                    ToolTip = 'Specifies the value of the Split Percentage4 field.', Comment = '%';
                }
                field("Split Desk5"; Rec."Split Desk5")
                {
                    ToolTip = 'Specifies the value of the Split Desk5 field.', Comment = '%';
                }
                field("Split Broker5"; Rec."Split Broker5")
                {
                    ToolTip = 'Specifies the value of the Split Broker5 field.', Comment = '%';
                }
                field("Split Percentage5"; Rec."Split Percentage5")
                {
                    ToolTip = 'Specifies the value of the Split Percentage5 field.', Comment = '%';
                }
                field(PostYrTrade; Rec.PostYrTrade)
                {
                    ToolTip = 'Specifies the value of the PostYrTrade field.', Comment = '%';
                }
                field(PostMthTrade; Rec.PostMthTrade)
                {
                    ToolTip = 'Specifies the value of the PostMthTrade field.', Comment = '%';
                }
                field(PostDayTrade; Rec.PostDayTrade)
                {
                    ToolTip = 'Specifies the value of the PostDayTrade field.', Comment = '%';
                }
                field("Discount (9)"; Rec."Discount (9)")
                {
                    ToolTip = 'Specifies the value of the Discount (9) field.', Comment = '%';
                }
                field(LinkVerison; Rec.LinkVerison)
                { }
                //Start MP-10/12/2025
                field(UNIQUE_ID; Rec.UNIQUE_ID)
                {
                    ToolTip = 'Specifies the value of the UNIQUE_ID field.', Comment = '%';
                }
                //End
                field("File Name"; Rec."File Name")
                {
                    Editable = false;
                }
                field("Import DateTime"; Rec."Import DateTime")
                {
                    Editable = false;
                }
                field("Error Description"; Rec."Error Description")
                {
                    ToolTip = 'Specifies the value of the Error Code field.', Comment = '%';
                }

            }
        }
    }
    actions
    {
        area(Processing)
        {
            action("&ImportData")
            {
                Caption = 'ImportData';
                ApplicationArea = all;
                Image = ImportExcel;
                trigger OnAction()
                var
                    ImportAS400File: Codeunit ImportAS400File;
                begin
                    ImportAS400File.ReadInsertExcelSheet();
                    ImportAS400File.ImportTrader();
                end;
            }
            action("&Process")
            {
                Caption = 'Process';
                ApplicationArea = all;
                Image = Process;
                trigger OnAction()
                var
                    AS400DataImport: Record AS400DataImport;
                    ProcessAS400Data: Codeunit "Process AS400 Data";
                    SalesDocList: List of [code[20]];
                    Error: Boolean;
                begin
                    //  CurrPage.SetSelectionFilter(AS400DataImport);
                    Clear(Error);
                    Clear(SalesDocList);
                    ProcessAS400Data.ProcessEntry(Rec, SalesDocList);

                    AS400DataImport.SetCurrentKey(TradeIDYr, TradeID, "Side (A/V)", CustCode, CustSite, UNIQUE_ID);
                    AS400DataImport.SetRange(TradeIDYr, Rec.TradeIDYr);
                    AS400DataImport.SetRange(TradeID, Rec.TradeID);
                    AS400DataImport.SetRange("Side (A/V)", Rec."Side (A/V)");
                    AS400DataImport.SetRange("Invoice Created", false);
                    AS400DataImport.SetRange(TradeVerison, Rec.TradeVerison);
                    AS400DataImport.SetRange(UNIQUE_ID, Rec.UNIQUE_ID);
                    AS400DataImport.SetFilter("Error Description", '<>%1', '');
                    if AS400DataImport.FindFirst() then
                        // repeat
                        //         ProcessAS400Data.ProcessEntry(AS400DataImport, SalesDocList);
                        //         Error := AS400DataImport."Error Description" <> '';
                        //     until AS400DataImport.Next() = 0;
                        // If Error then
                        Message('Error in processing please check the Error Description.')
                    else begin
                        ProcessAS400Data.PostSalesDocument(SalesDocList);
                        Message('Sccessfully Processed');
                    end;

                end;
            }
            action("Process &All")
            {
                Caption = 'Process All';
                ApplicationArea = all;
                Image = Process;
                trigger OnAction()
                var
                    ProcessAS400Data: Codeunit "Process AS400 Data";
                begin
                    ProcessAS400Data.Run();
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                actionref("&ImportData_Promoted"; "&ImportData")
                {
                }
                actionref("&Process_Promoted"; "&Process")
                {
                }
                actionref("ProcessAll_Promoted"; "Process &All")
                {
                }
            }
        }
    }

    var
        FieldVar: Text;
        Selection: Codeunit SelectionFilterManagement;
        RecRef: RecordRef;

    local procedure SelectionProc()
    begin

        CurrPage.SetSelectionFilter(Rec);
        RecRef.GetTable(Rec);
        FieldVar := Selection.GetSelectionFilter(RecRef, Rec.FieldNo(TradeID));
        Rec.SetFilter(TradeID, FieldVar);
    end;

}
