namespace DefaultPublisher.KSS50250DocShape;

using Microsoft.Purchases.History;
using System.Utilities;

reportextension 50257 "KSS Purchase Invoice Ext" extends "Purchase - Invoice"
{
    dataset
    {
        add("Purch. Inv. Line")
        {
            column(KSS_Format; "Purch. Inv. Line"."KSS Format") { }
        }
        addlast("Purch. Inv. Line")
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
                    if "Purch. Inv. Line"."KSS Format" <> "KSS DocShape Format"::Normal then
                        CurrReport.Break();
                end;

                trigger OnAfterGetRecord()
                begin
                    NormalDescription := "Purch. Inv. Line".Description;
                    NormalItemNo := "Purch. Inv. Line"."No.";
                    NormalQuantity := "Purch. Inv. Line".Quantity;
                    NormalUnitOfMeasure := "Purch. Inv. Line"."Unit of Measure";
                    GetPurchInvLineValues(NormalUnitPrice, NormalLineAmount, NormalDiscountPct, NormalVATPct);
                    NormalExpectedReceiptDate := "Purch. Inv. Line"."Expected Receipt Date";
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
                    if "Purch. Inv. Line"."KSS Format" <> "KSS DocShape Format"::Bold then
                        CurrReport.Break();
                end;

                trigger OnAfterGetRecord()
                begin
                    BoldDescription := "Purch. Inv. Line".Description;
                    BoldItemNo := "Purch. Inv. Line"."No.";
                    BoldQuantity := "Purch. Inv. Line".Quantity;
                    BoldUnitOfMeasure := "Purch. Inv. Line"."Unit of Measure";
                    GetPurchInvLineValues(BoldUnitPrice, BoldLineAmount, BoldDiscountPct, BoldVATPct);
                    BoldExpectedReceiptDate := "Purch. Inv. Line"."Expected Receipt Date";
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
                    if "Purch. Inv. Line"."KSS Format" <> "KSS DocShape Format"::Italic then
                        CurrReport.Break();
                end;

                trigger OnAfterGetRecord()
                begin
                    ItalicDescription := "Purch. Inv. Line".Description;
                    ItalicItemNo := "Purch. Inv. Line"."No.";
                    ItalicQuantity := "Purch. Inv. Line".Quantity;
                    ItalicUnitOfMeasure := "Purch. Inv. Line"."Unit of Measure";
                    GetPurchInvLineValues(ItalicUnitPrice, ItalicLineAmount, ItalicDiscountPct, ItalicVATPct);
                    ItalicExpectedReceiptDate := "Purch. Inv. Line"."Expected Receipt Date";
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

    local procedure GetPurchInvLineValues(var UnitPrice: Decimal; var LineAmount: Decimal; var DiscountPct: Text; var VATPct: Decimal)
    var
        PurchInvLine: Record "Purch. Inv. Line";
    begin
        // Try to get values directly from Purch. Inv. Line table
        if PurchInvLine.Get("Purch. Inv. Line"."Document No.", "Purch. Inv. Line"."Line No.") then begin
            UnitPrice := PurchInvLine."Direct Unit Cost";
            LineAmount := PurchInvLine."Line Amount";
            DiscountPct := Format(PurchInvLine."Line Discount %");
            VATPct := PurchInvLine."VAT %";
        end else begin
            // Fallback to dataitem values
            UnitPrice := "Purch. Inv. Line"."Direct Unit Cost";
            LineAmount := "Purch. Inv. Line"."Line Amount";
            DiscountPct := Format("Purch. Inv. Line"."Line Discount %");
            VATPct := "Purch. Inv. Line"."VAT %";
        end;
    end;
}