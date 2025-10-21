tableextension 50651 "Purchase Header EDI Ext" extends "Purchase Header" //50
{
    fields
    {
        field(50050; "EDI Qty Change"; Boolean)
        {
            Caption = 'EDI Qty Change';
            DataClassification = SystemMetadata;
        }
        field(50051; "EDI Acknowledgement Date"; Date)
        {
            Caption = 'EDI Acknowledgement Date';
            DataClassification = SystemMetadata;
        }
    }
}