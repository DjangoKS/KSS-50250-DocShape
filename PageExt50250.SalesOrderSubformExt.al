namespace DefaultPublisher.KSS50250DocShape;

using Microsoft.Sales.Document;

pageextension 50250 "KSS Sales Order Subform Ext" extends "Sales Order Subform"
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
