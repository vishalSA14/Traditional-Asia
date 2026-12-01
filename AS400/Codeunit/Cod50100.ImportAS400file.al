codeunit 50100 ImportAS400File
{
    procedure ReadInsertExcelSheet()
    var
        FileMgt: Codeunit "File Management";
        Stream: InStream;
        FromFile: Text[100];
    begin
        Clear(Stream);
        Clear(FromFile);
        Clear(FileName);
        UploadIntoStream(UploadExcelMsg, '', '', FromFile, Stream);
        if FromFile <> '' then begin
            FileName := FileMgt.GetFileName(FromFile);
            SheetName := TempExcelBuffer.SelectSheetsNameStream(Stream);
        end else
            Error(NoFileFoundMsg);

        TempExcelBuffer.Reset();
        TempExcelBuffer.DeleteAll();
        TempExcelBuffer.OpenBookStream(Stream, SheetName);
        TempExcelBuffer.ReadSheet();

        // ImportExcelData();
    end;

    procedure ImportTrader()
    var
        AS400Data: Record AS400DataImport;
        EntryNo: Integer;
        RowNo: Integer;
        ColNo: Integer;
        LineNo: Integer;
        MaxRowNo: Integer;
    begin
        //Check File Name
        AS400Data.Reset();
        AS400Data.SetRange("File Name", FileName);
        if AS400Data.FindFirst() then
            Error('%1 file already imported', FileName);

        RowNo := 0;
        ColNo := 0;
        MaxRowNo := 0;
        AS400Data.Reset();
        if AS400Data.FindLast() then
            EntryNo := AS400Data."Entry No." + 1
        else
            EntryNo := 1;

        TempExcelBuffer.Reset();
        if TempExcelBuffer.FindLast() then begin
            MaxRowNo := TempExcelBuffer."Row No.";
        end;
        for RowNo := 2 to MaxRowNo do begin
            ColNo := 1;
            AS400Data.Init();
            AS400Data."Entry No." := EntryNo;
            Evaluate(AS400Data.VoucherID, GetValueAtCell(RowNo, ColNo)); //1
            ColNo += 1;
            Evaluate(AS400Data.ProductCode, GetValueAtCell(RowNo, ColNo));//2
            ColNo += 1;
            Evaluate(AS400Data.TradeIDYr, GetValueAtCell(RowNo, ColNo));//3
            ColNo += 1;
            Evaluate(AS400Data.TradeID, GetValueAtCell(RowNo, ColNo));//4
            ColNo += 1;
            Evaluate(AS400Data.TradeVerison, GetValueAtCell(RowNo, ColNo));//5
            ColNo += 1;
            Evaluate(AS400Data."Side (A/V)", GetValueAtCell(RowNo, ColNo));//6
            ColNo += 1;
            Evaluate(AS400Data.CustCode, GetValueAtCell(RowNo, ColNo));//7
            ColNo += 1;
            Evaluate(AS400Data.CustSite, GetValueAtCell(RowNo, ColNo));//8
            ColNo += 1;
            Evaluate(AS400Data.ActualCust, GetValueAtCell(RowNo, ColNo));//9
            ColNo += 1;
            Evaluate(AS400Data.ActualCustSite, GetValueAtCell(RowNo, ColNo));//10
            ColNo += 1;
            Evaluate(AS400Data.Trader, GetValueAtCell(RowNo, ColNo));//11
            ColNo += 1;
            Evaluate(AS400Data.CustName, GetValueAtCell(RowNo, ColNo));//12
            ColNo += 1;
            Evaluate(AS400Data.InvoiceID, GetValueAtCell(RowNo, ColNo));//13
            ColNo += 1;
            Evaluate(AS400Data.CntrCustCode, GetValueAtCell(RowNo, ColNo));//14
            ColNo += 1;
            Evaluate(AS400Data.CntrCustSite, GetValueAtCell(RowNo, ColNo));//15
            ColNo += 1;
            Evaluate(AS400Data.brokerage, GetValueAtCell(RowNo, ColNo));//16
            ColNo += 1;
            Evaluate(AS400Data.brokerageCurrency, GetValueAtCell(RowNo, ColNo));//17
            ColNo += 1;
            if GetValueAtCell(RowNo, ColNo) <> '' then
                Evaluate(AS400Data."VAT", GetValueAtCell(RowNo, ColNo));//19
            ColNo += 1;
            if GetValueAtCell(RowNo, ColNo) <> '' then
                Evaluate(AS400Data."VAT Amount", GetValueAtCell(RowNo, ColNo));//20
            ColNo += 1;
            // Evaluate(AS400Data.ToUSDExchange, GetValueAtCell(RowNo, ColNo));//15
            // ColNo += 1;
            if GetValueAtCell(RowNo, ColNo) <> '' then
                Evaluate(AS400Data.broCurrToUSD, GetValueAtCell(RowNo, ColNo));//21
            ColNo += 1;
            if GetValueAtCell(RowNo, ColNo) <> '' then
                Evaluate(AS400Data.USDToCenterCurrency, GetValueAtCell(RowNo, ColNo));//22
            ColNo += 1;


            Evaluate(AS400Data.DealCurrency1, GetValueAtCell(RowNo, ColNo));//23
            ColNo += 1;
            Evaluate(AS400Data.DealAmount1, GetValueAtCell(RowNo, ColNo));//24
            ColNo += 1;
            Evaluate(AS400Data.DealAmountUnit1, GetValueAtCell(RowNo, ColNo));//25
            ColNo += 1;
            Evaluate(AS400Data.DealCurrency2, GetValueAtCell(RowNo, ColNo));//26
            ColNo += 1;
            Evaluate(AS400Data.DealAmount2, GetValueAtCell(RowNo, ColNo));//27
            ColNo += 1;
            Evaluate(AS400Data.DealAmountUnit2, GetValueAtCell(RowNo, ColNo));//28
            ColNo += 1;
            Evaluate(AS400Data.Days, GetValueAtCell(RowNo, ColNo));//29
            ColNo += 1;
            Evaluate(AS400Data.TradeDateYr, GetValueAtCell(RowNo, ColNo));//30
            ColNo += 1;
            Evaluate(AS400Data.TradeDateMth, GetValueAtCell(RowNo, ColNo));//31
            ColNo += 1;
            Evaluate(AS400Data.TradeDateDay, GetValueAtCell(RowNo, ColNo));
            ColNo += 1;
            Evaluate(AS400Data.SpotDateYear, GetValueAtCell(RowNo, ColNo));
            ColNo += 1;
            Evaluate(AS400Data.SpotDateMth, GetValueAtCell(RowNo, ColNo));
            ColNo += 1;
            Evaluate(AS400Data.SpotDateDay, GetValueAtCell(RowNo, ColNo));
            ColNo += 1;
            Evaluate(AS400Data.MaturityDateYr, GetValueAtCell(RowNo, ColNo));
            ColNo += 1;
            Evaluate(AS400Data.MaturityDateMth, GetValueAtCell(RowNo, ColNo));
            ColNo += 1;
            Evaluate(AS400Data.MaturityDateDay, GetValueAtCell(RowNo, ColNo));
            ColNo += 1;
            Evaluate(AS400Data.Rate, GetValueAtCell(RowNo, ColNo));
            ColNo += 1;
            Evaluate(AS400Data.Desk, GetValueAtCell(RowNo, ColNo));
            ColNo += 1;
            Evaluate(AS400Data.Broker, GetValueAtCell(RowNo, ColNo));
            ColNo += 1;
            Evaluate(AS400Data."Split Desk1", GetValueAtCell(RowNo, ColNo));
            ColNo += 1;
            Evaluate(AS400Data."Split Broker1", GetValueAtCell(RowNo, ColNo));
            ColNo += 1;
            Evaluate(AS400Data."Split Percentage1", GetValueAtCell(RowNo, ColNo));
            ColNo += 1;
            Evaluate(AS400Data."Split Desk2", GetValueAtCell(RowNo, ColNo));
            ColNo += 1;
            Evaluate(AS400Data."Split Broker2", GetValueAtCell(RowNo, ColNo));
            ColNo += 1;
            Evaluate(AS400Data."Split Percentage2", GetValueAtCell(RowNo, ColNo));
            ColNo += 1;
            Evaluate(AS400Data."Split Desk3", GetValueAtCell(RowNo, ColNo));
            ColNo += 1;
            Evaluate(AS400Data."Split Broker3", GetValueAtCell(RowNo, ColNo));
            ColNo += 1;
            Evaluate(AS400Data."Split Percentage3", GetValueAtCell(RowNo, ColNo));
            ColNo += 1;
            Evaluate(AS400Data."Split Desk4", GetValueAtCell(RowNo, ColNo));
            ColNo += 1;
            Evaluate(AS400Data."Split Broker4", GetValueAtCell(RowNo, ColNo));
            ColNo += 1;
            Evaluate(AS400Data."Split Percentage4", GetValueAtCell(RowNo, ColNo));
            ColNo += 1;
            Evaluate(AS400Data."Split Desk5", GetValueAtCell(RowNo, ColNo));
            ColNo += 1;
            Evaluate(AS400Data."Split Broker5", GetValueAtCell(RowNo, ColNo));
            ColNo += 1;
            Evaluate(AS400Data."Split Percentage5", GetValueAtCell(RowNo, ColNo));
            ColNo += 1;
            Evaluate(AS400Data.PostYrTrade, GetValueAtCell(RowNo, ColNo));
            ColNo += 1;
            Evaluate(AS400Data.PostMthTrade, GetValueAtCell(RowNo, ColNo));
            ColNo += 1;
            Evaluate(AS400Data.PostDayTrade, GetValueAtCell(RowNo, ColNo));
            ColNo += 1;
            if GetValueAtCell(RowNo, ColNo) <> '' then
                Evaluate(AS400Data."Discount (9)", GetValueAtCell(RowNo, ColNo));
            ColNo += 1;
            Evaluate(AS400Data.invoiceBrokerage, GetValueAtCell(RowNo, ColNo));
            ColNo += 1;
            Evaluate(AS400Data.invoiceCurrency, GetValueAtCell(RowNo, ColNo));
            ColNo += 1;
            //  f GetValueAtCell(RowNo, 18) <> '' theni
            Evaluate(AS400Data.USDToInvoiceCurrency, GetValueAtCell(RowNo, ColNo));//broCurrToUSD//Add 1 more field//USDToCenterCurrency
            ColNo += 1;
            // Evaluate(AS400Data."Error Description", GetValueAtCell(RowNo, ColNo));
            AS400Data."File Name" := CopyStr(FileManagement.GetFileNameWithoutExtension(FileName), 1, MaxStrLen(AS400Data."File Name"));

            ColNo += 1;
            Evaluate(AS400Data.LinkVerison, GetValueAtCell(RowNo, ColNo));
            //Start MP-10/12/2025
            ColNo += 1;
            Evaluate(AS400Data.UNIQUE_ID, GetValueAtCell(RowNo, ColNo));
            //End


            AS400Data."Import DateTime" := CurrentDateTime;
            AS400Data.Insert();
            EntryNo += 1;
        end;
        if GuiAllowed then
            Message(ExcelImportSuccess);
    end;

    procedure ImportPayment()
    var
        AS400Payment: Record AS400Payment;
        EntryNo: Integer;
        RowNo: Integer;
        ColNo: Integer;
        LineNo: Integer;
        MaxRowNo: Integer;
    begin
        //Check File Name
        AS400Payment.Reset();
        AS400Payment.SetRange("File Name", FileName);
        if AS400Payment.FindFirst() then
            Error('%1 file already imported', FileName);

        RowNo := 0;
        ColNo := 0;
        MaxRowNo := 0;
        AS400Payment.Reset();
        if AS400Payment.FindLast() then
            EntryNo := AS400Payment."Entry No." + 1
        else
            EntryNo := 1;

        TempExcelBuffer.Reset();
        if TempExcelBuffer.FindLast() then begin
            MaxRowNo := TempExcelBuffer."Row No.";
        end;
        for RowNo := 2 to MaxRowNo do begin
            ColNo := 1;
            AS400Payment.Init();
            AS400Payment."Entry No." := EntryNo;
            Evaluate(AS400Payment."TRADEID Year", GetValueAtCell(RowNo, ColNo)); //1
            ColNo += 1;
            Evaluate(AS400Payment.TRADEID, GetValueAtCell(RowNo, ColNo));//2
            ColNo += 1;
            Evaluate(AS400Payment.TRADE_SEQUENCE, GetValueAtCell(RowNo, ColNo));//3
            ColNo += 1;
            Evaluate(AS400Payment.SIDE, GetValueAtCell(RowNo, ColNo));//4
            ColNo += 1;
            Evaluate(AS400Payment.CUSTCODE, GetValueAtCell(RowNo, ColNo));//5
            ColNo += 1;
            Evaluate(AS400Payment.CUSTSITE, GetValueAtCell(RowNo, ColNo));//6
            ColNo += 1;
            Evaluate(AS400Payment.OUTSTANDING, GetValueAtCell(RowNo, ColNo));//7
            ColNo += 1;
            Evaluate(AS400Payment.APPLIED, GetValueAtCell(RowNo, ColNo));//8
            ColNo += 1;
            Evaluate(AS400Payment.EXCH_TO_USD, GetValueAtCell(RowNo, ColNo));//9
            ColNo += 1;
            Evaluate(AS400Payment.EXCH_TO_RPTCURR, GetValueAtCell(RowNo, ColNo));//10
            ColNo += 1;
            Evaluate(AS400Payment.CURRENCY, GetValueAtCell(RowNo, ColNo));//11
            ColNo += 1;
            Evaluate(AS400Payment.PAYMENTID_YEAR, GetValueAtCell(RowNo, ColNo));//12
            ColNo += 1;
            Evaluate(AS400Payment.PAYMENTID, GetValueAtCell(RowNo, ColNo));//13
            ColNo += 1;
            Evaluate(AS400Payment.PAYMENTID_SEQUENCY, GetValueAtCell(RowNo, ColNo));//14
            ColNo += 1;
            Evaluate(AS400Payment."BANK CODE", GetValueAtCell(RowNo, ColNo));//15
            ColNo += 1;
            Evaluate(AS400Payment.PostDateYr, GetValueAtCell(RowNo, ColNo));
            ColNo += 1;
            Evaluate(AS400Payment.PostDateMth, GetValueAtCell(RowNo, ColNo));
            ColNo += 1;
            Evaluate(AS400Payment.PostDateDay, GetValueAtCell(RowNo, ColNo));
            ColNo += 1;
            if GetValueAtCell(RowNo, ColNo) <> '' then
                Evaluate(AS400Payment."Payment Amount", GetValueAtCell(RowNo, ColNo));
            ColNo += 1;
            Evaluate(AS400Payment.PaymentDateYr, GetValueAtCell(RowNo, ColNo));
            ColNo += 1;
            Evaluate(AS400Payment.PaymentDateMth, GetValueAtCell(RowNo, ColNo));
            ColNo += 1;
            Evaluate(AS400Payment.PaymentDateDay, GetValueAtCell(RowNo, ColNo));
            ColNo += 1;
            if GetValueAtCell(RowNo, ColNo) <> '' then
                Evaluate(AS400Payment."Payment ID", GetValueAtCell(RowNo, ColNo));

            ColNo += 1;
            if GetValueAtCell(RowNo, ColNo) <> '' then
                AS400Payment."File Name" := GetValueAtCell(RowNo, ColNo)
            else
                AS400Payment."File Name" := CopyStr(FileManagement.GetFileNameWithoutExtension(FileName), 1, MaxStrLen(AS400Payment."File Name"));
            // Validate("File Name",)
            //Start MP-10/12/2025
            ColNo += 1;
            if GetValueAtCell(RowNo, ColNo) <> '' then
                Evaluate(AS400Payment.UNIQUE_ID, GetValueAtCell(RowNo, ColNo));
            //End
            AS400Payment."Import DateTime" := CurrentDateTime;

            AS400Payment.Insert();
            EntryNo += 1;
        end;
        if GuiAllowed then
            Message(ExcelImportSuccess);
    end;

    local procedure GetValueAtCell(RowNo: Integer; ColNo: Integer): Text
    begin
        TempExcelBuffer.Reset();
        If TempExcelBuffer.Get(RowNo, ColNo) then
            exit(TempExcelBuffer."Cell Value as Text")
        else
            exit('');
    end;

    var
        FileManagement: Codeunit "File Management";
        FileName: Text[100];
        SheetName: Text[100];
        TempExcelBuffer: Record "Excel Buffer" temporary;
        UploadExcelMsg: Label 'Please Choose the Excel file.';
        NoFileFoundMsg: Label 'No Excel file found!';
        ExcelImportSuccess: Label 'Excel is successfully imported.';

}