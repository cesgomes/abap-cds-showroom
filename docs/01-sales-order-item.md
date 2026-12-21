# Exercise 1 - SD: sales order items (joins and parameters)

[Back to README](../README.md)

## Objective

Model sales order items with their customer, filtered by a date range and shown in a currency chosen by the caller. It covers the basics of a CDS view entity: joins, `WHERE`, parameters and currency conversion.

## Objects

| Object | Type | Description |
|---|---|---|
| `ZI_CEG_SalesOrderItem` | CDS view entity (DDLS) | Sales order items with customer |

## Data model

| Table | Alias | Role |
|---|---|---|
| `VBAK` | `Header` | Sales document header |
| `VBAP` | `Item` | Sales document item |
| `KNA1` | `Customer` | Customer master (general data) |

## Code

```abap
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
  key Header.vbeln       as SalesOrder,
  key Item.posnr         as SalesOrderItem,
      Header.erdat       as CreationDate,
      Header.kunnr       as SoldToParty,
      Customer.name1     as CustomerName,
      Item.matnr         as Material,
      $parameters.p_currency as DisplayCurrency,

      @Semantics.amount.currencyCode: 'DisplayCurrency'
      currency_conversion(amount             => Item.netwr,
                          source_currency    => Header.waerk,
                          target_currency    => $parameters.p_currency,
                          exchange_rate_date => $parameters.p_date_to,
                          error_handling     => 'SET_TO_NULL') as NetAmount
}
where Header.erdat between $parameters.p_date_from and $parameters.p_date_to
```

## Walkthrough

- **`inner join vbap`**: a header without items is not interesting here, so the item join is an inner join. The result has one row per order item.
- **`left outer join kna1`**: keeps the item even if the customer record is missing; `CustomerName` is then empty. In practice every sales order has a customer, so this join is mainly there to show the difference to an inner join.
- **`with parameters`**: CDS parameters do not accept ranges, so the date interval is two parameters (`p_date_from`, `p_date_to`) combined with `BETWEEN`.
- **`currency_conversion`**: converts the item net value from the document currency (`VBAK-WAERK`) to the currency requested in `p_currency`, using the rate at the end of the interval. `error_handling => 'SET_TO_NULL'` returns an empty value instead of raising an error when there is no exchange rate.
- **`@Semantics.amount.currencyCode`**: an amount field must point to a currency field of the same view, which is why `DisplayCurrency` is exposed.
- **Elements** use CamelCase English aliases instead of the technical field names.

## Design decisions

- **View entity instead of a classic DDIC-based view**: no SQL view name, client handling is automatic, and it is the current recommendation on S/4HANA 2023.
- **`authorizationCheck: #NOT_REQUIRED`**: this exercise is about modelling; access control is covered in [exercise 3](03-journal-entry-item.md).
- **`viewEnhancementCategory: #NONE`** (ADT default): the view is not meant to be extended. Exercise 2 shows an extensible view.

## How to try it

Open the view in ADT and run it with F8. The parameters are entered in the internal ABAP format: dates as `YYYYMMDD` (for example `20230101` and `20261231`) and the currency as a currency code. If the result is empty, widen the date range.
