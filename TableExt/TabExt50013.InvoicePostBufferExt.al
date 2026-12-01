tableextension 50013 "Invoice Posting Buffer_Ext" extends "Invoice Posting Buffer"
{
    // *MYGST-TEC
    //  - Caption Changes
    //  - GAF File information
    // 
    // VERSION     WHO      DATE        DESCRIPTION
    // --------------------------------------------------------------------------------------------------------------------------------------------------------------
    // MYGST5.0 TECMY-SL 27/07/2015     Add coding on function PrepareSales and PreparePurchases.
    //                                  Add field 50111 Custom Tax Code (Code10).
    fields
    {
        field(50099; "Posting Description"; Text[150])
        {

        }
    }
}
