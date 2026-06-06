use functionset UAVFMSSystemFunctions
use block DL_ProtocolStack

hdef functionset DL_SoftwareFunctions
  name "Datalink Software Functions (DO-178C Design)"
  description """
    Software-level functional decomposition of the datalink protocol stack, decomposing the
    system datalink-management function into authentication/decryption, telemetry, and
    link-monitoring software units allocated to the protocol-stack block.
    """
  owner "Datalink Software Team"
  safetylevel SIL-3
  tags "datalink", "software-functions", "DO-178C"

  def function DL_AuthDecryptSW
    name "C2 Authentication / Decryption"
    description "Authenticates and decrypts C2 uplink commands and rejects corrupted/spoofed frames"
    owner "Datalink Software Team"
    level module
    safetylevel SIL-3
    functiontype function
    decomposedfrom ref function DatalinkManagement
    allocatedto ref block DL_ProtocolStack

  def function DL_TelemetrySW
    name "Telemetry Encoding"
    description "Encodes and schedules the telemetry downlink"
    owner "Datalink Software Team"
    level module
    safetylevel SIL-2
    functiontype function
    decomposedfrom ref function DatalinkManagement
    allocatedto ref block DL_ProtocolStack

  def function DL_LinkMonitorSW
    name "Link Monitor"
    description "Monitors link quality and declares lost-link on timeout"
    owner "Datalink Software Team"
    level module
    safetylevel SIL-3
    functiontype function
    decomposedfrom ref function DatalinkManagement
    allocatedto ref block DL_ProtocolStack
