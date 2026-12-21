define hierarchy ZH_CEG_WbsHierarchy
  as parent child hierarchy(
    source ZI_CEG_WbsElementSource
    child to parent association _Parent
    start where
      ParentWbs is initial
    siblings order by
      WbsExternalId
  )
{
  key WbsElement,
      ParentWbs,
      WbsExternalId,
      Description,
      $node.hierarchy_level as HierarchyLevel,
      $node.hierarchy_rank  as HierarchyRank
}
