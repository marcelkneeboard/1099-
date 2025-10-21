pageextension 50870 "OrderProcRC EDI Actions" extends "Order Processor Role Center" //9006
{
    actions
    {
        // If this fails, change to addlast(Processing)
        addlast(Sections)
        {
            group(EDISalesImportsExports)
            {
                Caption = 'EDI / Sales Imports & Exports';

                action(RunImportEdiSalesOrderNW)
                {
                    ApplicationArea = All;
                    Caption = 'Import EDI Sales Order (NW)';
                    Image = Import;
                    RunObject = Codeunit "Run Import EDI SO NW";
                }
                action(RunImportEdiSalesOrderOFU)
                {
                    ApplicationArea = All;
                    Caption = 'Import EDI Sales Order (OFU)';
                    Image = Import;
                    RunObject = Codeunit "Run Import EDI SO OFU";
                }
                action(RunImportSalesOrderFile)
                {
                    ApplicationArea = All;
                    Caption = 'Import Sales Order File';
                    Image = Import;
                    RunObject = Codeunit "Run Import Sales Order File";
                }
                action(RunExportSalesInvoiceCUL)
                {
                    ApplicationArea = All;
                    Caption = 'Sales Invoice Export (CUL)';
                    Image = Export;
                    RunObject = Codeunit "Run Export Sales Inv CUL";
                }
            }
        }
    }
}