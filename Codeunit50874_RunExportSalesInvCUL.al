codeunit 50874 "Run Export Sales Inv CUL"
{
    trigger OnRun()
    var
        Xp: XmlPort "Sales Invoice Export CUL_"; // if your object is ID 50023, you can also write: XmlPort 50023;
        TempBlob: Codeunit "Temp Blob";
        OutS: OutStream;
        InS: InStream;
        ToFile: Text; // <-- required by DownloadFromStream
    begin
        // 1) Render the XMLPort into a blob
        TempBlob.CreateOutStream(OutS);
        Xp.SetDestination(OutS);
        Xp.Export();

        // 2) Download to the user
        TempBlob.CreateInStream(InS);
        DownloadFromStream(
            InS,
            'Export Sales Invoice XML', // dialog title
            '',                         // initial dir (ignored in browser)
            'SalesInvoiceExport.xml',   // suggested filename
            ToFile                      // OUT: the saved path/filename (may be blank on web)
        );
    end;
}