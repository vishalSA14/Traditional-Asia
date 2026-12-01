codeunit 50102 AS400CustomerCodeUnit
{

    trigger OnRun()
    var
        AS400Customer: Record AS400Customer;
    begin
        AS400Customer.Reset();
        AS400Customer.SetRange("Processed", false);
        if AS400Customer.FindSet() then begin
            repeat
                ProcessEntry(AS400Customer);
            until AS400Customer.Next() = 0;
        end;
    end;

    procedure ReadExcelSheet()
    var
        As400Cust: Record AS400Customer;
        FileMgt: Codeunit "File Management";
        Stream: InStream;
        FromFile: Text[100];
    begin
        UploadIntoStream(UploadExcelMsg, '', '', FromFile, Stream);
        if FromFile <> '' then begin
            FileName := FileMgt.GetFileName(FromFile);
            SheetName := TempExcelBuffer.SelectSheetsNameStream(Stream);
        end else
            Error(NoFileFoundMsg);

        //Check File Name
        As400Cust.Reset();
        As400Cust.SetRange("File Name", FileName);
        if As400Cust.FindFirst() then
            Error('%1 file already imported', FileName);
        TempExcelBuffer.Reset();
        TempExcelBuffer.DeleteAll();
        TempExcelBuffer.OpenBookStream(Stream, SheetName);
        TempExcelBuffer.ReadSheet();

        ImportExcelData();
    end;

    procedure ImportExcelData()
    var
        AS400Customer: Record AS400Customer;
        RowNo: Integer;
        ColNo: Integer;
        LineNo: Integer;
        MaxRowNo: Integer;
    begin
        RowNo := 0;
        ColNo := 0;
        MaxRowNo := 0;
        AS400Customer.Reset();
        if AS400Customer.FindLast() then;
        TempExcelBuffer.Reset();
        if TempExcelBuffer.FindLast() then begin
            MaxRowNo := TempExcelBuffer."Row No.";
        end;
        for RowNo := 2 to MaxRowNo do begin
            ColNo := 1;
            AS400Customer.Init();
            Evaluate(AS400Customer."Customer Code", GetValueAtCell(RowNo, ColNo)); //1
            ColNo += 1;
            Evaluate(AS400Customer."Customer Code City", GetValueAtCell(RowNo, ColNo)); //2
            ColNo += 1;
            Evaluate(AS400Customer."Customer Name", GetValueAtCell(RowNo, ColNo)); //3
            ColNo += 1;
            Evaluate(AS400Customer."Customer Name 2", GetValueAtCell(RowNo, ColNo)); //4
            ColNo += 1;
            Evaluate(AS400Customer.Address, GetValueAtCell(RowNo, ColNo)); //5
            ColNo += 1;
            Evaluate(AS400Customer."Address 2", GetValueAtCell(RowNo, ColNo)); //6
            ColNo += 1;
            Evaluate(AS400Customer."Address 3", GetValueAtCell(RowNo, ColNo));//7
            ColNo += 1;
            // if GetValueAtCell(RowNo, 8) <> '' then
            Evaluate(AS400Customer."Address 4", GetValueAtCell(RowNo, ColNo));//8
            ColNo += 1;
            Evaluate(AS400Customer.PostCode, GetValueAtCell(RowNo, ColNo)); //9
            ColNo += 1;
            Evaluate(AS400Customer.City, GetValueAtCell(RowNo, ColNo)); //10
            ColNo += 1;
            Evaluate(AS400Customer.Country, GetValueAtCell(RowNo, ColNo)); //11
            ColNo += 1;
            Evaluate(AS400Customer.LEI, GetValueAtCell(RowNo, ColNo)); //12
            ColNo += 1;
            Evaluate(AS400Customer.RegistrationID, GetValueAtCell(RowNo, ColNo)); //13
            ColNo += 1;
            Evaluate(AS400Customer.SwiftCode, GetValueAtCell(RowNo, ColNo)); //14
            ColNo += 1;
            Evaluate(AS400Customer."GUC Code", GetValueAtCell(RowNo, ColNo)); //15
            ColNo += 1;
            Evaluate(AS400Customer.ChangeDate, GetValueAtCell(RowNo, ColNo));
            ColNo += 1;
            Evaluate(AS400Customer.ChangeTime, GetValueAtCell(RowNo, ColNo));

            AS400Customer."File Name" := CopyStr(FileManagement.GetFileNameWithoutExtension(FileName), 1, MaxStrLen(AS400Customer."File Name"));
            // Validate("File Name",)
            AS400Customer."Import DateTime" := CurrentDateTime;
            AS400Customer.Processed := false;
            if not AS400Customer.Insert() then
                AS400Customer.Modify();
        end;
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

    procedure ProcessEntry(var AS400Cust: Record AS400Customer)
    var
        SplitbrokerageAmt: Decimal;
    begin
        // Clear(SalesHeader);
        GeneralLedgerSetup.Get();
        Compinfo.Get();
        Compinfo.TestField("Bus. Posting Group Site");
        Compinfo.TestField("FOREIGN Gen. Bus. Post. Group");
        Compinfo.TestField("DOMESTIC Gen. Bus. Post. Group");
        Compinfo.TestField("FOREIGN VAT Bus. Post. Group");
        Compinfo.TestField("FOREIGN Gen. Bus. Post. Group");
        Compinfo.TestField("Customer Posting Group");

        CheckAs400Data(AS400Cust);

        if AS400Cust."Error Description" = '' then
            CreateCustomer(AS400Cust);
        // if AS400Cust."Error Description" <> '' then begin
        //     if GuiAllowed then
        //         Message(AS400Cust."Error Description");
        //     exit;
        // end;

        // CreateCustomer(AS400Cust);
        // if GuiAllowed then
        //     Message('Customer created successfully.');
    end;

    procedure CheckAs400Data(var AS400Cust: Record AS400Customer)
    var
        Postcode: Record "Post Code";
        CountryRegion: Record "Country/Region";
        ErrorMsg: Text;
        T0002: Label '%1 is mismatched.';
    begin
        ErrorMsg := '';
        if GeneralLedgerSetup."AS400 Cost Center Dimension" = '' then
            ErrorMsg := ErrorMsg + StrSubstNo('Cost Center Dimension is not defined in General Ledger Setup.');

        if GeneralLedgerSetup."AS400 Cost Center Dim Value" = '' then
            ErrorMsg := ErrorMsg + StrSubstNo('Cost Center Dimension Value is not defined in General Ledger Setup.');

        if AS400Cust.City <> '' then begin
            Postcode.Reset();
            Postcode.SetRange(City, AS400Cust.City);
            if not Postcode.FindFirst() then
                ErrorMsg := ErrorMsg + StrSubstNo(T0002, AS400Cust.FieldCaption(City));
        end;
        if ErrorMsg <> '' then
            AS400Cust."Error Description" := ErrorMsg
        else
            AS400Cust."Error Description" := '';

        AS400Cust.Modify();
    end;

    procedure CreateCustomer(var AS400Cust: Record AS400Customer)
    var
        CustomerRec: record Customer;
    begin
        CustomerRec.Init();
        CustomerRec.Validate("No.", AS400Cust."Customer Code" + '-' + AS400Cust."Customer Code City");
        CustomerRec.Validate(Name, AS400Cust."Customer Name");
        CustomerRec.Validate("Name 2", AS400Cust."Customer Name 2");
        CustomerRec.Validate(Address, AS400Cust.Address);
        CustomerRec.Validate("Address 2", AS400Cust."Address 2");
        CustomerRec.Validate("Address 3", AS400Cust."Address 3");
        CustomerRec.Validate("Address 4", AS400Cust."Address 4");
        // CustomerRec.Validate("Post Code", AS400Cust.PostCode);
        CustomerRec.Validate("City", AS400Cust.City);
        // CustomerRec.Validate("Country/Region Code", AS400Cust.Country);
        CustomerRec.Validate("LEI", AS400Cust.LEI);
        CustomerRec.Validate("Registration Number", AS400Cust.RegistrationID);
        CustomerRec.Validate(SwiftCode, AS400Cust.SwiftCode);
        //CustomerRec.Validate("ARDimension",AS400Cust.LEI);
        CustomerRec.Validate("Last Date Modified", AS400Cust.ChangeDate);
        CustomerRec.Validate("GUC Code", AS400Cust."GUC Code");
        CustomerRec.Validate("LEI", AS400Cust.LEI);

        if Compinfo."Bus. Posting Group Site" <> AS400Cust."Customer Code City" then begin
            CustomerRec.Validate("Gen. Bus. Posting Group", Compinfo."FOREIGN Gen. Bus. Post. Group");
            CustomerRec.Validate("VAT Bus. Posting Group", Compinfo."FOREIGN VAT Bus. Post. Group");
        end else begin
            CustomerRec.Validate("Gen. Bus. Posting Group", Compinfo."DOMESTIC Gen. Bus. Post. Group");
            CustomerRec.Validate("VAT Bus. Posting Group", Compinfo."DOMESTIC VAT Bus. Post. Group");
        end;
        CustomerRec.Validate("Customer Posting Group", Compinfo."Customer Posting Group");

        if not CustomerRec.Insert() then
            CustomerRec.Modify();
        InsertARDim(CustomerRec, AS400Cust);
        //Insert AS400 Cost Center Dimension
        UpdateDefaultDim(CustomerRec, GeneralLedgerSetup."AS400 Cost Center Dimension", GeneralLedgerSetup."AS400 Cost Center Dim Value");

        UpdateDefaultDim(CustomerRec, GeneralLedgerSetup."Shortcut Dimension 3 Code", CustomerRec."No.");
        if AS400Cust."GUC Code" <> '' then
            UpdateDefaultDim(CustomerRec, GeneralLedgerSetup."Shortcut Dimension 7 Code", AS400Cust."GUC Code");
        // else begin
        //     InsertARDim(CustomerRec, AS400Cust);
        //     UpdateDefaultDim(CustomerRec, GeneralLedgerSetup."Shortcut Dimension 3 Code", CustomerRec."No.");
        //     if AS400Cust."GUC Code" <> '' then
        //         UpdateDefaultDim(CustomerRec, GeneralLedgerSetup."Shortcut Dimension 7 Code", AS400Cust."GUC Code");
        // end;

        AS400Cust."BC Customer No." := CustomerRec."No.";
        AS400Cust.Processed := true;
        AS400Cust."Processed DateTime" := CurrentDateTime;
        AS400Cust.Modify();
    end;

    var
        GeneralLedgerSetup: Record "General Ledger Setup";
        Compinfo: Record "Company Information";
        TempExcelBuffer: Record "Excel Buffer" temporary;
        FileManagement: Codeunit "File Management";
        FileName: Text[100];
        SheetName: Text[100];
        UploadExcelMsg: Label 'Please Choose the Excel file.';
        NoFileFoundMsg: Label 'No Excel file found!';
        ExcelImportSuccess: Label 'Excel is successfully imported.';

    procedure InsertARDim(Customer: Record Customer; AS400Customer: Record AS400Customer)
    var
        DimensionValue: Record "Dimension Value";
    begin
        DimensionValue.Reset();
        DimensionValue.SetRange("Dimension Code", GeneralLedgerSetup."Shortcut Dimension 3 Code");
        DimensionValue.SetRange(Code, Customer."No.");
        if not DimensionValue.FindFirst() then
            InsertDimensionValue(GeneralLedgerSetup."Shortcut Dimension 3 Code", Customer."No.", Customer."Name");

        //Insert GUC Code
        if AS400Customer."GUC Code" <> '' then begin
            DimensionValue.Reset();
            DimensionValue.SetRange("Dimension Code", GeneralLedgerSetup."Shortcut Dimension 7 Code");
            DimensionValue.SetRange(Code, AS400Customer."GUC Code");
            if not DimensionValue.FindFirst() then
                InsertDimensionValue(GeneralLedgerSetup."Shortcut Dimension 7 Code", AS400Customer."GUC Code", AS400Customer."GUC Code");
        end;
    end;

    procedure InsertDimensionValue(pDimensionCode: Code[20]; pCode: Code[20]; pName: Text)
    var
        DimensionValue: Record "Dimension Value";
    begin
        DimensionValue.Reset();
        DimensionValue.Init();
        DimensionValue.Validate("Dimension Code", pDimensionCode); //GeneralLedgerSetup."Shortcut Dimension 5 Code"
        DimensionValue.Validate(Code, pCode); // ImosLineRec."Vessel Code"
        DimensionValue.Validate(Name, pName); // ImosLineRec."Vessel name"        
        DimensionValue.Insert(true);
    end;

    procedure UpdateDefaultDim(Customer: Record Customer; pDimcCode: Code[20]; pDimValueCode: Code[20])
    var
        DefaultDimension: Record "Default Dimension";
    begin
        DefaultDimension.Reset();
        DefaultDimension.SetRange("Table ID", Database::Customer);
        DefaultDimension.SetRange("No.", Customer."No.");
        DefaultDimension.SetRange("Dimension Code", pDimcCode);
        if not DefaultDimension.FindFirst() then begin
            InsertDefaultDim(Customer."No.", pDimcCode, pDimValueCode);
        end;
    end;

    procedure InsertDefaultDim(pCustNo: Code[20]; pDimensionCode: Code[20]; pDimValueCode: Code[20])
    var
        DefaultDimension: Record "Default Dimension";
    begin
        DefaultDimension.Reset();
        DefaultDimension.SetRange("Table ID", Database::Customer);
        DefaultDimension.SetRange("No.", pCustNo);
        DefaultDimension.SetRange("Dimension Code", pDimensionCode);
        if not DefaultDimension.FindFirst() then begin
            DefaultDimension.Reset();
            DefaultDimension.Init();
            DefaultDimension.Validate("Table ID", Database::Customer);
            DefaultDimension.Validate("No.", pCustNo); //Customer."No."
            DefaultDimension.Validate("Dimension Code", pDimensionCode);
            DefaultDimension.Validate("Dimension Value Code", pDimValueCode); // Customer."No."
            DefaultDimension.Validate("Value Posting", DefaultDimension."Value Posting"::"Same Code");
            DefaultDimension.Insert(true);
        end;
    end;
}