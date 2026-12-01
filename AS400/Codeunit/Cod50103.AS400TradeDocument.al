codeunit 50103 AS400TradeDocument
{
    trigger OnRun()
    begin

    end;

    var
        AS400TradeDocBuffer: Record "AS400 Trade Document Buffer" temporary;

    procedure GetAS400RelatedPostedDoc(pTradeID: Code[10]; pTradeIDYr: Integer; pSideAV: Code[10]; pCustCode: Code[20]; pCustSite: Code[20]; pTradeVersion: Code[20])
    var
        SIH: Record "Sales Invoice Header";
        SCH: Record "Sales Cr.Memo Header";
    begin
        AS400TradeDocBuffer.DeleteAll();
        SIH.Reset();
        SIH.SetRange(TradeID, pTradeID);
        SIH.SetRange(TradeIDYr, pTradeIDYr);
        SIH.SetRange("Side (A/V)", pSideAV);
        SIH.SetRange(CustCode, pCustCode);
        SIH.SetRange(CustSite, pCustSite);
        SIH.SetRange(TradeVerison, pTradeVersion);
        if SIH.FindSet() then
            repeat
                SIH.CalcFields(Amount, "Amount Including VAT");
                AS400TradeDocBuffer.Init();
                AS400TradeDocBuffer.TransferFields(SIH);
                AS400TradeDocBuffer."Document Type" := AS400TradeDocBuffer."Document Type"::Invoice;
                AS400TradeDocBuffer.Amount := SIH.Amount;
                AS400TradeDocBuffer."Amount Including VAT" := SIH."Amount Including VAT";
                AS400TradeDocBuffer.Insert();
            until SIH.Next() = 0;

        SCH.Reset();
        SCH.SetRange(TradeID, pTradeID);
        SCH.SetRange(TradeIDYr, pTradeIDYr);
        SCH.SetRange("Side (A/V)", pSideAV);
        SCH.SetRange(CustCode, pCustCode);
        SCH.SetRange(CustSite, pCustSite);
        if SCH.FindSet() then
            repeat
                SCH.CalcFields(Amount, "Amount Including VAT");
                AS400TradeDocBuffer.Init();
                AS400TradeDocBuffer.TransferFields(SCH);
                AS400TradeDocBuffer."Document Type" := AS400TradeDocBuffer."Document Type"::"Credit Memo";
                AS400TradeDocBuffer.Amount := SCH.Amount;
                AS400TradeDocBuffer."Amount Including VAT" := SCH."Amount Including VAT";
                AS400TradeDocBuffer.Insert();
            until SCH.Next() = 0;

        if AS400TradeDocBuffer.FindSet() then;
        Page.RunModal(Page::"AS400 Trade Document Buffer", AS400TradeDocBuffer);
    end;
}
