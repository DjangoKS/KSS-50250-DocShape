namespace DefaultPublisher.KSS50250DocShape;

using Microsoft.SubscriptionBilling;

tableextension 50254 "KSS Cust. Sub. Contract Ext" extends "Customer Subscription Contract"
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
