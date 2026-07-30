# KSS-50250-DocShape

Extension for shaping printed sales and purchase documents with line-level text formatting (Normal, Bold, Italic).

## Overview

This extension adds a **Format** dropdown to all sales and purchase document lines, allowing users to specify how each line should appear on printed documents. Extended text lines automatically inherit the format from the item's Extended Text Line definition when they are pulled into a document.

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
| 50254 | Customer Subscription Contract | KSS Format |
| 50255 | Vendor Subscription Contract | KSS Format |
| 50256 | Purchase Line | KSS Format |
| 50257 | Purch. Inv. Line | KSS Format |
| 50258 | Extended Text Line | KSS Format |

### Page Extensions (Format column on subforms)
| ID | Extends |
|----|---------|
| 50250 | Sales Order Subform |
| 50251 | Sales Invoice Subform |
| 50252 | Sales Quote Subform |
| 50253 | Sales Cr. Memo Subform |
| 50254 | Blanket Sales Order Subform |
| 50255 | Sales Return Order Subform |
| 50256 | Customer Contracts Subform |
| 50257 | Vendor Contracts Subform |
| 50258 | Purchase Order Subform |
| 50259 | Purchase Invoice Subform |
| 50260 | Extended Text Lines (page 387) |

### Report Extensions (Dataset columns for layouts)
| ID | Extends |
|----|---------|
| 50250 | Standard Sales - Invoice (1306) |
| 50251 | Standard Sales - Quote (1304) |
| 50252 | Standard Sales - Order Conf. (1305) |
| 50253 | Standard Sales - Credit Memo (1307) |
| 50254 | Standard Sales - Pro Forma Inv (1303) |
| 50255 | Standard Sales - Draft Invoice (1302) |
| 50256 | Standard Purchase - Order (1322) |
| 50257 | Purchase - Invoice (406) |

### Codeunit
| ID | Name | Purpose |
|----|------|---------|
| 50250 | KSS DocShape Event Subscribers | Copies Format field during posting and extended text auto-insert |

## Extended Text Line Format

When the **Automatic Ext. Texts** flag is enabled on an Extended Text Header, BC automatically inserts extended text lines below the item line when the item is added to a document. This extension carries the `KSS Format` value from each **Extended Text Line** record (table 280, page 387) into the inserted Sales or Purchase Line, so every extended text line is printed with its own individually defined format.

**Workflow:**
1. Open an item card → navigate to **Extended Texts**
2. On the Extended Text Lines subpage (page 387), set the **Format** column to Normal, Bold, or Italic for each text line
3. Enable **Automatic Ext. Texts** on the Extended Text Header
4. When the item is added to a Sales/Purchase document, the extended text lines are auto-inserted with the correct Format already set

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
    │   ├── TableExt50253.SalesShipmentLineExt.al
    │   ├── TableExt50254.CustSubContractExt.al
    │   ├── TableExt50255.VendSubContractExt.al
    │   ├── TableExt50256.PurchaseLineExt.al
    │   ├── TableExt50257.PurchInvLineExt.al
    │   └── TableExt50258.ExtendedTextLineExt.al
    ├── PageExt/
    │   ├── PageExt50250.SalesOrderSubformExt.al
    │   ├── PageExt50251.SalesInvoiceSubformExt.al
    │   ├── PageExt50252.SalesQuoteSubformExt.al
    │   ├── PageExt50253.SalesCrMemoSubformExt.al
    │   ├── PageExt50254.BlanketSalesOrderSubformExt.al
    │   ├── PageExt50255.SalesReturnOrderSubformExt.al
    │   ├── PageExt50256.CustomerContractsExt.al
    │   ├── PageExt50257.VendorContractsExt.al
    │   ├── PageExt50258.PurchaseOrderSubformExt.al
    │   ├── PageExt50259.PurchInvoiceSubformExt.al
    │   └── PageExt50260.ExtendedTextLinesExt.al
    ├── ReportExt/
    │   ├── ReportExt50250.StdSalesInvoiceExt.al
    │   ├── ReportExt50251.StdSalesQuoteExt.al
    │   ├── ReportExt50252.StdSalesOrderConfExt.al
    │   ├── ReportExt50253.StdSalesCrMemoExt.al
    │   ├── ReportExt50254.StdSalesProFormaInvExt.al
    │   ├── ReportExt50255.StdSalesDraftInvoiceExt.al
    │   ├── ReportExt50256.StdPurchaseOrderExt.al
    │   └── ReportExt50257.PurchaseInvoiceExt.al
    └── Codeunit/
        └── Codeunit50250.DocShapeEventSubscribers.al
```

## ID Range

50250 - 50299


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
