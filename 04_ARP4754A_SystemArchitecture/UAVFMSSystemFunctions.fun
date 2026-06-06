use featureset UAVFMSFeatures
use configset UAVFMSFeatures_Config
use interfaceset UAVFMSSystemInterfaces
use block FlightManagementComputer
use block NavigationFilter
use block SensorSuite
use block CommandControlDatalink
use block ContingencyManagement
use block ServoActuatorInterface
use block PowerManagement

hdef functionset UAVFMSSystemFunctions
  name """UAV Flight Management System Functions"""
  description """
    System-level functional decomposition of the UAV FMS: navigation state estimation,
    guidance and autopilot control, flight-plan and mode management, datalink handling, and
    the UAS safety functions (geofencing, lost-link contingency, flight termination). Each
    function is allocated to an item, traced to features, and wired to interface signals.
  """
  owner """System Architecture Team"""
  safetylevel SIL-3
  tags "UAS", "FMS", "system-functions", "DAL-B"

  def function FlightPlanManagement
    name """Flight Plan Management"""
    description """Manages the flight plan (waypoints, mission items) and sequences mission execution."""
    owner """FMS Team"""
    level system
    safetylevel SIL-3
    functiontype solution
    needs ref signal C2Command
    provides ref signal FlightPlan
    enables ref feature FlightManagement
    allocatedto ref block FlightManagementComputer

  def function GuidanceLaw
    name """Guidance Law"""
    description """Computes lateral and vertical guidance commands to follow the flight plan."""
    owner """GNC Team"""
    level system
    safetylevel SIL-3
    functiontype function
    needs ref signal FlightPlan
    needs ref signal NavState
    provides ref operation GuidanceOp
    provides ref signal GuidanceCommand
    enables ref feature Guidance
    allocatedto ref block FlightManagementComputer
    decomposesto ref function AutopilotControl

  def function AutopilotControl
    name """Autopilot Control"""
    description """Inner-loop attitude/rate control producing actuator commands from guidance commands."""
    owner """GNC Team"""
    level system
    safetylevel SIL-3
    functiontype function
    needs ref signal GuidanceCommand
    needs ref signal NavState
    provides ref signal ActuatorCommand
    enables ref feature Guidance
    allocatedto ref block FlightManagementComputer
    decomposedfrom ref function GuidanceLaw

  def function ModeManagement
    name """Flight Mode Management"""
    description """Manages flight modes (auto, manual, RTL, loiter, land) and transitions."""
    owner """FMS Team"""
    level system
    safetylevel SIL-3
    functiontype function
    needs ref signal LinkStatus
    provides ref signal FlightMode
    enables ref feature FlightManagement
    allocatedto ref block FlightManagementComputer

  def function HealthMonitoring
    name """Health Monitoring"""
    description """Built-in test and vehicle health aggregation."""
    owner """FMS Team"""
    level system
    safetylevel SIL-2
    functiontype function
    provides ref signal VehicleHealth
    enables ref feature HealthMonitor
    allocatedto ref block FlightManagementComputer

  def function NavigationEstimation
    name """Navigation State Estimation"""
    description """GNSS/INS sensor-fusion EKF producing the vehicle navigation state."""
    owner """Navigation Team"""
    level system
    safetylevel SIL-3
    functiontype function
    needs ref signal GNSSData
    needs ref signal IMUData
    needs ref signal AirData
    provides ref operation NavigationOp
    provides ref signal NavState
    enables ref feature Navigation
    allocatedto ref block NavigationFilter

  def function SensorAcquisition
    name """Sensor Acquisition"""
    description """Acquires and conditions GNSS, IMU, magnetometer, and air-data sensor signals."""
    owner """Sensors Team"""
    level system
    safetylevel SIL-3
    functiontype function
    provides ref signal GNSSData
    provides ref signal IMUData
    provides ref signal MagData
    enables ref feature Navigation
    allocatedto ref block SensorSuite

  def function AirDataComputation
    name """Air Data Computation"""
    description """Computes airspeed, altitude, and angle-of-attack from pitot/static sensors."""
    owner """Sensors Team"""
    level system
    safetylevel SIL-3
    functiontype function
    provides ref signal AirData
    enables ref feature Navigation
    allocatedto ref block SensorSuite

  def function DatalinkManagement
    name """Datalink Management"""
    description """Manages the C2 uplink and telemetry downlink, with link monitoring and integrity."""
    owner """Datalink Team"""
    level system
    safetylevel SIL-3
    functiontype function
    needs ref signal VehicleHealth
    provides ref operation DatalinkOp
    provides ref signal C2Command
    provides ref signal TelemetryData
    provides ref signal LinkStatus
    enables ref feature Datalink
    allocatedto ref block CommandControlDatalink

  def function ContingencyHandling
    name """Contingency Handling"""
    description """Detects loss of C2 link and executes the safe contingency (RTL, loiter, land)."""
    owner """Safety Team"""
    level system
    safetylevel SIL-3
    functiontype function
    needs ref signal LinkStatus
    provides ref operation ContingencyOp
    detects ref failuremode FM_DL_LinkLoss
    enables ref feature LostLinkManagement
    allocatedto ref block ContingencyManagement

  def function GeofenceMonitoring
    name """Geofence Monitoring"""
    description """Monitors the vehicle position against the containment boundary and triggers breach-prevention."""
    owner """Safety Team"""
    level system
    safetylevel SIL-3
    functiontype function
    needs ref signal NavState
    provides ref signal GeofenceStatus
    detects ref failuremode FM_NAV_EstimateDivergence
    enables ref feature Geofencing
    allocatedto ref block ContingencyManagement

  def function FlightTerminationControl
    name """Flight Termination Control"""
    description """Independent flight termination to bring the aircraft down within a safe area when commanded or on uncontainable fault."""
    owner """Safety Team"""
    level system
    safetylevel SIL-3
    functiontype function
    needs ref signal GeofenceStatus
    provides ref operation TerminationOp
    provides ref signal TerminationCommand
    enables ref feature FlightTermination
    allocatedto ref block ContingencyManagement

  def function ActuatorCommandOutput
    name """Actuator Command Output"""
    description """Drives the control-surface servos and propulsion ESC from autopilot commands."""
    owner """Actuation Team"""
    level system
    safetylevel SIL-3
    functiontype function
    needs ref signal ActuatorCommand
    provides ref operation ActuatorOutputOp
    enables ref feature Guidance
    allocatedto ref block ServoActuatorInterface

  def function PowerSystemManagement
    name """Power System Management"""
    description """Manages and monitors the avionics power, providing power-good status and protection."""
    owner """Power Team"""
    level system
    safetylevel SIL-2
    functiontype function
    provides ref signal PowerStatus
    enables ref feature CoreFunctions
    allocatedto ref block PowerManagement
