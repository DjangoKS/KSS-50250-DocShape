namespace DefaultPublisher.KSS50250DocShape;

using Microsoft.Sales.Document;
using System.Utilities;

reportextension 50255 "KSS Std. Sales Draft Invoice" extends "Standard Sales - Draft Invoice"
{
    dataset
    {
        add(Line)
        {
            column(KSS_Format; Line."KSS Format") { }
        }
        addlast(Line)
        {
            dataitem(DS_Normal; Integer)
            {
                DataItemTableView = sorting(Number) where(Number = const(1));

                column(Normal_Description; NormalDescription) { }
                column(Normal_ItemNo; NormalItemNo) { }
                column(Normal_Quantity; NormalQuantity) { }
                column(Normal_UnitOfMeasure; NormalUnitOfMeasure) { }
                column(Normal_UnitPrice; NormalUnitPrice) { }
                column(Normal_LineAmount; NormalLineAmount) { }
                column(Normal_DiscountPct; NormalDiscountPct) { }
                column(Normal_VATPct; NormalVATPct) { }
                column(Normal_ShipmentDate; NormalShipmentDate) { }

                trigger OnPreDataItem()
                begin
                    if Line."KSS Format" <> "KSS DocShape Format"::Normal then
                        CurrReport.Break();
                end;

                trigger OnAfterGetRecord()
                begin
                    NormalDescription := Line.Description;
                    NormalItemNo := Line."No.";
                    NormalQuantity := Line.Quantity;
                    NormalUnitOfMeasure := Line."Unit of Measure";
                    GetSalesLineValues(NormalUnitPrice, NormalLineAmount, NormalDiscountPct, NormalVATPct);
                    NormalShipmentDate := Line."Shipment Date";
                end;
            }
            dataitem(DS_Bold; Integer)
            {
                DataItemTableView = sorting(Number) where(Number = const(1));

                column(Bold_Description; BoldDescription) { }
                column(Bold_ItemNo; BoldItemNo) { }
                column(Bold_Quantity; BoldQuantity) { }
                column(Bold_UnitOfMeasure; BoldUnitOfMeasure) { }
                column(Bold_UnitPrice; BoldUnitPrice) { }
                column(Bold_LineAmount; BoldLineAmount) { }
                column(Bold_DiscountPct; BoldDiscountPct) { }
                column(Bold_VATPct; BoldVATPct) { }
                column(Bold_ShipmentDate; BoldShipmentDate) { }

                trigger OnPreDataItem()
                begin
                    if Line."KSS Format" <> "KSS DocShape Format"::Bold then
                        CurrReport.Break();
                end;

                trigger OnAfterGetRecord()
                begin
                    BoldDescription := Line.Description;
                    BoldItemNo := Line."No.";
                    BoldQuantity := Line.Quantity;
                    BoldUnitOfMeasure := Line."Unit of Measure";
                    GetSalesLineValues(BoldUnitPrice, BoldLineAmount, BoldDiscountPct, BoldVATPct);
                    BoldShipmentDate := Line."Shipment Date";
                end;
            }
            dataitem(DS_Italic; Integer)
            {
                DataItemTableView = sorting(Number) where(Number = const(1));

                column(Italic_Description; ItalicDescription) { }
                column(Italic_ItemNo; ItalicItemNo) { }
                column(Italic_Quantity; ItalicQuantity) { }
                column(Italic_UnitOfMeasure; ItalicUnitOfMeasure) { }
                column(Italic_UnitPrice; ItalicUnitPrice) { }
                column(Italic_LineAmount; ItalicLineAmount) { }
                column(Italic_DiscountPct; ItalicDiscountPct) { }
                column(Italic_VATPct; ItalicVATPct) { }
                column(Italic_ShipmentDate; ItalicShipmentDate) { }

                trigger OnPreDataItem()
                begin
                    if Line."KSS Format" <> "KSS DocShape Format"::Italic then
                        CurrReport.Break();
                end;

                trigger OnAfterGetRecord()
                begin
                    ItalicDescription := Line.Description;
                    ItalicItemNo := Line."No.";
                    ItalicQuantity := Line.Quantity;
                    ItalicUnitOfMeasure := Line."Unit of Measure";
                    GetSalesLineValues(ItalicUnitPrice, ItalicLineAmount, ItalicDiscountPct, ItalicVATPct);
                    ItalicShipmentDate := Line."Shipment Date";
                end;
            }
        }
    }

    var
        // Normal variables
        NormalDescription: Text;
        NormalItemNo: Code[20];
        NormalQuantity: Decimal;
        NormalUnitOfMeasure: Text;
        NormalUnitPrice: Decimal;
        NormalLineAmount: Decimal;
        NormalDiscountPct: Text;
        NormalVATPct: Decimal;
        NormalShipmentDate: Date;
        // Bold variables
        BoldDescription: Text;
        BoldItemNo: Code[20];
        BoldQuantity: Decimal;
        BoldUnitOfMeasure: Text;
        BoldUnitPrice: Decimal;
        BoldLineAmount: Decimal;
        BoldDiscountPct: Text;
        BoldVATPct: Decimal;
        BoldShipmentDate: Date;
        // Italic variables
        ItalicDescription: Text;
        ItalicItemNo: Code[20];
        ItalicQuantity: Decimal;
        ItalicUnitOfMeasure: Text;
        ItalicUnitPrice: Decimal;
        ItalicLineAmount: Decimal;
        ItalicDiscountPct: Text;
        ItalicVATPct: Decimal;
        ItalicShipmentDate: Date;

    local procedure GetSalesLineValues(var UnitPrice: Decimal; var LineAmount: Decimal; var DiscountPct: Text; var VATPct: Decimal)
    var
        SalesLine: Record "Sales Line";
    begin
        // Try to get values directly from Sales Line table
        if SalesLine.Get(Line."Document Type", Line."Document No.", Line."Line No.") then begin
            UnitPrice := SalesLine."Unit Price";
            LineAmount := SalesLine."Line Amount";
            DiscountPct := Format(SalesLine."Line Discount %");
            VATPct := SalesLine."VAT %";
        end else begin
            // Fallback to Line dataitem values
            UnitPrice := Line."Unit Price";
            LineAmount := Line."Line Amount";
            DiscountPct := Format(Line."Line Discount %");
            VATPct := Line."VAT %";
        end;
    end;
}
