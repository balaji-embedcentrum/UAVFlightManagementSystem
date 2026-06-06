hdef specification UAVFMSSystemSpec
  name "UAV Flight Management System — System Specification"
  description """
    Reactive system specification for the UAV FMS, generated from the Sylang MBSE model.
    Covers stakeholder requirements, architecture, functions, traceability, and the ARP4761
    safety assessment.
    """
  owner "Systems Engineering Team"
  version "1.0"

  def section Overview
    name "1. System Overview"
    description "Architecture, operating modes, and use cases"

    def spec ArchitectureOverview
      name "System Architecture"
      description "Decomposition into seven items"
      source "UAVFlightManagementSystem.blk"

    def diagram SystemBlockDiagram
      name "System Block Diagram"
      description "Hierarchical block decomposition"
      source "UAVFlightManagementSystem.blk"

    def diagram OperatingModeDiagram
      name "Operating Modes"
      description "Flight-mode state machine"
      source "UAVFMSOperatingModes.smd"

    def diagram UseCaseDiagram
      name "Operational Use Cases"
      description "Actors and operational use cases"
      source "UAVFMSUseCases.ucd"

  def section StakeholderRequirements
    name "2. Stakeholder Requirements"
    description "Operator and certification requirements (ARP4754A)"

    def table OperatorReqTable
      name "Operator Requirements"
      description "UAS operator requirements"
      source "../02_ARP4754A_AircraftRequirements/OperatorRequirements.req"
      orderby identifier asc
      columns identifier, name, safetylevel, status

    def table CertReqTable
      name "Certification Requirements"
      description "Certification and standards requirements"
      source "../02_ARP4754A_AircraftRequirements/CertificationRequirements.req"
      orderby identifier asc
      columns identifier, name, safetylevel, status

  def section SystemRequirements
    name "3. System Requirements"
    description "System requirements (ARP4754A)"

    def table FunctionalReqTable
      name "Functional Requirements"
      description "System functional requirements"
      source "../03_ARP4754A_SystemRequirements/UAVFMSSystemRequirements.req"
      where reqtype = functional
      orderby identifier asc
      columns identifier, name, description, status, safetylevel

    def table SafetyReqTable
      name "Safety Requirements (SIL-3)"
      description "Safety-critical requirements"
      source "../03_ARP4754A_SystemRequirements/UAVFMSSystemRequirements.req"
      where safetylevel = SIL-3
      orderby identifier asc
      columns identifier, name, description, safetylevel, verificationcriteria

  def section Architecture
    name "4. Functional Architecture"
    description "System functions and allocation"

    def table FunctionTable
      name "System Functions"
      description "Functional decomposition with allocation and safety level"
      source "UAVFMSSystemFunctions.fun"
      orderby identifier asc
      columns identifier, name, safetylevel, functiontype

    def spec InterfaceOverview
      name "System Interfaces"
      description "Signals, operations, datatypes, parameters"
      source "UAVFMSSystemInterfaces.ifc"

  def section Safety
    name "5. Safety Assessment (ARP4761)"
    description "FHA, objectives, FMEA, and fault trees"

    def spec ItemDefinition
      name "Item Definition"
      description "FMS item boundary and operating modes"
      source "../05_ARP4761_SafetyAssessment/UAVFMSItem.itm"

    def table SafetyObjectiveTable
      name "Safety Objectives"
      description "Safety objectives with SIL"
      source "../05_ARP4761_SafetyAssessment/SafetyObjectives.sgl"
      orderby identifier asc
      columns identifier, name, safetylevel
