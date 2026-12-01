report 50001 "Debit Note(No GST)"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    DefaultLayout = RDLC;
    RDLCLayout = './Report/Layout/SalesReportTradAsia.rdl';

    dataset
    {
        dataitem("Sales Invoice Header"; "Sales Invoice Header")
        {
            RequestFilterFields = "No.";
            column(No; "No.") { }
            column(CompanyInfoCity; CompanyInfo.City) { }
            column(CompanyInfoBankName; CompanyInfo."Bank Name") { }
            column(CompanyInfoPic; CompanyInfo.Picture) { }
            //column(CompanyInfo; CompanyInfo."Brand Color Code") { }
            column(CompanyInfoSwiftCode; CompanyInfo."SWIFT Code") { }
            column(Currency_Code; "Currency Code") { }
            column(CompanyNameCaption; CompanyNameCaption) { }
            column(CompanyInfoBankAcc; CompanyInfo."Bank Account No.") { }
            column(Posting_Date; Format("Posting Date", 0, '<Closing><Day> <Month Text> <Year4>')) { }
            column(RegistrationNoCaption; RegistrationNoCaption) { }
            column(remittanceCaption; Strsubstno(remittanceCaption, currencycode)) { }
            column(PaytoCaption; PaytoCaption) { }
            column(swiftaddrCaption; swiftaddrCaption) { }
            column(bankaddrCaption; bankaddrCaption) { }
            column(favouringCaption; favouringCaption) { }
            column(BeneficiaryCaption; BeneficiaryCaption) { }
            column(AddrCaption; AddrCaption) { }
            column(amountCaption; amountCaption) { }
            column(cloud9caption; cloud9caption) { }
            column(totalCaption; totalCaption) { }
            column(dateCaption; dateCaption) { }
            column(debitnoteCaption; debitnoteCaption) { }
            column(managementCaption; managementCaption) { }
            column(TelephoneCaption; TelephoneCaption) { }
            //column(IntercoCaption; IntercoCaption) { }
            column(currencysymbol; currencysymbol) { }
            column(currencycode; currencycode) { }
            column(CompanyAddr1; CompanyAddr[1]) { }
            column(CompanyAddr2; CompanyAddr[2]) { }
            column(CompanyAddr3; CompanyAddr[3]) { }
            column(CompanyAddr4; CompanyAddr[4]) { }
            column(CompanyAddr5; CompanyAddr[5]) { }
            column(CompanyAddr6; CompanyAddr[6]) { }
            column(CompanyAddr7; CompanyAddr[7]) { }
            column(CompanyAddr8; CompanyAddr[8]) { }
            column(CompanyAddr9; CompanyAddr[9]) { }
            column(CompanyAddr10; CompanyAddr[10]) { }
            // column(BillToAddr1; BillToAddr[1]) { }
            // column(BillToAddr2; BillToAddr[2]) { }
            // column(BillToAddr3; BillToAddr[3]) { }
            // column(BillToAddr4; BillToAddr[4]) { }
            // //column(BillToAddr5; BillToAddr[5]) { }
            //column(BillToAddr5; BillToAddr[5]) { }
            // column(BillToAddr6; BillToAddr[6]) { }
            // column(BillToAddr7; BillToAddr[7]) { }
            // column(BillToAddr8; BillToAddr[8]) { }
            // START PR 26/06/2025
            column(SellToAddr1; "Sell-to Customer Name") { }
            column(SellToAddr2; "Sell-to Address") { }
            column(SellToAddr3; "Sell-to Address 2") { }
            column(SellToAddr4; "Sell-to City") { }
            column(SellToAddr5; "Sell-to Post Code") { }
            // END PR 26/06/2025
            // column(SellToAddr1; SellToAddr[1]) { }
            // column(SellToAddr2; SellToAddr[2]) { }
            // column(SellToAddr3; SellToAddr[3]) { }
            // column(SellToAddr4; SellToAddr[4]) { }
            // column(SellToAddr5; SellToAddr[5]) { }
            // column(SellToAddr6; SellToAddr[6]) { }
            // column(SellToAddr7; SellToAddr[7]) { }
            // column(SellToAddr8; SellToAddr[8]) { }
            //column(Bill_to_Contact; "Bill-to Contact") { }
            column(BankName; BankName) { }
            column(Bankcity; Bankcity) { }
            column(BankAccNo; BankAccNo) { }
            column(BankAddr; BankAddr) { }
            column(SwiftCode; SwiftCode) { }
            column(ShowRegNo; SalesSetup."Show GST Reg No.") { }
            dataitem("Sales Invoice Line"; "Sales Invoice Line")
            {
                DataItemLink = "Document No." = field("No.");
                DataItemLinkReference = "Sales Invoice Header";
                // DataItemTableView = where(type = filter(<> " "));
                column(Description; Description) { }
                column(Document_No_; "Document No.") { }
                column(Order_No_; "Order No.") { }
                column(Line_No_; "Line No.") { }
                column(No_; "No.") { }
                column(Line_Amount; "Line Amount") { }
                column(Amount; Amount) { }
                column(Amount_Including_VAT; "Amount Including VAT") { }
                column(Total; Total) { }
                // dataitem("Option Lookup Buffer";"Option Lookup Buffer")
                // {
                //     Co
                // }

                trigger OnPreDataItem()
                begin

                end;

                trigger OnAfterGetRecord()
                begin
                    Clear(Total);
                    SIL.Reset();
                    SIL.SetRange("Document No.", SIH."No.");
                    SIL.SetRange("Document No.", "Sales Invoice Line"."Document No.");
                    if SIL.FindSet() then begin
                        SIL.CalcSums("Line Amount", "Amount Including VAT");
                    end;
                    Total := SIL."Amount Including VAT";
                end;

                trigger OnPostDataItem()
                begin

                end;
            }
            trigger OnPreDataItem()
            begin

            end;

            trigger OnAfterGetRecord()
            begin
                Clear(CompanyAddr);
                CompanyAddr[1] := CompanyInfo.Name;
                CompanyAddr[2] := CompanyInfo.Address;
                CompanyAddr[3] := CompanyInfo."Phone No.";
                CompanyAddr[4] := CompanyInfo."Fax No.";
                CompanyAddr[5] := CompanyInfo."E-Mail";
                CompanyAddr[6] := CompanyInfo."Home Page";
                CompanyAddr[7] := RegistrationNoCaption;
                CompanyAddr[8] := CompanyInfo."Registration No.";
                CompanyAddr[9] := CompanyInfo.City + ' ' + CompanyInfo."Post Code";
                CompanyAddr[10] := CompanyInfo."Address 2";
                // Clear(BillToAddr);
                // formataddr.SalesInvBillTo(BillToAddr, "Sales Invoice Header");
                // CompressArray(BillToAddr);
                // clear(SellToAddr);
                // formataddr.SalesInvSellTo(SellToAddr, "Sales Invoice Header");
                // // CompressArray(SellToAddr);
                Clear(currencycode);
                if "Currency Code" = '' then begin
                    currencycode := GLsetup."LCY Code";
                    currencysymbol := GLsetup."Local Currency Symbol";
                end
                else begin
                    currencycode := "Currency Code";
                    currencyrecord.get(currencycode);
                    currencysymbol := currencyrecord.GetCurrencySymbol();
                end;
                // if "Currency Code" <> '' then begin
                //     CurrencyRec.get("Currency Code");
                //     if CurrencyRec."Bank Account" <> '' then begin
                //         BankAccount.get(CurrencyRec."Bank Account");
                //         BankName := BankAccount.Name;
                //         Bankcity := BankAccount.City;
                //         SwiftCode := BankAccount."SWIFT Code";
                //         BankAccNo := BankAccount."Bank Account No.";
                //         BankAddr := BankAccount.Address;
                //     end else begin
                //         BankAccount.get(SalesSetup."Blank Currency");
                //         BankName := BankAccount.Name;
                //         Bankcity := BankAccount.City;
                //         SwiftCode := BankAccount."SWIFT Code";
                //         BankAccNo := BankAccount."Bank Account No.";
                //         BankAddr := BankAccount.Address;
                //     end;
                // end else begin
                //     CurrencyRec.get(currencycode);
                //     if CurrencyRec."Bank Account" <> '' then begin
                //         BankAccount.get(CurrencyRec."Bank Account");
                //         BankName := BankAccount.Name;
                //         Bankcity := BankAccount.City;
                //         SwiftCode := BankAccount."SWIFT Code";
                //         BankAccNo := BankAccount."Bank Account No.";
                //         BankAddr := BankAccount.Address;
                //     end;
                // end;

                // if "Currency Code" <> '' then begin
                //     CurrencyRec.get("Currency Code");
                //     if CurrencyRec."Bank Account" <> '' then begin
                //         BankAccount.get(CurrencyRec."Bank Account");
                //         BankName := BankAccount.Name;
                //         Bankcity := BankAccount.City;
                //         SwiftCode := BankAccount."SWIFT Code";
                //         BankAccNo := BankAccount."Bank Account No.";
                //         BankAddr := BankAccount.Address;
                //     end
                // end else begin
                //     BankAccount.get(SalesSetup."Blank Currency");
                //     BankName := BankAccount.Name;
                //     Bankcity := BankAccount.City;
                //     SwiftCode := BankAccount."SWIFT Code";
                //     BankAccNo := BankAccount."Bank Account No.";
                //     BankAddr := BankAccount.Address;
                // end;
            end;
        }
    }

    requestpage
    {
        layout
        {
            area(Content)
            {
                group(GroupName)
                {
                    Caption = 'GroupName';
                    // field(Name; SourceExpression)
                    // {
                    //     ApplicationArea = All;

                    // }
                }
            }
        }

        actions
        {
            area(processing)
            {
                action(ActionName)
                {
                    ApplicationArea = All;
                    Caption = 'ActionName';

                }
            }
        }
    }
    trigger OnPreReport()
    begin
        CompanyInfo.Get();
        CompanyInfo.CalcFields(Picture);
        GLsetup.Get();
        SalesSetup.Get();
    end;

    trigger OnInitReport()
    begin

    end;

    trigger OnPostReport()
    begin

    end;

    var
        myInt: Integer;
        Total: Decimal;
        CompanyInfo: Record "Company Information";
        SIH: Record "Sales Invoice Header";
        SIL: Record "Sales Invoice Line";
        //BillToAddr: array[8] of Text;
        SellToAddr: array[8] of Text;
        DeliverToAddr: array[8] of Text;
        CompanyAddr: array[10] of Text;
        RegistrationNoCaption: Label 'GST registration number';
        formataddr: Codeunit "Format Address";
        currencycode: Code[20];
        currencyrecord: Record Currency;
        currencysymbol: Text;
        GLsetup: Record "General Ledger Setup";
        remittanceCaption: Label '%1 Remittance Details:';
        PaytoCaption: Label 'Pay To:';
        swiftaddrCaption: Label 'SWIFT ADDRESS:';
        bankaddrCaption: Label 'Bank Address:';
        favouringCaption: Label 'Favouring:Account Number';
        BeneficiaryCaption: Label 'Beneficiary Name:';
        AddrCaption: Label 'Address:';
        cloud9caption: Label 'Cloud 9 (Nov 2022 - July 2023)';
        amountCaption: Label 'Amount';
        totalCaption: Label 'Total';
        dateCaption: Label 'Date:';
        debitnoteCaption: Label 'Debit Note No.';
        managementCaption: Label 'Management';
        TelephoneCaption: Label 'Tel:';
        //IntercoCaption: Label 'Interco:';
        DescriptionLbl: Label 'Description';
        CompanyNameCaption: Label 'TRADITION ASIA PACIFIC (PTE.) LTD.';
        BankAccount: Record "Bank Account";
        CurrencyRec: Record Currency;
        BankName: Text[100];
        Bankcity: Text[30];
        BankAccNo: Text[30];
        BankBranchNo: Text[20];
        SwiftCode: Code[20];
        BankAddr: Text[100];
        SalesSetup: Record "Sales & Receivables Setup";
}