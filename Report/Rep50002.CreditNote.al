report 50002 "Credit Note(No GST)"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    DefaultLayout = RDLC;
    RDLCLayout = './Report/Layout/CreditNote(No_GST).rdl';

    dataset
    {
        dataitem("Sales Cr.Memo Header"; "Sales Cr.Memo Header")
        {
            column(No; "No.") { }
            column(CompanyInfoBankName; CompanyInfo."Bank Name") { }
            column(CompanyInfoCreditTerms; CompanyInfo."Credit Terms") { }
            column(CompanyInfoPic; CompanyInfo.Picture) { }
            //column(CompanyInfo; CompanyInfo."Brand Color Code") { }
            column(CompanyInfoSwiftCode; CompanyInfo."SWIFT Code") { }
            column(Currency_Code; "Currency Code") { }
            column(CompanyInfoBankAcc; CompanyInfo."Bank Account No.") { }
            column(CompanyInfoCity; CompanyInfo.City) { }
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
            column(IntercoCaption; IntercoCaption) { }
            column(AttenCaption; AttenCaption) { }
            column(CreditTermsCaption; CreditTermsCaption) { }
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
            column(BillToAddr1; BillToAddr[1]) { }
            column(BillToAddr2; BillToAddr[2]) { }
            column(BillToAddr3; BillToAddr[3]) { }
            column(BillToAddr4; BillToAddr[4]) { }
            //column(BillToAddr5; BillToAddr[5]) { }
            column(BillToAddr5; BillToAddr[5]) { }
            column(BillToAddr6; BillToAddr[6]) { }
            column(BillToAddr7; BillToAddr[7]) { }
            column(BillToAddr8; BillToAddr[8]) { }
            column(Bill_to_Contact; "Bill-to Contact") { }
            column(Sell_to_Contact; "Sell-to Contact") { }
            column(Sell_to_E_Mail; "Sell-to E-Mail") { }
            column(BankName; BankName) { }
            column(Bankcity; Bankcity) { }
            column(BankAccNo; BankAccNo) { }
            column(BankAddr; BankAddr) { }
            column(SwiftCode; SwiftCode) { }
            column(ShowRegNo; SalesSetup."Show GST Reg No.") { }
            dataitem("Sales Cr.Memo Line"; "Sales Cr.Memo Line")
            {
                DataItemLink = "Document No." = field("No.");
                DataItemLinkReference = "Sales Cr.Memo Header";
                column(Description; Description) { }
                column(Document_No_; "Document No.") { }
                column(Order_No_; "Order No.") { }
                column(Line_No_; "Line No.") { }
                column(No_; "No.") { }
                column(Line_Amount; "Line Amount") { }
                column(Amount; Amount) { }
                column(Amount_Including_VAT; "Amount Including VAT") { }
                column(Total; Total) { }
                trigger OnPreDataItem()
                begin

                end;

                trigger OnAfterGetRecord()
                begin
                    Clear(Total);
                    SCML.Reset();
                    SCML.SetRange("Document No.", SCMH."No.");
                    SCML.SetRange("Document No.", "Sales Cr.Memo Line"."Document No.");
                    if SCML.FindSet() then begin
                        SCML.CalcSums("Line Amount", "Amount Including VAT");
                    end;
                    Total := SCML."Amount Including VAT";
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

                formataddressfields("Sales Cr.Memo Header");
                Clear(BillToAddr);
                formataddr.SalesCrMemoSellTo(BillToAddr, "Sales Cr.Memo Header");
                CompressArray(BillToAddr);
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

                if "Currency Code" <> '' then begin
                    CurrencyRec.get("Currency Code");
                    if CurrencyRec."Bank Account" <> '' then begin
                        BankAccount.get(CurrencyRec."Bank Account");
                        BankName := BankAccount.Name;
                        Bankcity := BankAccount.City;
                        SwiftCode := BankAccount."SWIFT Code";
                        BankAccNo := BankAccount."Bank Account No.";
                        BankAddr := BankAccount.Address;
                    end else begin
                        BankName := Companyinfo."Bank Name";
                        Bankcity := CompanyInfo.City;
                        SwiftCode := CompanyInfo."SWIFT Code";
                        BankAccNo := CompanyInfo."Bank Account No.";
                        BankAddr := CompanyInfo.Address;
                    end;
                end else begin
                    BankName := Companyinfo."Bank Name";
                    Bankcity := CompanyInfo.City;
                    SwiftCode := CompanyInfo."SWIFT Code";
                    BankAccNo := CompanyInfo."Bank Account No.";
                    BankAddr := CompanyInfo.Address;
                end;
            end;

            trigger OnPostDataItem()
            begin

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

    local procedure formataddressfields(var SalesCrMemoHeader: Record "Sales Cr.Memo Header")
    begin
        FormatAddr.GetCompanyAddr(SalesCrMemoHeader."Responsibility Center", RespCenter, CompanyInfo, DeliverToAddr);
        FormatAddr.SalesCrMemoBillTo(BillToAddr, SalesCrMemoHeader);
    end;

    var
        myInt: Integer;
        Total: Decimal;
        CompanyInfo: Record "Company Information";
        SCMH: Record "Sales Cr.Memo Header";
        SCML: Record "Sales Cr.Memo Line";
        BillToAddr: array[8] of Text;
        DeliverToAddr: array[8] of Text;
        CompanyAddr: array[10] of Text;
        RegistrationNoCaption: Label 'GST registration number';
        formataddr: Codeunit "Format Address";
        RespCenter: Record "Responsibility Center";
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
        AttenCaption: Label 'Attn:';
        debitnoteCaption: Label 'Credit Note No.';
        managementCaption: Label 'Management';
        TelephoneCaption: Label 'Tel:';
        IntercoCaption: Label 'Interco:';
        CreditTermsCaption: Label 'Credit Terms: ';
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