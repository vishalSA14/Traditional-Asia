codeunit 50001 "Upload GL Trade MIS"
{
    Permissions = tabledata "G/L Entry" = m;
    trigger OnRun()
    begin
        Excel_Header;
        Excel_Line;
        g_FromFile := 'ExportGLTradeMIS' + Format(Today, 8, '<Year4><Month,2><Day,2>') + FORMAT(Time, 0, '<Hours24,2><Filler Character,0><Minutes,2><Seconds,2>') + '.xls';
        TempExcelBuf.CreateNewBook('Export GL Trade MIS');
        TempExcelBuf.WriteSheet('Export GL Trade MIS', CompanyName(), UserId());
        TempExcelBuf.CloseBook();
        TempExcelBuf.SetFriendlyFilename(g_FromFile);
        TempExcelBuf.OpenExcel();
    end;

    procedure SetFilter(var StartDate_p: Date; var EndDate_p: Date; var AccountNo_p: Code[20])
    begin
        StartDate := StartDate_p;
        EndDate := EndDate_p;
        if (StartDate_p <> 0D) and (EndDate_p = 0D) then
            Error('End Date must have a value');
        AccountNo := AccountNo_p;
    end;

    local procedure Excel_Header()
    begin
        CompanyInfo.get;
        GeneralLedgerSetup.Get();
        TempExcelBuf.Reset();
        TempExcelBuf.DeleteAll();

        // TempExcelBuf.NewRow();
        // TempExcelBuf.AddColumn('Journal Voucher', false, '', true, false, false, '', TempExcelBuf."Cell Type"::Text);
        // TempExcelBuf.AddColumn('Company Code', false, '', true, false, false, '', TempExcelBuf."Cell Type"::Text);
        // TempExcelBuf.AddColumn('Account Group', false, '', true, false, false, '', TempExcelBuf."Cell Type"::Text);
        // TempExcelBuf.AddColumn('Sub-Account', false, '', true, false, false, '', TempExcelBuf."Cell Type"::Text);
        // TempExcelBuf.AddColumn('Desk', false, '', true, false, false, '', TempExcelBuf."Cell Type"::Text);
        // TempExcelBuf.AddColumn('Posting Date', false, '', true, false, false, '', TempExcelBuf."Cell Type"::Text);

        // TempExcelBuf.AddColumn('Description', false, '', true, false, false, '', TempExcelBuf."Cell Type"::Text);
        // TempExcelBuf.AddColumn('Debit / Credit', false, '', true, false, false, '', TempExcelBuf."Cell Type"::Text);
        // TempExcelBuf.AddColumn('Posting Currency', false, '', true, false, false, '', TempExcelBuf."Cell Type"::Text);
        // TempExcelBuf.AddColumn('Posting Amount', false, '', true, false, false, '', TempExcelBuf."Cell Type"::Text);
        // TempExcelBuf.AddColumn('Company Currency', false, '', true, false, false, '', TempExcelBuf."Cell Type"::Text);

        // TempExcelBuf.AddColumn('Amount in Company Currency', false, '', true, false, false, '', TempExcelBuf."Cell Type"::Text);
        // TempExcelBuf.AddColumn('Reversal or IFRS Adjustment', false, '', true, false, false, '', TempExcelBuf."Cell Type"::Text);
        // TempExcelBuf.AddColumn('Voucher currency', false, '', true, false, false, '', TempExcelBuf."Cell Type"::Text);
        // TempExcelBuf.AddColumn('Amount in Voucher Currency', false, '', true, false, false, '', TempExcelBuf."Cell Type"::Text);
        // TempExcelBuf.AddColumn('User', false, '', true, false, false, '', TempExcelBuf."Cell Type"::Text);
        // TempExcelBuf.AddColumn('Broker Code', false, '', true, false, false, '', TempExcelBuf."Cell Type"::Text);

        // TempExcelBuf.AddColumn('Voucher Type', false, '', true, false, false, '', TempExcelBuf."Cell Type"::Text);
        // TempExcelBuf.AddColumn('Allocation Code', false, '', true, false, false, '', TempExcelBuf."Cell Type"::Text);
    end;

    local procedure Excel_Line()
    var
        DimensionSetEntry: Record "Dimension Set Entry";
        VoucherType: Text;
        CurrCode, SourceCurrencyCode : Code[10];
        AmountLCY, SourceOriginalAmount : Decimal;
    begin
        CheckExported();
        GLEntry.Reset();
        if (StartDate <> 0D) and (EndDate <> 0D) then
            GLEntry.SetFilter("Posting Date", '%1..%2', StartDate, EndDate);
        if AccountNo <> '' then
            GLEntry.SetRange("Document No.", AccountNo);
        GLEntry.SetRange("AS400 Document", false);
        if GLEntry.FindFirst() then begin
            repeat
                GLEntry.CalcFields("Shortcut Dimension 3 Code", "Shortcut Dimension 4 Code", "Shortcut Dimension 5 Code");

                GLAccountNo := '';
                VoucherType := '';
                if GLAccount1.get(GLEntry."G/L Account No.") then;
                if GLAccount.Get(GLEntry."G/L Account No.") then
                    GLAccountNo := GLAccount."No. 2";

                if CompanyInfo."IC Dimension Code" <> '' then begin
                    if DimensionSetEntry.Get(GLEntry."Dimension Set ID", CompanyInfo."IC Dimension Code") then begin
                        CustLedgerEntry.Reset();
                        CustLedgerEntry.SetRange("Document No.", GLEntry."Document No.");
                        if CustLedgerEntry.FindFirst() then begin
                            if CustomerPostinggroup.Get(CustLedgerEntry."Customer Posting Group") and (CustomerPostinggroup."Include AS 400 Account") and (GLEntry."G/L Account No." = CustomerPostinggroup."Receivables Account") then begin
                                if DimensionValue.Get(CompanyInfo."IC Dimension Code", DimensionSetEntry."Dimension Value Code") and (DimensionValue."AS 400 Account No." <> '') then
                                    GLAccountNo := DimensionValue."AS 400 Account No.";
                            end;
                        end;
                        IF DimensionSetEntry.Get(GLEntry."Dimension Set ID", CompanyInfo."IC Dimension Code") AND (GLEntry."Source Code" = 'EXCHRATADJ') THEN begin
                            DCustLedgerEntry.Reset();
                            DCustLedgerEntry.SetRange("Document No.", GLEntry."Document No.");
                            if DCustLedgerEntry.FindFirst() then begin
                                CustLedgerEntry.Reset();
                                CustLedgerEntry.SetRange(CustLedgerEntry."Entry No.", DCustLedgerEntry."Cust. Ledger Entry No.");
                                if CustLedgerEntry.FindFirst() then;
                                if CustomerPostinggroup.Get(CustLedgerEntry."Customer Posting Group") and (GLEntry."G/L Account No." = CustomerPostinggroup."Receivables Account") and (CustomerPostinggroup."Include AS 400 Account") then begin
                                    if DimensionValue.Get(CompanyInfo."IC Dimension Code", DimensionSetEntry."Dimension Value Code") and (DimensionValue."AS 400 Account No." <> '') then
                                        GLAccountNo := DimensionValue."AS 400 Account No.";
                                end;
                            end;
                        end;

                        VendorLedgerEntry.Reset();
                        VendorLedgerEntry.SetRange("Document No.", GLEntry."Document No.");
                        if VendorLedgerEntry.FindFirst() then begin
                            if VendorPostingGroup.Get(VendorLedgerEntry."Vendor Posting Group") and (VendorPostingGroup."Include AS 400 Account") and (GLEntry."G/L Account No." = VendorPostingGroup."Payables Account") then begin
                                if DimensionValue.Get(CompanyInfo."IC Dimension Code", DimensionSetEntry."Dimension Value Code") and (DimensionValue."AS 400 Account No." <> '') then
                                    GLAccountNo := DimensionValue."AS 400 Account No.";
                            end;
                        end;
                        IF DimensionSetEntry.Get(GLEntry."Dimension Set ID", CompanyInfo."IC Dimension Code") AND (GLEntry."Source Code" = 'EXCHRATADJ') THEN begin
                            DVendorLedgerEntry.Reset();
                            DVendorLedgerEntry.SetRange("Document No.", GLEntry."Document No.");
                            if DVendorLedgerEntry.FindFirst() then begin
                                VendorLedgerEntry.Reset();
                                VendorLedgerEntry.SetRange(VendorLedgerEntry."Entry No.", DVendorLedgerEntry."Vendor Ledger Entry No.");
                                if VendorLedgerEntry.FindFirst() then;
                                if VendorPostingGroup.Get(VendorLedgerEntry."Vendor Posting Group") and (GLEntry."G/L Account No." = VendorPostingGroup."Payables Account") and (VendorPostingGroup."Include AS 400 Account") then begin
                                    if DimensionValue.Get(CompanyInfo."IC Dimension Code", DimensionSetEntry."Dimension Value Code") and (DimensionValue."AS 400 Account No." <> '') then
                                        GLAccountNo := DimensionValue."AS 400 Account No.";
                                end;
                            end;
                        end;
                    end;
                end;


                if DimensionSetEntry.Get(GLEntry."Dimension Set ID", CompanyInfo."AP Dimension Code") then begin
                    VendorLedgerEntry.Reset();
                    VendorLedgerEntry.SetRange("Document No.", GLEntry."Document No.");
                    VendorLedgerEntry.SetRange("Vendor No.", GLEntry."Source No."); //240524
                    if VendorLedgerEntry.FindFirst() then begin
                        if VendorPostingGroup.Get(VendorLedgerEntry."Vendor Posting Group") and (VendorPostingGroup."Include AS 400 Account") and (GLEntry."G/L Account No." = VendorPostingGroup."Payables Account") then begin
                            if DimensionValue.Get(CompanyInfo."AP Dimension Code", DimensionSetEntry."Dimension Value Code") and (DimensionValue."AS 400 Account No." <> '') then
                                GLAccountNo := DimensionValue."AS 400 Account No.";
                        end;
                    end;
                    IF DimensionSetEntry.Get(GLEntry."Dimension Set ID", CompanyInfo."AP Dimension Code") AND (GLEntry."Source Code" = 'EXCHRATADJ') THEN begin
                        VendorPostingGroup.Reset();
                        VendorPostingGroup.SetRange("Payables Account", GLEntry."G/L Account No.");
                        VendorPostingGroup.SetRange("Include AS 400 Account", true);
                        IF VendorPostingGroup.findfirst then begin
                            if DimensionValue.Get(CompanyInfo."AP Dimension Code", DimensionSetEntry."Dimension Value Code") and (DimensionValue."AS 400 Account No." <> '') then
                                GLAccountNo := DimensionValue."AS 400 Account No.";
                        end;
                        //110424
                        IF DimensionSetEntry.Get(GLEntry."Dimension Set ID", CompanyInfo."AP Dimension Code") AND (GLEntry."Source Code" = 'PURCHAPPL') THEN begin
                            VendorPostingGroup.Reset();
                            VendorPostingGroup.SetRange("Payables Account", GLEntry."G/L Account No.");
                            VendorPostingGroup.SetRange("Include AS 400 Account", true);
                            IF VendorPostingGroup.findfirst then begin
                                if DimensionValue.Get(CompanyInfo."AP Dimension Code", DimensionSetEntry."Dimension Value Code") and (DimensionValue."AS 400 Account No." <> '') then
                                    GLAccountNo := DimensionValue."AS 400 Account No.";
                            end;
                        end;
                        //110424
                        //240524
                        VendorLedgerEntry.Reset();
                        VendorLedgerEntry.SetRange("Document No.", GLEntry."Document No.");
                        VendorLedgerEntry.SetRange("Vendor No.", GLEntry."Source No.");
                        if VendorLedgerEntry.FindFirst() then begin
                            if VendorPostingGroup.Get(VendorLedgerEntry."Vendor Posting Group") and (VendorPostingGroup."Include AS 400 Account") and (GLEntry."G/L Account No." = VendorPostingGroup."Payables Account") then begin
                                if DimensionValue.Get(CompanyInfo."AP Dimension Code", DimensionSetEntry."Dimension Value Code") and (DimensionValue."AS 400 Account No." <> '') then
                                    GLAccountNo := DimensionValue."AS 400 Account No.";
                            end;
                        end;
                        //240524
                    end;
                end;

                if DimensionSetEntry.Get(GLEntry."Dimension Set ID", CompanyInfo."AR Dimension Code") then begin
                    CustLedgerEntry.Reset();
                    CustLedgerEntry.SetRange("Document No.", GLEntry."Document No.");
                    if CustLedgerEntry.FindFirst() then begin
                        if CustomerPostinggroup.Get(CustLedgerEntry."Customer Posting Group") and (CustomerPostinggroup."Include AS 400 Account") and (GLEntry."G/L Account No." = CustomerPostinggroup."Receivables Account") then begin
                            if DimensionValue.Get(CompanyInfo."AR Dimension Code", DimensionSetEntry."Dimension Value Code") and (DimensionValue."AS 400 Account No." <> '') then
                                GLAccountNo := DimensionValue."AS 400 Account No.";
                        end;
                    end;
                    IF DimensionSetEntry.Get(GLEntry."Dimension Set ID", CompanyInfo."AR Dimension Code") AND (GLEntry."Source Code" = 'EXCHRATADJ') THEN begin
                        CustomerPostinggroup.Reset();
                        CustomerPostinggroup.SetRange("Receivables Account", GLEntry."G/L Account No.");
                        CustomerPostinggroup.SetRange("Include AS 400 Account", true);
                        IF CustomerPostinggroup.findfirst then begin
                            if DimensionValue.Get(CompanyInfo."AR Dimension Code", DimensionSetEntry."Dimension Value Code") and (DimensionValue."AS 400 Account No." <> '') then
                                GLAccountNo := DimensionValue."AS 400 Account No.";
                        end;

                    end;

                    //110424
                    IF DimensionSetEntry.Get(GLEntry."Dimension Set ID", CompanyInfo."AR Dimension Code") AND (GLEntry."Source Code" = 'SALESAPPL') THEN begin
                        CustomerPostinggroup.Reset();
                        CustomerPostinggroup.SetRange("Receivables Account", GLEntry."G/L Account No.");
                        CustomerPostinggroup.SetRange("Include AS 400 Account", true);
                        IF CustomerPostinggroup.findfirst then begin
                            if DimensionValue.Get(CompanyInfo."AR Dimension Code", DimensionSetEntry."Dimension Value Code") and (DimensionValue."AS 400 Account No." <> '') then
                                GLAccountNo := DimensionValue."AS 400 Account No.";
                        end;
                    end;
                    //110424
                end;
                if GLAccountNo = '' then
                    GLAccountNo := GLEntry."G/L Account No.";

                GeneralLedgerSetup.get;
                CompanyInfo.get;

                TempExcelBuf.NewRow();
                //SAG-VK
                // TempExcelBuf.AddColumn(GLEntry."Document No.", false, '', false, false, false, '', TempExcelBuf."Cell Type"::Text);
                if GLEntry."AS400 Reference No." <> '' then
                    TempExcelBuf.AddColumn(GLEntry."AS400 Reference No.", false, '', false, false, false, '', TempExcelBuf."Cell Type"::Text)
                else
                    TempExcelBuf.AddColumn(CustomCode.GetAs400RefNo(GLEntry), false, '', false, false, false, '', TempExcelBuf."Cell Type"::Text);

                //SAG-VK
                TempExcelBuf.AddColumn(CompanyInfo."Company Code", false, '', false, false, false, '', TempExcelBuf."Cell Type"::Text);
                TempExcelBuf.AddColumn(CopyStr(GLAccountNo, 1, 3), false, '', false, false, false, '', TempExcelBuf."Cell Type"::Text);
                TempExcelBuf.AddColumn(CopyStr(GLAccountNo, StrLen(GLAccountNo) - 4, 5), false, '', false, false, false, '', TempExcelBuf."Cell Type"::Text);
                IF GLAccount1."Income/Balance" = GLAccount."Income/Balance"::"Balance Sheet" then
                    TempExcelBuf.AddColumn('', false, '', false, false, false, '', TempExcelBuf."Cell Type"::Text)
                else
                    TempExcelBuf.AddColumn(GLEntry."Global Dimension 1 Code", false, '', false, false, false, '', TempExcelBuf."Cell Type"::Text);
                TempExcelBuf.AddColumn(FORMAT(GLEntry."Posting Date", 0, '<Day,2><Month,2><Year4>'), false, '', false, false, false, '', TempExcelBuf."Cell Type"::Text);

                TempExcelBuf.AddColumn(GLEntry.Description, false, '', false, false, false, '', TempExcelBuf."Cell Type"::Text);
                // if GLEntry."Debit Amount" <> 0 then
                if GLEntry.Amount >= 0 then
                    TempExcelBuf.AddColumn('D', false, '', false, false, false, '', TempExcelBuf."Cell Type"::Number)
                else
                    TempExcelBuf.AddColumn('C', false, '', false, false, false, '', TempExcelBuf."Cell Type"::Text);

                //CHECK REVALUATION OR GST
                CLEAR(Breval);
                Clear(BGST);
                IF GLAccount1."Income/Balance" = GLAccount."Income/Balance"::"Balance Sheet" then begin
                    if GLEntry."Source Type" = GLEntry."Source Type"::Vendor Then begin
                        DVendorLedgerEntry.Reset();
                        DVendorLedgerEntry.SetRange("Document No.", GLEntry."Document No.");
                        DVendorLedgerEntry.SetFilter(DVendorLedgerEntry."Entry Type", '3|4|5|6|11');
                        DVendorLedgerEntry.SetRange(DVendorLedgerEntry."Amount (LCY)", GLEntry.Amount);
                        if DVendorLedgerEntry.FindFirst() then begin
                            VendorLedgerEntry.Reset();
                            VendorLedgerEntry.SetRange(VendorLedgerEntry."Entry No.", DVendorLedgerEntry."Vendor Ledger Entry No.");
                            if VendorLedgerEntry.FindFirst() then;
                            if VendorPostingGroup.Get(VendorLedgerEntry."Vendor Posting Group") and (GLEntry."G/L Account No." = VendorPostingGroup."Payables Account") then begin
                                Breval := true;
                            end;
                        end
                        else begin
                            Clear(decTotalVLE);
                            DVendorLedgerEntry.Reset();
                            DVendorLedgerEntry.SetRange("Document No.", GLEntry."Document No.");
                            DVendorLedgerEntry.SetFilter(DVendorLedgerEntry."Entry Type", '3|4|5|6|11');
                            DVendorLedgerEntry.SetRange(DVendorLedgerEntry.Amount, 0);
                            IF GLEntry.Amount > 0 then
                                DVendorLedgerEntry.Setfilter(DVendorLedgerEntry."Amount (LCY)", '>0')
                            else
                                DVendorLedgerEntry.Setfilter(DVendorLedgerEntry."Amount (LCY)", '<0');
                            if DVendorLedgerEntry.FindFirst() then begin
                                repeat
                                    decTotalVLE += DVendorLedgerEntry."Amount (LCY)";
                                Until DVendorLedgerEntry.Next = 0;
                                VendorLedgerEntry.Reset();
                                VendorLedgerEntry.SetRange(VendorLedgerEntry."Entry No.", DVendorLedgerEntry."Vendor Ledger Entry No.");
                                if VendorLedgerEntry.FindFirst() then;
                                if VendorPostingGroup.Get(VendorLedgerEntry."Vendor Posting Group") and (GLEntry."G/L Account No." = VendorPostingGroup."Payables Account") and (decTotalVLE = GLEntry.Amount) then begin
                                    Breval := true;
                                end;
                            end;
                        End;
                        VatposSetup.Reset();
                        VatposSetup.SetRange(VatposSetup."Purchase VAT Account", GLAccount1."No.");
                        IF VatposSetup.FindFirst() THEN
                            BGST := true;
                    End;
                ENd;
                IF GLAccount1."Income/Balance" = GLAccount."Income/Balance"::"Balance Sheet" then begin
                    if GLEntry."Source Type" = GLEntry."Source Type"::Customer Then begin
                        DCustLedgerEntry.Reset();
                        DCustLedgerEntry.SetRange("Document No.", GLEntry."Document No.");
                        DCustLedgerEntry.SetFilter(DCustLedgerEntry."Entry Type", '3|4|5|6|11');
                        DCustLedgerEntry.SetRange(DCustLedgerEntry."Amount (LCY)", GLEntry.Amount);
                        if DCustLedgerEntry.FindFirst() then begin
                            CustLedgerEntry.Reset();
                            CustLedgerEntry.SetRange(CustLedgerEntry."Entry No.", DCustLedgerEntry."Cust. Ledger Entry No.");
                            if CustLedgerEntry.FindFirst() then;
                            if CustomerPostinggroup.Get(CustLedgerEntry."Customer Posting Group") and (GLEntry."G/L Account No." = CustomerPostinggroup."Receivables Account") then begin
                                Breval := true;
                            end;
                        end else begin
                            Clear(decTotalCLE);
                            DCustLedgerEntry.Reset();
                            DCustLedgerEntry.SetRange("Document No.", GLEntry."Document No.");
                            DCustLedgerEntry.SetFilter(DCustLedgerEntry."Entry Type", '3|4|5|6|11');
                            DCustLedgerEntry.SetRange(DCustLedgerEntry.Amount, 0);
                            IF GLEntry.Amount > 0 then
                                DCustLedgerEntry.Setfilter(DCustLedgerEntry."Amount (LCY)", '>0')
                            else
                                DCustLedgerEntry.Setfilter(DCustLedgerEntry."Amount (LCY)", '<0');
                            if DCustLedgerEntry.FindFirst() then begin
                                repeat
                                    decTotalCLE += DCustLedgerEntry."Amount (LCY)";
                                Until DCustLedgerEntry.Next = 0;
                                CustLedgerEntry.Reset();
                                CustLedgerEntry.SetRange(CustLedgerEntry."Entry No.", DCustLedgerEntry."Cust. Ledger Entry No.");
                                if CustLedgerEntry.FindFirst() then;
                                if CustomerPostinggroup.Get(CustLedgerEntry."Customer Posting Group") and (GLEntry."G/L Account No." = CustomerPostinggroup."Receivables Account") and (decTotalCLE = GLEntry.Amount) then begin
                                    Breval := true;
                                end;
                            end;
                        end;


                        VatposSetup.Reset();
                        VatposSetup.SetRange(VatposSetup."Sales VAT Account", GLAccount1."No.");
                        IF VatposSetup.FindFirst() THEN
                            BGST := true;
                    end;
                end;
                Clear(CurrCode);
                Clear(AmountLCY);
                Clear(SourceCurrencyCode);
                Clear(SourceOriginalAmount);
                GetAmount(SourceCurrencyCode, SourceOriginalAmount, CurrCode, AmountLCY);
                TempExcelBuf.AddColumn(SourceCurrencyCode, false, '', false, false, false, '', TempExcelBuf."Cell Type"::Text);
                TempExcelBuf.AddColumn(ABS(SourceOriginalAmount), false, '', false, false, false, '', TempExcelBuf."Cell Type"::Number);
                TempExcelBuf.AddColumn(CurrCode, false, '', false, false, false, '', TempExcelBuf."Cell Type"::Text);
                if CurrCode <> '' then
                    TempExcelBuf.AddColumn(ABS(AmountLCY), false, '', false, false, false, '', TempExcelBuf."Cell Type"::Number)
                else
                    TempExcelBuf.AddColumn('', false, '', false, false, false, '', TempExcelBuf."Cell Type"::Number);
                // SG - VK 03052025 code commented
                // //CHECK REVALUATION OR GST
                // //if DimensionSetEntry.Get(GLEntry."Dimension Set ID", CompanyInfo."Cost Center Dimension Code") then begin
                // //VK
                // //SG-VK 03052025 code commented
                // // IF ((GLEntry."Source Code" = 'EXCHRATADJ') AND (GLAccount1."Income/Balance" = GLAccount."Income/Balance"::"Income Statement"))
                // // OR ((GLEntry."Source Code" = 'SALESAPPL') AND (GLAccount1."Income/Balance" = GLAccount."Income/Balance"::"Income Statement"))
                // // OR ((GLEntry."Source Code" = 'PURCHAPPL') AND (GLAccount1."Income/Balance" = GLAccount."Income/Balance"::"Income Statement")) THEN begin                  
                // //     TempExcelBuf.AddColumn(GeneralLedgerSetup."LCY Code", false, '', false, false, false, '', TempExcelBuf."Cell Type"::Text);
                // //     TempExcelBuf.AddColumn(ABS(GLEntry.Amount), false, '', false, false, false, '', TempExcelBuf."Cell Type"::Number);
                // //     TempExcelBuf.AddColumn('', false, '', false, false, false, '', TempExcelBuf."Cell Type"::Text);
                // //     TempExcelBuf.AddColumn('', false, '', false, false, false, '', TempExcelBuf."Cell Type"::Number);
                // // END ELSE
                // //     IF ((GLEntry."Source Code" = 'EXCHRATADJ') AND (GLAccount1."Income/Balance" = GLAccount."Income/Balance"::"Balance Sheet"))
                // //        OR ((GLEntry."Source Code" = 'SALESAPPL') AND (GLAccount1."Income/Balance" = GLAccount."Income/Balance"::"Balance Sheet"))
                // //        OR ((GLEntry."Source Code" = 'PURCHAPPL') AND (GLAccount1."Income/Balance" = GLAccount."Income/Balance"::"Balance Sheet")) THEN begin
                // IF GLEntry."Source Code" In ['EXCHRATADJ', 'SALESAPPL', 'PURCHAPPL'] THEN begin
                //     TempExcelBuf.AddColumn(GLEntry."Soruce Currency Code", false, '', false, false, false, '', TempExcelBuf."Cell Type"::Text);
                //     TempExcelBuf.AddColumn(ABS(GLEntry."Soruce Original Amount"), false, '', false, false, false, '', TempExcelBuf."Cell Type"::Number);
                //     TempExcelBuf.AddColumn(GeneralLedgerSetup."LCY Code", false, '', false, false, false, '', TempExcelBuf."Cell Type"::Text);
                //     TempExcelBuf.AddColumn(ABS(GLEntry.Amount), false, '', false, false, false, '', TempExcelBuf."Cell Type"::Number);
                // END
                // ELSE BEGIN
                //     IF (GLAccount1."Income/Balance" = GLAccount."Income/Balance"::"Income Statement") OR (Breval) OR (BGST) then begin
                //         //SG-VK 28082024
                //         // if GLEntry."Realized Entry" then begin
                //         //     //SG-VK 28082024
                //         //     TempExcelBuf.AddColumn('', false, '', false, false, false, '', TempExcelBuf."Cell Type"::Text);
                //         //     TempExcelBuf.AddColumn('', false, '', false, false, false, '', TempExcelBuf."Cell Type"::Number);
                //         //     TempExcelBuf.AddColumn(GeneralLedgerSetup."LCY Code", false, '', false, false, false, '', TempExcelBuf."Cell Type"::Text);
                //         //     TempExcelBuf.AddColumn(ABS(GLEntry.Amount), false, '', false, false, false, '', TempExcelBuf."Cell Type"::Number);
                //         // end else begin
                //         //SG-VK 28082024
                //         TempExcelBuf.AddColumn(GeneralLedgerSetup."LCY Code", false, '', false, false, false, '', TempExcelBuf."Cell Type"::Text);
                //         TempExcelBuf.AddColumn(ABS(GLEntry.Amount), false, '', false, false, false, '', TempExcelBuf."Cell Type"::Number);
                //         TempExcelBuf.AddColumn('', false, '', false, false, false, '', TempExcelBuf."Cell Type"::Text);
                //         TempExcelBuf.AddColumn('', false, '', false, false, false, '', TempExcelBuf."Cell Type"::Number);
                //         // end;
                //////////     //     end else begin
                //         //110424-
                //         Clear(BSLCY);
                //         Clear(AppC);
                //         Clear(AppV);
                //         CustomerPostinggroup.RESET();
                //         CustomerPostinggroup.SETRANGE("Receivables Account", GLEntry."G/L Account No.");
                //         IF CustomerPostinggroup.FindFirst() THEN
                //             BSLCY := true;
                //         VendorPostingGroup.RESET();
                //         VendorPostingGroup.SETRANGE("Payables Account", GLEntry."G/L Account No.");
                //         IF VendorPostingGroup.FindFirst() THEN
                //             BSLCY := true;
                //         BankPostingGroup.RESET();
                //         BankPostingGroup.SETRANGE("G/L Account No.", GLEntry."G/L Account No.");
                //         IF BankPostingGroup.FindFirst() THEN
                //             BSLCY := true;
                //         //110424+

                //         IF BSLCY then BEGIN
                //             TempExcelBuf.AddColumn(GLEntry."Soruce Currency Code", false, '', false, false, false, '', TempExcelBuf."Cell Type"::Text);
                //             TempExcelBuf.AddColumn(ABS(GLEntry."Soruce Original Amount"), false, '', false, false, false, '', TempExcelBuf."Cell Type"::Number);
                //             TempExcelBuf.AddColumn(GeneralLedgerSetup."LCY Code", false, '', false, false, false, '', TempExcelBuf."Cell Type"::Text);
                //             TempExcelBuf.AddColumn(ABS(GLEntry.Amount), false, '', false, false, false, '', TempExcelBuf."Cell Type"::Number);
                //             //end;
                //             //110424+
                //         END ELSE begin
                //             TempExcelBuf.AddColumn(GeneralLedgerSetup."LCY Code", false, '', false, false, false, '', TempExcelBuf."Cell Type"::Text);
                //             TempExcelBuf.AddColumn(ABS(GLEntry.Amount), false, '', false, false, false, '', TempExcelBuf."Cell Type"::Number);
                //             TempExcelBuf.AddColumn('', false, '', false, false, false, '', TempExcelBuf."Cell Type"::Text);
                //             TempExcelBuf.AddColumn('', false, '', false, false, false, '', TempExcelBuf."Cell Type"::Number);
                //         end;
                //         //110424+
                //     end;
                // END;
                //SG-VK 03052025 code commented
                TempExcelBuf.AddColumn('', false, '', false, false, false, '', TempExcelBuf."Cell Type"::Text);//Reversal or IFRS Adjustment
                TempExcelBuf.AddColumn('', false, '', false, false, false, '', TempExcelBuf."Cell Type"::Text);//Voucher currency
                TempExcelBuf.AddColumn('', false, '', false, false, false, '', TempExcelBuf."Cell Type"::Text);//Amount in Voucher Currency
                TempExcelBuf.AddColumn(CompanyInfo."Upload GL Trade USer", false, '', false, false, false, '', TempExcelBuf."Cell Type"::Text);
                //Vk Comment
                // IF GLAccount1."Income/Balance" = GLAccount."Income/Balance"::"Balance Sheet" then
                //     TempExcelBuf.AddColumn('', false, '', false, false, false, '', TempExcelBuf."Cell Type"::Text)
                // else
                //Vk Comment
                //TempExcelBuf.AddColumn(GLEntry."Shortcut Dimension 3 Code", false, '', false, false, false, '', TempExcelBuf."Cell Type"::Text);//Broker Code
                TempExcelBuf.AddColumn(GLEntry."Shortcut Dimension 4 Code", false, '', false, false, false, '', TempExcelBuf."Cell Type"::Text);//Broker Code
                IF (GLEntry."Source Code" = 'EXCHRATADJ') then
                    VoucherType := 'REEST'
                else
                    VoucherType := 'BC';
                TempExcelBuf.AddColumn(VoucherType, false, '', false, false, false, '', TempExcelBuf."Cell Type"::Text);//Voucher Type
                TempExcelBuf.AddColumn('', false, '', false, false, false, '', TempExcelBuf."Cell Type"::Text);//Allocation Code
                GLEntry."Exported Date" := WorkDate();
                GLEntry."Exported to AS400" := true;
                GLEntry."Exported to AS400 By" := UserId;
                GLEntry.Modify();
            until GLEntry.Next() = 0;
        end;
    end;


    local procedure CheckExported();
    begin
        GLEntry.Reset();
        if (StartDate <> 0D) and (EndDate <> 0D) then
            GLEntry.SetFilter("Posting Date", '%1..%2', StartDate, EndDate);
        if AccountNo <> '' then
            GLEntry.SetRange("Document No.", AccountNo);
        GLEntry.SetRange("Exported to AS400", true);
        if GLEntry.FindFirst() then
            IF not Confirm(Text0001) then
                exit;
    end;

    procedure GetAmount(var pSourceCurrencyCode: Code[10]; var pSourceOriginalAmount: Decimal; var pCurrCode: Code[10]; var pAmountLCY: Decimal)
    begin
        IF (GLEntry."Source Code" In ['EXCHRATADJ']) and (GLAccount1."Income/Balance" = GLAccount."Income/Balance"::"Income Statement") THEN begin
            if GLEntry."Soruce Currency Code" = '' then begin
                pSourceCurrencyCode := GeneralLedgerSetup."LCY Code";
                pSourceOriginalAmount := GLEntry.Amount;// "Soruce Original Amount"; 
            end else begin
                if GLEntry."Soruce Currency Code" <> GeneralLedgerSetup."LCY Code" then begin
                    pSourceCurrencyCode := GLEntry."Soruce Currency Code";
                    pSourceOriginalAmount := ABS(GLEntry."Source Currency Amount");
                end else begin
                    pSourceCurrencyCode := GLEntry."Soruce Currency Code";
                    pSourceOriginalAmount := ABS(GLEntry."Soruce Original Amount");//"Source Currency Amount";;
                end;
            end;
            pCurrCode := GeneralLedgerSetup."LCY Code";
            pAmountLCY := GLEntry.Amount;
            exit;
        end;
        IF not (GLEntry."Source Code" In ['EXCHRATADJ']) and (GLAccount1."Income/Balance" = GLAccount."Income/Balance"::"Income Statement") THEN begin
            pSourceCurrencyCode := GeneralLedgerSetup."LCY Code";
            pSourceOriginalAmount := GLEntry.Amount;
            exit;
        END;
        if GLAccount1."Income/Balance" = GLAccount."Income/Balance"::"Balance Sheet" then begin
            Clear(BSLCY);
            Clear(AppC);
            Clear(AppV);
            CustomerPostinggroup.RESET();
            CustomerPostinggroup.SETRANGE("Receivables Account", GLEntry."G/L Account No.");
            IF CustomerPostinggroup.FindFirst() THEN
                BSLCY := true;
            VendorPostingGroup.RESET();
            VendorPostingGroup.SETRANGE("Payables Account", GLEntry."G/L Account No.");
            IF VendorPostingGroup.FindFirst() THEN
                BSLCY := true;
            BankPostingGroup.RESET();
            BankPostingGroup.SETRANGE("G/L Account No.", GLEntry."G/L Account No.");
            IF BankPostingGroup.FindFirst() THEN
                BSLCY := true;
            //110424+

            IF BSLCY then BEGIN
                if GLEntry."Soruce Currency Code" = '' then begin
                    pSourceCurrencyCode := GeneralLedgerSetup."LCY Code";
                    pSourceOriginalAmount := GLEntry.Amount;// "Soruce Original Amount"; 
                end else begin
                    if GLEntry."Soruce Currency Code" <> GeneralLedgerSetup."LCY Code" then begin
                        pSourceCurrencyCode := GLEntry."Soruce Currency Code";
                        pSourceOriginalAmount := ABS(GLEntry."Source Currency Amount");
                    end else begin
                        pSourceCurrencyCode := GLEntry."Soruce Currency Code";
                        pSourceOriginalAmount := ABS(GLEntry."Soruce Original Amount"); //"Source Currency Amount"
                    end;
                end;
                pCurrCode := GeneralLedgerSetup."LCY Code";
                pAmountLCY := GLEntry.Amount;
            end else begin
                pSourceCurrencyCode := GeneralLedgerSetup."LCY Code";
                pSourceOriginalAmount := GLEntry.Amount;
            end;
            exit;
        end;
    end;

    var
        TempExcelBuf: Record "Excel Buffer" temporary;
        GLAccount: Record "G/L Account";
        GLAccount1: Record "G/L Account";
        GLAccountNo: code[20];
        g_FromFile: text;
        CompanyInfo: Record "Company Information";
        CustomerPostinggroup: Record "Customer Posting Group";
        VendorPostingGroup: Record "Vendor Posting Group";
        BankPostingGroup: Record "Bank Account Posting Group";
        BSLCY: Boolean;
        GLEntry: Record "G/L Entry";
        GeneralLedgerSetup: Record "General Ledger Setup";
        StartDate: Date;
        EndDate: Date;
        AccountNo: Code[20];
        CustLedgerEntry: Record "Cust. Ledger Entry";
        VendorLedgerEntry: Record "Vendor Ledger Entry";
        DimensionValue: Record "Dimension Value";
        DVendorLedgerEntry: Record "Detailed Vendor Ledg. Entry";
        DCustLedgerEntry: Record "Detailed Cust. Ledg. Entry";
        Breval: Boolean;
        BGST: Boolean;
        VatposSetup: Record "VAT Posting Setup";
        decTotalVLE: Decimal;
        decTotalCLE: Decimal;
        Text0001: Label 'Some entries are already exported do you want to continue?';
        AppC: Boolean;
        AppV: Boolean;
        CustomCode: Codeunit "Custom Code";

}