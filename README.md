# Hospital Management System (HMS) — End-to-End BRD, FRD & BPMN 2.0

> **Category:** System & Business Analysis (CBAP® / BPMN 2.0 / SQL / UAT)  
> **Summary:** Enterprise clinical & administrative requirements specification covering patient registration, EMR, lab/radiology orders, pharmacy, and billing integration.

## Architecture & Process Flow (BPMN 2.0 / State Flow)

```mermaid
flowchart LR
  A["Patient Registration & Triage"] --> B{"Insurance Eligibility Verified?"}
  B -- Yes --> C["Outpatient / Inpatient Encounter"]
  B -- No --> D["Self-Pay Deposit Workflow"]
  C --> E["Doctor Orders: Lab / Radiology / Pharmacy"]
  E --> F["Clinical Results & Dispensing"]
  F --> G["Consolidated Billing & UAT Audit Log"]
```

## Repository Structure
- `docs/BRD_FRD_Specification.md` — Business & functional requirements, stakeholder scope, NFRs, and acceptance criteria
- `docs/RTM_Traceability_Matrix.csv` — Requirement-to-UAT test case traceability matrix
- `sql/schema.sql` — Relational data model & integrity constraints

## Key Requirements Snapshot

| Req ID | Requirement | Priority | UAT Reference |
|---|---|---|---|
| `HMS-FR-01` | Verify patient insurance eligibility in < 2s prior to encounter confirmation | High | `UAT-TC-01` |
| `HMS-FR-02` | Enforce role-based audit logging on all EMR modifications | Critical | `UAT-TC-04` |
| `HMS-FR-03` | Prevent duplicate lab/radiology order submission within same encounter window | High | `UAT-TC-07` |

---

**Author:** Mohamed Shams Marghany, CBAP®  
**Focus:** Senior System & Business Analyst | Software Project Manager | Solution Architect | BI & Data Engineering  
**Contact:** shamseye@gmail.com | [LinkedIn](https://www.linkedin.com/in/mohamed-shams-pm/)
