namespace DefaultPublisher.KSS50250DocShape;

using Microsoft.Purchases.History;

tableextension 50257 "KSS Purch. Inv. Line Ext" extends "Purch. Inv. Line"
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