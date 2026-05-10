namespace DefaultPublisher.KSS50250DocShape;

using Microsoft.Purchases.Document;

pageextension 50258 "KSS Purchase Order Subform Ext" extends "Purchase Order Subform"
{
    layout
    {
        addafter(Description)
        {
            field("KSS Format"; Rec."KSS Format")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the format for this line on the printed document.';
            }
        }
    }
}