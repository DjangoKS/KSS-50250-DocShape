# KSS-50250-DocShape

Extension for shaping printed sales documents with line-level text formatting (Normal, Bold, Italic).

## Overview

This extension adds a **Format** dropdown to all sales document lines, allowing users to specify how each line should appear on printed documents.

## Objects

### Enum
| ID | Name | Values |
|----|------|--------|
| 50250 | KSS DocShape Format | Normal (default), Bold, Italic |

### Table Extensions
| ID | Extends | Field Added |
|----|---------|-------------|
| 50250 | Sales Line | KSS Format |
| 50251 | Sales Invoice Line | KSS Format |
| 50252 | Sales Cr.Memo Line | KSS Format |
| 50253 | Sales Shipment Line | KSS Format |

### Page Extensions (Format column on subforms)
| ID | Extends |
|----|---------|
| 50250 | Sales Order Subform |
| 50251 | Sales Invoice Subform |
| 50252 | Sales Quote Subform |
| 50253 | Sales Cr. Memo Subform |
| 50254 | Blanket Sales Order Subform |
| 50255 | Sales Return Order Subform |

### Report Extensions (Dataset columns for layouts)
| ID | Extends |
|----|---------|
| 50250 | Standard Sales - Invoice (1306) |
| 50251 | Standard Sales - Quote (1304) |
| 50252 | Standard Sales - Order Conf. (1305) |
| 50253 | Standard Sales - Credit Memo (1307) |
| 50254 | Standard Sales - Pro Forma Inv (1303) |

### Codeunit
| ID | Name | Purpose |
|----|------|---------|
| 50250 | KSS DocShape Event Subscribers | Copies Format field during posting |

## Report Dataset Structure

Each report extension adds **nested dataitems** under the Line data item:

```
Header
└── Line
    ├── DS_Normal (Integer dataitem - outputs only when Format = Normal)
    │   └── Normal_Description, Normal_ItemNo, Normal_Quantity, ...
    ├── DS_Bold (Integer dataitem - outputs only when Format = Bold)
    │   └── Bold_Description, Bold_ItemNo, Bold_Quantity, ...
    └── DS_Italic (Integer dataitem - outputs only when Format = Italic)
        └── Italic_Description, Italic_ItemNo, Italic_Quantity, ...
```

### DS_Normal Columns
| Column | Type | Description |
|--------|------|-------------|
| Normal_Description | Text | Description |
| Normal_ItemNo | Code[20] | Item No. |
| Normal_Quantity | Decimal | Quantity |
| Normal_UnitOfMeasure | Text | Unit of Measure |
| Normal_UnitPrice | Decimal | Unit Price |
| Normal_LineAmount | Decimal | Line Amount |
| Normal_DiscountPct | Text | Line Discount % |
| Normal_VATPct | Decimal | VAT % |
| Normal_ShipmentDate | Date | Shipment Date |

### DS_Bold Columns
| Column | Type | Description |
|--------|------|-------------|
| Bold_Description | Text | Description |
| Bold_ItemNo | Code[20] | Item No. |
| Bold_Quantity | Decimal | Quantity |
| Bold_UnitOfMeasure | Text | Unit of Measure |
| Bold_UnitPrice | Decimal | Unit Price |
| Bold_LineAmount | Decimal | Line Amount |
| Bold_DiscountPct | Text | Line Discount % |
| Bold_VATPct | Decimal | VAT % |
| Bold_ShipmentDate | Date | Shipment Date |

### DS_Italic Columns
| Column | Type | Description |
|--------|------|-------------|
| Italic_Description | Text | Description |
| Italic_ItemNo | Code[20] | Item No. |
| Italic_Quantity | Decimal | Quantity |
| Italic_UnitOfMeasure | Text | Unit of Measure |
| Italic_UnitPrice | Decimal | Unit Price |
| Italic_LineAmount | Decimal | Line Amount |
| Italic_DiscountPct | Text | Line Discount % |
| Italic_VATPct | Decimal | VAT % |
| Italic_ShipmentDate | Date | Shipment Date |

### Line Level Column
| Column | Type | Description |
|--------|------|-------------|
| KSS_Format | Enum | Raw format value on Line dataitem |

## Word Layout Design

In the Word layout, the nested dataitems create separate repeating regions for each format type:

```
Header Section
└── Line Section (repeating per line)
    ├── DS_Normal Section (repeating - appears only when Format = Normal)
    │   └── [Normal font row: Normal_ItemNo | Normal_Description | Normal_Quantity]
    ├── DS_Bold Section (repeating - appears only when Format = Bold)
    │   └── [Bold font row: Bold_ItemNo | Bold_Description | Bold_Quantity]
    └── DS_Italic Section (repeating - appears only when Format = Italic)
        └── [Italic font row: Italic_ItemNo | Italic_Description | Italic_Quantity]
```

**How it works:**
- Each line only outputs ONE of the three nested dataitems based on the Format value
- The DS_Normal dataitem breaks (skips) if Format ≠ Normal
- The DS_Bold dataitem breaks (skips) if Format ≠ Bold
- The DS_Italic dataitem breaks (skips) if Format ≠ Italic
- In Word, design each nested section with the appropriate font style

## File Structure

```
KSS-50250-DocShape/
├── app.json
├── README.md
└── src/
    ├── Enum/
    │   └── Enum50250.DocShapeFormat.al
    ├── TableExt/
    │   ├── TableExt50250.SalesLineExt.al
    │   ├── TableExt50251.SalesInvoiceLineExt.al
    │   ├── TableExt50252.SalesCrMemoLineExt.al
    │   └── TableExt50253.SalesShipmentLineExt.al
    ├── PageExt/
    │   ├── PageExt50250.SalesOrderSubformExt.al
    │   ├── PageExt50251.SalesInvoiceSubformExt.al
    │   ├── PageExt50252.SalesQuoteSubformExt.al
    │   ├── PageExt50253.SalesCrMemoSubformExt.al
    │   ├── PageExt50254.BlanketSalesOrderSubformExt.al
    │   └── PageExt50255.SalesReturnOrderSubformExt.al
    ├── ReportExt/
    │   ├── ReportExt50250.StdSalesInvoiceExt.al
    │   ├── ReportExt50251.StdSalesQuoteExt.al
    │   ├── ReportExt50252.StdSalesOrderConfExt.al
    │   ├── ReportExt50253.StdSalesCrMemoExt.al
    │   └── ReportExt50254.StdSalesProFormaInvExt.al
    └── Codeunit/
        └── Codeunit50250.DocShapeEventSubscribers.al
```

## ID Range

50250 - 50299
