# Exercise 4 - PS: WBS hierarchy

[Back to README](../README.md)

## Objective

Turn the flat list of WBS elements of a project into an ordered parent-child tree with a CDS hierarchy.

## Objects

| Object | Type | Description |
|---|---|---|
| `ZI_CEG_WbsElementSource` | CDS view entity (DDLS) | WBS elements, source of the hierarchy |
| `ZH_CEG_WbsHierarchy` | CDS hierarchy (DDLS) | WBS parent-child hierarchy |

## Data model

| Table | Alias | Role |
|---|---|---|
| `PRHI` | `Tree` | WBS hierarchy: `POSNR` is the node, `UP` is its parent (empty at the root) |
| `PRPS` | `Wbs` | WBS element master data: external ID (`POSID`), description (`POST1`), project (`PSPHI`) |

A project is a tree of WBS elements, for example:

```
P-100            Project
├─ P-100.1       Engineering
│  ├─ P-100.1.1  Basic design
│  └─ P-100.1.2  Detailed design
└─ P-100.2       Assembly
```

## Source view

```abap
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
```

## Hierarchy

```abap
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
```

## Walkthrough

- **Self-association `_Parent [0..1]`**: each node has at most one parent. The source view points to itself, and the hierarchy uses this association to walk from child to parent. The association must be exposed in the element list.
- **`start where ParentWbs is initial`**: defines the roots. `PRHI-UP` is empty (the initial value) at the top of the project.
- **`siblings order by WbsExternalId`**: mandatory; it sets the order of sibling nodes and therefore the traversal order.
- **`$node.hierarchy_level` / `$node.hierarchy_rank`**: hierarchy attributes provided by the framework: the level of the node (1 at the root) and its position in the depth-first traversal.

For the example project, the result is:

| WbsExternalId | Level | Rank |
|---|---|---|
| P-100 | 1 | 1 |
| P-100.1 | 2 | 2 |
| P-100.1.1 | 3 | 3 |
| P-100.1.2 | 3 | 4 |
| P-100.2 | 2 | 5 |

## Design decisions

- **`PRHI` as the source**: a CDS hierarchy needs exactly one parent per node, and `PRHI` guarantees it by structure. Document flows (for example the sales document flow `VBFA`) can have several predecessors per document, so they do not form a tree.
- **Hierarchy evaluated in the database**: level and order are computed by SAP HANA, with no recursive loop in ABAP.
- **Scope**: this exercise only builds the hierarchy; it is not consumed by a view or a service here.
