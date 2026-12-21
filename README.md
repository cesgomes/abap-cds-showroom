# ABAP CDS Showroom

Hands-on portfolio of **ABAP CDS (Core Data Services)** built on a SAP S/4HANA 2023 system, using **standard SAP tables only**. Five exercises, each in a different SAP module, covering the main CDS concepts: joins and parameters, associations and extensions, access control, hierarchies, table functions (AMDP) and OData exposure.

**Author:** Carlos Eduardo da Silva Gomes, Senior SAP ABAP Developer (20+ years) · [LinkedIn](https://www.linkedin.com/in/carlo-eduardo-gomes-5825b0ab)

> **Status: work in progress.** The table below is updated as each exercise is activated and pushed.

## Contents

| # | Module | CDS concepts | Main objects | Status |
|---|---|---|---|---|
| 1 | SD | `JOIN` (inner / left outer), `WHERE`, `WITH PARAMETERS`, currency conversion | `ZI_CEG_SalesOrderItem` | Completed |
| 2 | MM | Associations `[0..1]`, `EXTEND VIEW` with calculated fields | `ZI_CEG_PurchaseOrderItem`, `ZE_CEG_PurchaseOrderItem` | Completed |
| 3 | FI | Access control (`DEFINE ROLE`), aggregation and currency annotations | `ZI_CEG_JournalEntryItem` + DCLS | Completed |
| 4 | PS · QM | `DEFINE HIERARCHY` (WBS tree), `DEFINE TABLE FUNCTION` + AMDP (SQLScript ranking) | `ZH_WbsHierarchy`, `ZTF_RejectionRanking`, `ZCL_AMDP_REJECTION_RANKING` | Planned |
| 5 | PP | Consumption view, UI annotations, unit conversion, OData exposure (3 ways) | `ZI_ProductionOrderItem`, `ZC_ProductionKPI`, `ZUI_PRODUCTION_KPI` | Planned |

Each exercise has a write-up in [`docs/`](docs/) with the objective, the objects created, a code walkthrough and the design decisions.

## Environment

- SAP S/4HANA 2023 (ABAP Platform 7.58) on SAP HANA 2.0
- ABAP Development Tools (Eclipse)
- [abapGit](https://abapgit.org) for version control

Table functions (AMDP) require SAP HANA. `@OData.publish: true` is used only in the classic-CDS variant of exercise 5, as the legacy approach, next to the Service Definition / Service Binding approach.

## Naming conventions

SAP VDM style with a `Z` prefix:

| Prefix | Layer | Example |
|---|---|---|
| `ZI_` | Interface view (reusable data model) | `ZI_SalesOrderItem` |
| `ZC_` | Consumption view (UI / service) | `ZC_ProductionKPI` |
| `ZE_` | Extension view | `ZE_PurchaseOrderItem` |
| `ZH_` | CDS hierarchy | `ZH_WbsHierarchy` |
| `ZTF_` | Table function | `ZTF_RejectionRanking` |
| `ZCL_AMDP_` | AMDP class | `ZCL_AMDP_REJECTION_RANKING` |
| `ZUI_` | Service definition / binding | `ZUI_PRODUCTION_KPI_O2` |

Elements are in CamelCase English (`SalesOrder`, `CustomerName`), associations start with an underscore (`_Customer`) and parameters with `p_` (`p_date_from`).

## How to import

1. In the ABAP system, create a package (for example `$ZPORTFOLIO_CDS`).
2. In abapGit, choose **New Online**, enter this repository URL and the package, and set **Folder logic: PREFIX** with starting folder `/src/`.
3. **Pull** and activate the objects (Ctrl+Shift+F3 in ADT).

Requires a system with the standard tables used by each exercise and, for exercise 4b, a HANA database.

## Notes

- Everything here was built on a training system. No customer data or code is included, and only SAP standard tables are read.
- Field names follow the standard data dictionary of the release above. If a field differs in another release, adjust the view accordingly.

## Resumen en español

Portafolio práctico de **ABAP CDS** sobre SAP S/4HANA 2023, usando solo tablas estándar de SAP. Cinco ejercicios, cada uno en un módulo distinto (SD, MM, FI, PS/QM, PP), que cubren joins y parámetros, asociaciones y extensiones, control de acceso, jerarquías, table functions (AMDP) y exposición como servicio OData. El código se versiona con abapGit; la guía de importación está en la sección *How to import*.

## License

[MIT](LICENSE)
