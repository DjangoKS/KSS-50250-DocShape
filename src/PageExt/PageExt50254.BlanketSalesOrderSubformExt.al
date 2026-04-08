namespace DefaultPublisher.KSS50250DocShape;

using Microsoft.Sales.Document;

pageextension 50254 "KSS Blanket SO Subform Ext" extends "Blanket Sales Order Subform"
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
