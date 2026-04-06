// KSS-50250-DocShape Extension
// Adds formatting options to sales document lines for printed output

namespace DefaultPublisher.KSS50250DocShape;

using Microsoft.Sales.Customer;

pageextension 50256 "KSS Customer List Ext" extends "Customer List"
{
    trigger OnOpenPage();
    begin
        // Extension loaded
    end;
}