namespace DefaultPublisher.KSS50250DocShape;

using Microsoft.Sales.History;

tableextension 50252 "KSS Sales Cr.Memo Line Ext" extends "Sales Cr.Memo Line"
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
