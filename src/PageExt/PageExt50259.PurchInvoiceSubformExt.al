namespace DefaultPublisher.KSS50250DocShape;

using Microsoft.Purchases.Document;

pageextension 50259 "KSS Purch. Invoice Subform Ext" extends "Purch. Invoice Subform"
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