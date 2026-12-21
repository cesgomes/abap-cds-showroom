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
