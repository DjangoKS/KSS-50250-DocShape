namespace DefaultPublisher.KSS50250DocShape;

using Microsoft.SubscriptionBilling;

tableextension 50255 "KSS Vend. Sub. Contract Ext" extends "Vendor Subscription Contract"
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
