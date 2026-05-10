namespace DefaultPublisher.KSS50250DocShape;

using Microsoft.Purchases.Document;

tableextension 50256 "KSS Purchase Line Ext" extends "Purchase Line"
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