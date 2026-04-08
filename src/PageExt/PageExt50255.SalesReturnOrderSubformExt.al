namespace DefaultPublisher.KSS50250DocShape;

using Microsoft.Sales.Document;

pageextension 50255 "KSS Sales Ret. Ord. Subf. Ext" extends "Sales Return Order Subform"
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
