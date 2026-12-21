@AbapCatalog.viewEnhancementCategory: [ #PROJECTION_LIST ]

@AccessControl.authorizationCheck: #NOT_REQUIRED

@EndUserText.label: 'Purchase order items with associations'

@Metadata.ignorePropagatedAnnotations: true

define view entity ZI_CEG_PurchaseOrderItem
  as select from ekko as Header

    inner join   ekpo as Item   on Item.ebeln = Header.ebeln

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
