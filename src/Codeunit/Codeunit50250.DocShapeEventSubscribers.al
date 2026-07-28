namespace DefaultPublisher.KSS50250DocShape;

using Microsoft.Sales.Posting;
using Microsoft.Sales.Document;
using Microsoft.Sales.History;
using Microsoft.Purchases.Posting;
using Microsoft.Purchases.Document;
using Microsoft.Purchases.History;
using Microsoft.Foundation.ExtendedText;

codeunit 50250 "KSS DocShape Event Subscribers"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnBeforeSalesInvLineInsert, '', false, false)]
    local procedure OnBeforeSalesInvLineInsert(var SalesInvLine: Record "Sales Invoice Line"; SalesInvHeader: Record "Sales Invoice Header"; SalesLine: Record "Sales Line"; CommitIsSuppressed: Boolean; var IsHandled: Boolean)
    begin
        SalesInvLine."KSS Format" := SalesLine."KSS Format";
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnBeforeSalesCrMemoLineInsert, '', false, false)]
    local procedure OnBeforeSalesCrMemoLineInsert(var SalesCrMemoLine: Record "Sales Cr.Memo Line"; SalesCrMemoHeader: Record "Sales Cr.Memo Header"; SalesLine: Record "Sales Line"; CommitIsSuppressed: Boolean; var IsHandled: Boolean)
    begin
        SalesCrMemoLine."KSS Format" := SalesLine."KSS Format";
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnBeforeSalesShptLineInsert, '', false, false)]
    local procedure OnBeforeSalesShptLineInsert(var SalesShptLine: Record "Sales Shipment Line"; SalesShptHeader: Record "Sales Shipment Header"; SalesLine: Record "Sales Line"; CommitIsSuppressed: Boolean; var IsHandled: Boolean)
    begin
        SalesShptLine."KSS Format" := SalesLine."KSS Format";
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnBeforePurchInvLineInsert, '', false, false)]
    local procedure OnBeforePurchInvLineInsert(var PurchInvLine: Record "Purch. Inv. Line"; var PurchInvHeader: Record "Purch. Inv. Header"; var PurchaseLine: Record "Purchase Line"; CommitIsSupressed: Boolean; var xPurchaseLine: Record "Purchase Line")
    begin
        PurchInvLine."KSS Format" := PurchaseLine."KSS Format";
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Transfer Extended Text", OnInsertSalesExtTextRetLastOnBeforeToSalesLineInsert, '', false, false)]
    local procedure OnBeforeSalesExtTextLineInsert(var ToSalesLine: Record "Sales Line"; var SalesLine: Record "Sales Line"; TempExtTextLine: Record "Extended Text Line" temporary; var NextLineNo: Integer; LineSpacing: Integer; var IsHandled: Boolean)
    begin
        ToSalesLine."KSS Format" := TempExtTextLine."KSS Format";
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Transfer Extended Text", OnBeforeToPurchLineInsert, '', false, false)]
    local procedure OnBeforePurchExtTextLineInsert(var ToPurchLine: Record "Purchase Line"; var PurchLine: Record "Purchase Line"; TempExtTextLine: Record "Extended Text Line" temporary; var NextLineNo: Integer; LineSpacing: Integer; var IsHandled: Boolean)
    begin
        ToPurchLine."KSS Format" := TempExtTextLine."KSS Format";
    end;
}
