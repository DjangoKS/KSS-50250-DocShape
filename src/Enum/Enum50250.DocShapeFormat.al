namespace DefaultPublisher.KSS50250DocShape;

enum 50250 "KSS DocShape Format"
{
    Extensible = true;
    Caption = 'DocShape Format';

    value(0; Normal)
    {
        Caption = 'Normal';
    }
    value(1; Bold)
    {
        Caption = 'Bold';
    }
    value(2; Italic)
    {
        Caption = 'Italic';
    }
}
