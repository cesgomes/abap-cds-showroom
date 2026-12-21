@AccessControl.authorizationCheck: #NOT_REQUIRED

@EndUserText.label: 'Production KPI by material'

@UI.headerInfo: { typeName: 'Material',
                  typeNamePlural: 'Materials',
                  title: { type: #STANDARD, value: 'Material' } }

define view entity ZC_CEG_ProductionKPI
  with parameters
    p_date_from : datum,
    p_date_to   : datum,
    p_unit      : meins

  as select from ZI_CEG_ProductionOrderItem(
                   p_date_from : $parameters.p_date_from,
                   p_date_to   : $parameters.p_date_to,
                   p_unit      : $parameters.p_unit)

{
      @UI.lineItem: [ { position: 10 } ]
      @UI.selectionField: [ { position: 10 } ]
  key Material,

      @UI.lineItem: [ { position: 20 } ]
      @UI.selectionField: [ { position: 20 } ]
  key Plant,

      DisplayUnit,

      @Semantics.quantity.unitOfMeasure: 'DisplayUnit'
      @UI.lineItem: [ { position: 30 } ]
      sum(PlannedQuantity)   as TotalPlanned,

      @Semantics.quantity.unitOfMeasure: 'DisplayUnit'
      @UI.lineItem: [ { position: 40 } ]
      sum(DeliveredQuantity) as TotalDelivered,

      @UI.lineItem: [ { position: 50 } ]
      count(*)               as OrderItemCount
}

group by Material,
         Plant,
         DisplayUnit
