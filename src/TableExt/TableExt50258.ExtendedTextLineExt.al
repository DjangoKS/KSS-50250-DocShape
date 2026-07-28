namespace DefaultPublisher.KSS50250DocShape;

using Microsoft.Foundation.ExtendedText;

tableextension 50258 "KSS Extended Text Line Ext" extends "Extended Text Line"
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
