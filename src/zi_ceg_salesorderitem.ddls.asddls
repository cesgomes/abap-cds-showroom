@AbapCatalog.viewEnhancementCategory: [ #NONE ]

@AccessControl.authorizationCheck: #NOT_REQUIRED

@EndUserText.label: 'Sales order items with customer'

@Metadata.ignorePropagatedAnnotations: true

define view entity ZI_CEG_SalesOrderItem
  with parameters
    p_date_from : abap.dats,
    p_date_to   : abap.dats,
    p_currency  : abap.cuky

  as select from    vbak as Header

    inner join      vbap as Item     on Item.vbeln = Header.vbeln
    left outer join kna1 as Customer on Customer.kunnr = Header.kunnr

{
  key Header.vbeln                                             as SalesOrder,
  key Item.posnr                                               as SalesOrderItem,

      Header.erdat                                             as CreationDate,
      Header.kunnr                                             as SoldToParty,
      Customer.name1                                           as CustomerName,
      Item.matnr                                               as Material,
      $parameters.p_currency                                   as DisplayCurrency,

      @Semantics.amount.currencyCode: 'DisplayCurrency'
      currency_conversion(amount             => Item.netwr,
                          source_currency    => Header.waerk,
                          target_currency    => $parameters.p_currency,
                          exchange_rate_date => $parameters.p_date_to,
                          error_handling     => 'SET_TO_NULL') as NetAmount
}

where Header.erdat between $parameters.p_date_from and $parameters.p_date_to
