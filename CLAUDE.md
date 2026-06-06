# CLAUDE.md — UAV Flight Management System MBSE Project

This repository is a **Model-Based Systems Engineering (MBSE) digital twin** of a **UAV
flight management system / autopilot**, written entirely in **Sylang**. It is a DO-178C /
DO-254 **DAL-B** aerospace example, structured along **ARP4754A** with the safety assessment
per **ARP4761**.

It is one of a family of Sylang demo projects (automotive / aerospace / medical). The
aerospace sibling `FlightControlActuator` is DAL-A; this UAV FMS is DAL-B.

> **Safety levels:** Sylang's `safetylevel` enum supports `ASIL-A..D` and `SIL-1..4`. DAL is
> mapped to SIL here: **DAL-B → SIL-3**, DAL-C → SIL-2. The DAL is carried in `compliance`/`tags`.

## How to read this project

Folders are numbered for top-to-bottom flow and named with the aerospace process IDs:

| Folder | Process | Contents |
|---|---|---|
| `UAVFlightManagementSystemProductLine.ple` (root) | — | Product-line root (one per project) |
| `01_PLE_ProductLine/` | — | Feature model, variants (small/tactical/MALE), generated config |
| `02_ARP4754A_AircraftRequirements/` | ARP4754A | Operator + certification requirements, stakeholder use cases |
| `03_ARP4754A_SystemRequirements/` | ARP4754A | System requirements (refine the operator/cert reqs) |
| `04_ARP4754A_SystemArchitecture/` | ARP4754A | Functions, system block, interfaces, use cases, operating modes, spec |
| `05_ARP4761_SafetyAssessment/` | ARP4761 | Item, FHA, safety objectives, mechanisms, system FMEA, fault trees, dashboard |
| `06_Items/` | DO-178C / DO-254 | Seven items; each with `.blk/.req/.ifc/.flr` and a `DO178C.*` / `DO254.*` split |
| `07_Verification/` | DO-178C / ARP4754A | System qualification + software verification suites |
| `08_ProgramManagement/` | — | Agents + a brief sprint summary (snapshot — not maintained live) |
| `sylang-help/` | — | Sylang language reference (boilerplate) |

The seven items are: **FlightManagementComputer, NavigationFilter, CommandControlDatalink,
ContingencyManagement, SensorSuite, PowerManagement, ServoActuatorInterface**. Items with
software (the first four) carry `DO178C.*` and `DO254.*` subfolders; hardware-only items carry
only `DO254.*`.

## Requirement layers and traceability

```
Operator + Certification (ARP4754A, reqtype stakeholder/compliance)
        │  refinedfrom
        ▼
System requirements (ARP4754A)  ──implements──►  System functions
        │  refinedfrom                                  │ allocatedto
        ▼                                               ▼
Item requirements (06_Items)                       Item blocks
        │  refinedfrom
        ▼
Software (DO-178C) + Hardware (DO-254) requirements
        │  (verification)
        ▼
Test cases ── satisfies ──► requirements
```

The ARP4761 thread: `UAVFMSItem.itm` → `FunctionalHazardAssessment.haz` → `SafetyObjectives.sgl`
→ safety requirements (`meets ref safetygoal`) → `SafetyMechanisms.sam`, with the system FMEA +
item FMEAs feeding the fault trees (`FlyAway.fta`, `LossOfContainment.fta`).

## Key safety concept

UAS safety functions — **geofencing/containment, lost-link contingency, and an independent,
armed flight termination** — are partitioned from mission execution so a guidance/navigation
fault cannot defeat containment. Flight termination is independent (available even if the FMC
fails) and armed/authenticated (preventing inadvertent activation, itself a hazard). Navigation
integrity monitoring bounds the error feeding guidance and geofencing.

## Sylang conventions

- 2-space indentation, no tabs; one `hdef` per file with the identifier matching the filename stem.
- Every cross-file reference is `ref <type> <Name>` with a matching `use <type> <Name>`; identifiers are globally unique.
- `.vcf` is generated from a `.vml` (here `UAS_MALE.vml`); in a `.blk` the only nested `def` is `def characteristic`.

See `sylang-help/SYLANG_COMPLETE_REFERENCE.md` for the full language reference.

## Validating

```
node packages/cli/dist/cli.js parse .   # symbol counts (parse check)
node packages/cli/dist/cli.js trace .   # traceability
```
