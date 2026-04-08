namespace DefaultPublisher.KSS50250DocShape;

using Microsoft.Sales.Document;

tableextension 50250 "KSS Sales Line Ext" extends "Sales Line"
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
