extend view entity ZI_CEG_PurchaseOrderItem with

{
  case when Item.netwr < 1000  then cast('LOW'  as abap.char(6))
       when Item.netwr < 10000 then cast('MID'  as abap.char(6))
       else                         cast('HIGH' as abap.char(6)) end    as ZZ_ValueBand,

  case when Item.loekz = ''    then cast('ACTIVE'  as abap.char(8))
       else                         cast('DELETED' as abap.char(8)) end as ZZ_DeletionStatus
}
