namespace DefaultPublisher.KSS50250DocShape;

using Microsoft.Foundation.ExtendedText;

pageextension 50260 "KSS Extended Text Lines Ext" extends "Extended Text Lines"
{
    layout
    {
        addafter(Text)
        {
            field("KSS Format"; Rec."KSS Format")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the text formatting to apply when this extended text line is printed on documents.';
            }
        }
    }
}
