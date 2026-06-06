use functionset UAVFMSSystemFunctions
use block FMC_FlightSoftware

hdef functionset FMC_SoftwareFunctions
  name "FMC Software Functions (DO-178C Design)"
  description """
    Software-level functional decomposition of the FMC flight software, decomposing the
    system flight-plan, guidance, autopilot, mode, and health functions into software units.
    """
  owner "FMC Software Team"
  safetylevel SIL-3
  tags "FMC", "software-functions", "DO-178C"

  def function FMC_FlightPlanSW
    name "Flight Plan Software"
    description "Flight-plan storage, sequencing, and mission-item execution"
    owner "FMC Software Team"
    level module
    safetylevel SIL-3
    functiontype function
    decomposedfrom ref function FlightPlanManagement
    allocatedto ref block FMC_FlightSoftware

  def function FMC_GuidanceSW
    name "Guidance/Autopilot Software"
    description "Guidance laws and autopilot inner loops"
    owner "FMC Software Team"
    level module
    safetylevel SIL-3
    functiontype function
    decomposedfrom ref function GuidanceLaw
    allocatedto ref block FMC_FlightSoftware

  def function FMC_ModeSW
    name "Mode Logic Software"
    description "Flight-mode state machine and fly-away monitor"
    owner "FMC Software Team"
    level module
    safetylevel SIL-3
    functiontype function
    decomposedfrom ref function ModeManagement
    allocatedto ref block FMC_FlightSoftware

  def function FMC_HealthSW
    name "Health/BIT Software"
    description "Built-in test and vehicle health aggregation"
    owner "FMC Software Team"
    level module
    safetylevel SIL-2
    functiontype function
    decomposedfrom ref function HealthMonitoring
    allocatedto ref block FMC_FlightSoftware
