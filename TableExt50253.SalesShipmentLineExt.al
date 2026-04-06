namespace DefaultPublisher.KSS50250DocShape;

using Microsoft.Sales.History;

tableextension 50253 "KSS Sales Shipment Line Ext" extends "Sales Shipment Line"
{
    fields
    {
        field(50250; "KSS Format"; Enum "KSS DocShape Format")
        {
            Caption = 'Format';
            DataClassification = CustomerContent;
        }
    }
}
