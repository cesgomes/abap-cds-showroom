# Exercise 2 - MM: purchase order items (associations and extension)

[Back to README](../README.md)

## Objective

Model purchase order items with associations to the supplier and the material, and add calculated fields in a separate extension, without touching the base view.

## Objects

| Object | Type | Description |
|---|---|---|
| `ZI_CEG_PurchaseOrderItem` | CDS view entity (DDLS) | Purchase order items with associations |
| `ZE_CEG_PurchaseOrderItem` | CDS view entity extension (DDLS) | Value band and deletion status |

## Data model

| Table | Alias | Role |
|---|---|---|
| `EKKO` | `Header` | Purchasing document header |
| `EKPO` | `Item` | Purchasing document item |
| `LFA1` | `_Supplier` | Supplier master (association) |
| `MARA` | `_Material` | Material master (association) |

## Base view

```abap
@AbapCatalog.viewEnhancementCategory: [ #PROJECTION_LIST ]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Purchase order items with associations'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_CEG_PurchaseOrderItem
  as select from ekko as Header
    inner join   ekpo as Item on Item.ebeln = Header.ebeln
  association [0..1] to lfa1 as _Supplier on _Supplier.lifnr = $projection.Supplier
  association [0..1] to mara as _Material on _Material.matnr = $projection.Material
{
  key Header.ebeln as PurchaseOrder,
  key Item.ebelp   as PurchaseOrderItem,
      Header.lifnr as Supplier,
      Item.matnr   as Material,
      Item.loekz   as DeletionIndicator,
      Header.waers as Currency,

      @Semantics.amount.currencyCode: 'Currency'
      Item.netwr   as NetOrderValue,

      _Supplier,
      _Material
}
```

## Extension

```abap
extend view entity ZI_CEG_PurchaseOrderItem with
{
  case when Item.netwr < 1000  then cast('LOW'  as abap.char(6))
       when Item.netwr < 10000 then cast('MID'  as abap.char(6))
       else                         cast('HIGH' as abap.char(6)) end    as ZZ_ValueBand,

  case when Item.loekz = ''    then cast('ACTIVE'  as abap.char(8))
       else                         cast('DELETED' as abap.char(8)) end as ZZ_DeletionStatus
}
```

## Walkthrough

- **Associations `[0..1]`**: an association is a join that is only resolved when someone navigates through it (for example `_Supplier.name1`) or consumes it. A plain `join`, as in [exercise 1](01-sales-order-item.md), is always executed. The cardinality `[0..1]` tells the optimizer that a supplier or material match returns at most one row, so rows are not multiplied.
- **Exposed associations**: `_Supplier` and `_Material` are listed in the element list so that consumers can use them.
- **Extension**: `extend view entity ... with { ... }` adds elements to the base view. The new fields appear when the base view is selected; the base view source is unchanged.
- **Calculated fields**: `CASE` with an explicit `cast` gives the result a fixed type. `ZZ_ValueBand` groups the net value in three bands; `ZZ_DeletionStatus` turns the deletion indicator into a readable status.
- **`ZZ_` prefix**: the usual convention for fields added by an extension.

## Design decisions

- **`viewEnhancementCategory: #PROJECTION_LIST`**: required on the base view; the ADT default `#NONE` blocks extensions.
- **No header annotations on the extension**: annotations such as `@EndUserText.label` are not allowed at the head of an entity extension; only element annotations are.
- **Limitation**: the value bands compare `NETWR` with a literal, ignoring the document currency. A production version would convert to a common currency first.
