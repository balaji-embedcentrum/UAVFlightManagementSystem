use functionset UAVFMSSystemFunctions
use block NAV_FilterSoftware

hdef functionset NAV_SoftwareFunctions
  name "Navigation Filter Software Functions (DO-178C Design)"
  description """
    Software-level functional decomposition of the navigation filter software, decomposing
    the system NavigationEstimation function into the EKF propagation/measurement-update
    kernel and the RAIM integrity monitor.
    """
  owner "Navigation Software Team"
  safetylevel SIL-3
  tags "NavigationFilter", "software-functions", "DO-178C", "EKF", "RAIM"

  def function NAV_EKF_SW
    name "EKF Propagation and Measurement Update Software"
    description "15-state GNSS/INS EKF: strapdown mechanisation at 400 Hz, GNSS/barometric/airspeed measurement updates, and GNSS-denied dead-reckoning coasting"
    owner "Navigation Software Team"
    level module
    safetylevel SIL-3
    functiontype function
    decomposedfrom ref function NavigationEstimation
    allocatedto ref block NAV_FilterSoftware

  def function NAV_IntegrityMonitor_SW
    name "RAIM Integrity Monitor Software"
    description "Chi-squared RAIM residual monitor with FDE; computes HFOM, asserts NavDegraded flag, and logs integrity events"
    owner "Navigation Software Team"
    level module
    safetylevel SIL-3
    functiontype function
    decomposedfrom ref function NavigationEstimation
    allocatedto ref block NAV_FilterSoftware
