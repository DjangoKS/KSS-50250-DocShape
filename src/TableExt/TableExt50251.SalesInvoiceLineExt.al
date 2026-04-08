namespace DefaultPublisher.KSS50250DocShape;

using Microsoft.Sales.History;

tableextension 50251 "KSS Sales Invoice Line Ext" extends "Sales Invoice Line"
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
