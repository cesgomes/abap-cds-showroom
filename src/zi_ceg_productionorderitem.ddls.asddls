@AccessControl.authorizationCheck: #NOT_REQUIRED

@EndUserText.label: 'Production order items'

define view entity ZI_CEG_ProductionOrderItem
  with parameters
    p_date_from : datum,
    p_date_to   : datum,
    p_unit      : meins

  as select from afko as Header

    inner join   afpo as Item   on Item.aufnr = Header.aufnr

{
  key Header.aufnr                                     as ProductionOrder,
  key Item.posnr                                       as ProductionOrderItem,

      Item.matnr                                       as Material,
      Item.pwerk                                       as Plant,
      Header.gstrp                                     as BasicStartDate,
      $parameters.p_unit                               as DisplayUnit,

      @Semantics.quantity.unitOfMeasure: 'DisplayUnit'
      unit_conversion(quantity       => Item.psmng,
                      source_unit    => Item.meins,
                      target_unit    => $parameters.p_unit,
                      error_handling => 'SET_TO_NULL') as PlannedQuantity,

      @Semantics.quantity.unitOfMeasure: 'DisplayUnit'
      unit_conversion(quantity       => Item.wemng,
                      source_unit    => Item.meins,
                      target_unit    => $parameters.p_unit,
                      error_handling => 'SET_TO_NULL') as DeliveredQuantity
}

where Header.gstrp between $parameters.p_date_from and $parameters.p_date_to
