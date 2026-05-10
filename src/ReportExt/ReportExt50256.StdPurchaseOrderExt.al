namespace DefaultPublisher.KSS50250DocShape;

using Microsoft.Purchases.Document;
using System.Utilities;

reportextension 50256 "KSS Std. Purchase Order Ext" extends "Standard Purchase - Order"
{
    dataset
    {
        add("Purchase Line")
        {
            column(KSS_Format; "Purchase Line"."KSS Format") { }
        }
        addlast("Purchase Line")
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
                column(Normal_ExpectedReceiptDate; NormalExpectedReceiptDate) { }

                trigger OnPreDataItem()
                begin
                    if "Purchase Line"."KSS Format" <> "KSS DocShape Format"::Normal then
                        CurrReport.Break();
                end;

                trigger OnAfterGetRecord()
                begin
                    NormalDescription := "Purchase Line".Description;
                    NormalItemNo := "Purchase Line"."No.";
                    NormalQuantity := "Purchase Line".Quantity;
                    NormalUnitOfMeasure := "Purchase Line"."Unit of Measure";
                    GetPurchaseLineValues(NormalUnitPrice, NormalLineAmount, NormalDiscountPct, NormalVATPct);
                    NormalExpectedReceiptDate := "Purchase Line"."Expected Receipt Date";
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
                column(Bold_ExpectedReceiptDate; BoldExpectedReceiptDate) { }

                trigger OnPreDataItem()
                begin
                    if "Purchase Line"."KSS Format" <> "KSS DocShape Format"::Bold then
                        CurrReport.Break();
                end;

                trigger OnAfterGetRecord()
                begin
                    BoldDescription := "Purchase Line".Description;
                    BoldItemNo := "Purchase Line"."No.";
                    BoldQuantity := "Purchase Line".Quantity;
                    BoldUnitOfMeasure := "Purchase Line"."Unit of Measure";
                    GetPurchaseLineValues(BoldUnitPrice, BoldLineAmount, BoldDiscountPct, BoldVATPct);
                    BoldExpectedReceiptDate := "Purchase Line"."Expected Receipt Date";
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
                column(Italic_ExpectedReceiptDate; ItalicExpectedReceiptDate) { }

                trigger OnPreDataItem()
                begin
                    if "Purchase Line"."KSS Format" <> "KSS DocShape Format"::Italic then
                        CurrReport.Break();
                end;

                trigger OnAfterGetRecord()
                begin
                    ItalicDescription := "Purchase Line".Description;
                    ItalicItemNo := "Purchase Line"."No.";
                    ItalicQuantity := "Purchase Line".Quantity;
                    ItalicUnitOfMeasure := "Purchase Line"."Unit of Measure";
                    GetPurchaseLineValues(ItalicUnitPrice, ItalicLineAmount, ItalicDiscountPct, ItalicVATPct);
                    ItalicExpectedReceiptDate := "Purchase Line"."Expected Receipt Date";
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
        NormalExpectedReceiptDate: Date;
        // Bold variables
        BoldDescription: Text;
        BoldItemNo: Code[20];
        BoldQuantity: Decimal;
        BoldUnitOfMeasure: Text;
        BoldUnitPrice: Decimal;
        BoldLineAmount: Decimal;
        BoldDiscountPct: Text;
        BoldVATPct: Decimal;
        BoldExpectedReceiptDate: Date;
        // Italic variables
        ItalicDescription: Text;
        ItalicItemNo: Code[20];
        ItalicQuantity: Decimal;
        ItalicUnitOfMeasure: Text;
        ItalicUnitPrice: Decimal;
        ItalicLineAmount: Decimal;
        ItalicDiscountPct: Text;
        ItalicVATPct: Decimal;
        ItalicExpectedReceiptDate: Date;

    local procedure GetPurchaseLineValues(var UnitPrice: Decimal; var LineAmount: Decimal; var DiscountPct: Text; var VATPct: Decimal)
    var
        PurchaseLine: Record "Purchase Line";
    begin
        // Try to get values directly from Purchase Line table
        if PurchaseLine.Get("Purchase Line"."Document Type", "Purchase Line"."Document No.", "Purchase Line"."Line No.") then begin
            UnitPrice := PurchaseLine."Direct Unit Cost";
            LineAmount := PurchaseLine."Line Amount";
            DiscountPct := Format(PurchaseLine."Line Discount %");
            VATPct := PurchaseLine."VAT %";
        end else begin
            // Fallback to dataitem values
            UnitPrice := "Purchase Line"."Direct Unit Cost";
            LineAmount := "Purchase Line"."Line Amount";
            DiscountPct := Format("Purchase Line"."Line Discount %");
            VATPct := "Purchase Line"."VAT %";
        end;
    end;
}