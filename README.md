# UAV Flight Management System — Sylang MBSE Digital Twin

A complete **Model-Based Systems Engineering** model of a **UAV flight management system /
autopilot**, authored in [Sylang](https://github.com/balaji-embedcentrum/sylang). It
demonstrates a full **DO-178C / DO-254 DAL-B** aerospace development under **ARP4754A** with
the safety assessment per **ARP4761** — from operator requirements down to software/hardware
requirements and verification — all cross-referenced into one connected digital twin.

Part of a family of Sylang demo projects spanning **automotive, aerospace, and medical**
domains. (DAL is mapped to Sylang's `SIL-1..4` safety levels: DAL-B → SIL-3.)

## What's modeled

- **Product line** with three variants — Small UAS (remotely piloted, DAL-C), Tactical UAS
  (automatic, DAL-B), MALE UAS (autonomous, DAL-B, airspace-integrated).
- **Stakeholder layer (ARP4754A)** — operator and certification requirements (STANAG 4671,
  ARP4754A/4761, DO-178C, DO-254, DO-365 DAA, DO-160G).
- **System layer (ARP4754A)** — system requirements, functions, the system block, interfaces,
  operating modes, and use cases.
- **Safety assessment (ARP4761)** — item definition, FHA, five safety objectives, safety
  mechanisms (geofencing, lost-link, independent flight termination), system FMEA, and fault
  trees for fly-away and loss of containment.
- **Seven items** — FlightManagementComputer, NavigationFilter, CommandControlDatalink,
  ContingencyManagement, SensorSuite, PowerManagement, ServoActuatorInterface — with a
  DO-178C software / DO-254 hardware split where applicable.
- **Verification** — system qualification and DO-178C software verification suites.

## Structure

Organized by aerospace process (`01_PLE_…`, `02_ARP4754A_…`, … `08_…`). See
[CLAUDE.md](CLAUDE.md) for the full folder map, traceability flow, and Sylang conventions.

## Key safety concept

UAS safety functions (geofencing, lost-link contingency, independent armed flight termination)
are partitioned from mission execution. Loss of containment requires both a breach driver and a
geofence-monitor failure (fault-tree AND gate); flight termination is independent and
authenticated to avoid inadvertent activation.

## Tooling

Open the folder in **Sylang Studio**, or validate from the `sylang-core` CLI:

```
node packages/cli/dist/cli.js parse .
```

## License

Demonstration content for the Sylang MBSE toolchain.
