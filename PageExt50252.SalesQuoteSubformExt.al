namespace DefaultPublisher.KSS50250DocShape;

using Microsoft.Sales.Document;

pageextension 50252 "KSS Sales Quote Subform Ext" extends "Sales Quote Subform"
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
