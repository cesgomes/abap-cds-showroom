# Exercise 3 - FI: journal entry items (access control)

[Back to README](../README.md)

## Objective

Expose accounting line items from the Universal Journal and restrict them by company code with a CDS access control (`DEFINE ROLE`).

## Objects

| Object | Type | Description |
|---|---|---|
| `ZI_CEG_JournalEntryItem` | CDS view entity (DDLS) | Journal entry items |
| `ZI_CEG_JournalEntryItem` | Access control (DCLS) | Access by company code |

The role has the same name as the view it protects.

## Data model

| Table | Role |
|---|---|
| `ACDOCA` | Universal Journal entry line items (S/4HANA) |

## View

```abap
@AbapCatalog.viewEnhancementCategory: [ #NONE ]
@AccessControl.authorizationCheck: #CHECK
@EndUserText.label: 'Journal entry items'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_CEG_JournalEntryItem
  as select from acdoca
{
  key rldnr  as Ledger,
  key rbukrs as CompanyCode,
  key gjahr  as FiscalYear,
  key belnr  as AccountingDocument,
  key docln  as LedgerGLLineItem,

      racct  as GLAccount,
      rhcur  as CompanyCodeCurrency,

      @DefaultAggregation: #SUM
      @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
      hsl    as AmountInCompanyCodeCurrency
}
```

## Access control

```abap
@EndUserText.label: 'Access by company code'
@MappingRole: true
define role ZI_CEG_JournalEntryItem {
  grant select on ZI_CEG_JournalEntryItem
    where ( CompanyCode ) = aspect pfcg_auth( F_BKPF_BUK, BUKRS, ACTVT = '03' );
}
```

## Walkthrough

- **`@AccessControl.authorizationCheck: #CHECK`**: the view requires an access control. A user only gets the rows that the role allows; without a role, a view marked `#CHECK` returns no data.
- **`aspect pfcg_auth(...)`**: links the `WHERE` condition to a classic authorization object. Here the object is the standard `F_BKPF_BUK` (company code authorization for accounting documents). The company code of each row (`CompanyCode`) is checked against `BUKRS`, with activity `03` (display).
- **`@MappingRole: true`**: marks the role as a mapping to PFCG authorizations.
- **`@DefaultAggregation: #SUM`** with **`@Semantics.amount.currencyCode`**: the amount is a summable measure with its currency, which prepares the view for analytical use.

## Design decisions

- **`ACDOCA` instead of `BKPF`/`BSEG`**: on S/4HANA, `ACDOCA` is the single source of accounting line items. On ECC, `BSEG` is a cluster table and cannot be used in CDS; the open and cleared item tables (`BSIS`, `BSAS`, ...) would be used instead.
- **Standard authorization object**: reusing `F_BKPF_BUK` keeps the example realistic and avoids a custom object.
- **Limitation**: the access control is part of the source code, but its effect depends on the authorizations of the user running the view. The exercise does not include test users with different authorizations.
