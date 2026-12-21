define view entity ZI_CEG_WbsElementSource
  as select from prhi as Tree
    inner join   prps as Wbs on Wbs.pspnr = Tree.posnr
  association [0..1] to ZI_CEG_WbsElementSource as _Parent
    on $projection.ParentWbs = _Parent.WbsElement
{
  key Tree.posnr as WbsElement,
      Tree.up    as ParentWbs,
      Wbs.posid  as WbsExternalId,
      Wbs.post1  as Description,
      Wbs.psphi  as Project,
      _Parent
}
