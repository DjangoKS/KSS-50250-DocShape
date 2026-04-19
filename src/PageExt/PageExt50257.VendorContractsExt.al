namespace DefaultPublisher.KSS50250DocShape;

using Microsoft.SubscriptionBilling;

pageextension 50257 "KSS Vendor Contracts Ext" extends "Vendor Contracts"
{
    layout
    {
        addafter(DescriptionText)
        {
            field("KSS Format"; Rec."KSS Format")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the format for this line on the printed document.';
            }
        }
    }
}
