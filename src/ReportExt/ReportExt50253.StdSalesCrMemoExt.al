namespace DefaultPublisher.KSS50250DocShape;

using Microsoft.Sales.History;
using System.Utilities;

reportextension 50253 "KSS Std. Sales Cr.Memo Ext" extends "Standard Sales - Credit Memo"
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
                    GetCrMemoLineValues(NormalUnitPrice, NormalLineAmount, NormalDiscountPct, NormalVATPct);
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
                    GetCrMemoLineValues(BoldUnitPrice, BoldLineAmount, BoldDiscountPct, BoldVATPct);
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
                    GetCrMemoLineValues(ItalicUnitPrice, ItalicLineAmount, ItalicDiscountPct, ItalicVATPct);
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

    local procedure GetCrMemoLineValues(var UnitPrice: Decimal; var LineAmount: Decimal; var DiscountPct: Text; var VATPct: Decimal)
    var
        SalesCrMemoLine: Record "Sales Cr.Memo Line";
    begin
        // Try to get values directly from Sales Cr.Memo Line table
        if SalesCrMemoLine.Get(Line."Document No.", Line."Line No.") then begin
            UnitPrice := SalesCrMemoLine."Unit Price";
            LineAmount := SalesCrMemoLine."Line Amount";
            DiscountPct := Format(SalesCrMemoLine."Line Discount %");
            VATPct := SalesCrMemoLine."VAT %";
        end else begin
            // Fallback to Line dataitem values
            UnitPrice := Line."Unit Price";
            LineAmount := Line."Line Amount";
            DiscountPct := Format(Line."Line Discount %");
            VATPct := Line."VAT %";
        end;
    end;
}
