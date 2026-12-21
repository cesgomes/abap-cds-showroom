# ABAP CDS Showroom

Hands-on portfolio of **ABAP CDS (Core Data Services)** built on a SAP S/4HANA 2023 system, using **standard SAP tables only**. Five exercises, each in a different SAP module, covering the main CDS concepts: joins and parameters, associations and extensions, access control, hierarchies and OData exposure.

**Author:** Carlos Eduardo da Silva Gomes, Senior SAP ABAP Developer (20+ years) · [LinkedIn](https://www.linkedin.com/in/carlo-eduardo-gomes-5825b0ab)

> **Status: work in progress.** The table below is updated as each exercise is activated and pushed.

## Contents

| # | Module | CDS concepts | Main objects | Status |
|---|---|---|---|---|
| 1 | SD | `JOIN` (inner / left outer), `WHERE`, `WITH PARAMETERS`, currency conversion | `ZI_CEG_SalesOrderItem` | Completed |
| 2 | MM | Associations `[0..1]`, `EXTEND VIEW` with calculated fields | `ZI_CEG_PurchaseOrderItem`, `ZE_CEG_PurchaseOrderItem` | Completed |
| 3 | FI | Access control (`DEFINE ROLE`), aggregation and currency annotations | `ZI_CEG_JournalEntryItem` + DCLS | Completed |
| 4 | PS | `DEFINE HIERARCHY` (parent-child tree of WBS elements), self-association as hierarchy source | `ZI_CEG_WbsElementSource`, `ZH_CEG_WbsHierarchy` | Completed |
| 5 | PP | Interface and consumption views, UI annotations, unit conversion, OData V2 service (service definition + binding) | `ZI_CEG_ProductionOrderItem`, `ZC_CEG_ProductionKPI`, `ZUI_CEG_PRODUCTION_KPI` + `_O2` | Completed |

Each exercise has a write-up in [`docs/`](docs/) with the objective, the objects created, a code walkthrough and the design decisions.

## Environment

- SAP S/4HANA 2023 (ABAP Platform 7.58) on SAP HANA 2.0
- ABAP Development Tools (Eclipse)
- [abapGit](https://abapgit.org) for version control

Exercise 5 is exposed as an OData V2 service through a Service Definition and a Service Binding.

## Naming conventions

SAP VDM style with a `Z` prefix:

| Prefix | Layer | Example |
|---|---|---|
| `ZI_` | Interface view (reusable data model) | `ZI_CEG_SalesOrderItem` |
| `ZC_` | Consumption view (UI / service) | `ZC_CEG_ProductionKPI` |
| `ZE_` | Extension view | `ZE_CEG_PurchaseOrderItem` |
| `ZH_` | CDS hierarchy | `ZH_CEG_WbsHierarchy` |
| `ZUI_` | Service definition / binding | `ZUI_CEG_PRODUCTION_KPI_O2` |

Elements are in CamelCase English (`SalesOrder`, `CustomerName`), associations start with an underscore (`_Customer`) and parameters with `p_` (`p_date_from`).

## How to import

1. In the ABAP system, create a package (for example `$ZPORTFOLIO_CDS`).
2. In abapGit, choose **New Online**, enter this repository URL and the package, and set **Folder logic: PREFIX** with starting folder `/src/`.
3. **Pull** and activate the objects (Ctrl+Shift+F3 in ADT).

Requires a system with the standard tables used by each exercise.

## Notes

- Everything here was built on a training system. No customer data or code is included, and only SAP standard tables are read.
- Field names follow the standard data dictionary of the release above. If a field differs in another release, adjust the view accordingly.

## Resumen en español

Portafolio práctico de **ABAP CDS** sobre SAP S/4HANA 2023, usando solo tablas estándar de SAP. Cinco ejercicios, cada uno en un módulo distinto (SD, MM, FI, PS, PP), que cubren joins y parámetros, asociaciones y extensiones, control de acceso, jerarquías y exposición como servicio OData. El código se versiona con abapGit; la guía de importación está en la sección *How to import*.

## License

[MIT](LICENSE)
