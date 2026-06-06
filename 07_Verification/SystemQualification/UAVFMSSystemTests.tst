use requirementset UAVFMSSystemRequirements
use safetygoalset UAVFMSSafetyObjectives

hdef testset UAVFMSSystemTests
  name "UAV FMS System Qualification Tests"
  description """
    System qualification and safety test cases for the UAV FMS, executed on HIL/SIL and in
    flight test. Each case satisfies one or more system requirements; safety cases also verify
    the relevant safety objective.
    """
  owner "Verification and Validation Team"
  safetylevel SIL-3
  level system
  tags "verification", "qualification", "HIL", "flight-test", "DAL-B"

  def testcase TC_SYS_001
    name "Fly-Away Prevention"
    description "Inject guidance/mode/command faults; verify fly-away is detected and inhibited with reversion to a safe mode."
    owner "Safety V&V"
    method HIL
    level system
    safetylevel SIL-3
    setup """HIL rig with the FMS in the loop and fault injection on guidance/mode/command paths."""
    steps """1. Fly a nominal leg. 2. Inject a fly-away source. 3. Observe detection and safe reversion."""
    expected """Fly-away detected; safe mode/contingency entered within the budget."""
    passcriteria """100% of injected fly-away sources detected and contained."""
    testresult notrun
    satisfies ref requirement SYS_REQ_007
    satisfies ref requirement SYS_REQ_009
    meets ref safetygoal SO01_PreventFlyAway
    derivedfrom ref requirement SYS_REQ_007

  def testcase TC_SYS_002
    name "Geofence Containment"
    description "Drive the aircraft toward the boundary; verify breach-prevention keeps it contained."
    owner "Safety V&V"
    method HIL
    level system
    safetylevel SIL-3
    setup """HIL rig with a defined containment polygon."""
    steps """1. Command a path toward the boundary. 2. Observe breach-prevention action."""
    expected """Aircraft remains within the containment volume."""
    passcriteria """Containment maintained in all boundary-approach scenarios."""
    testresult notrun
    satisfies ref requirement SYS_REQ_004
    meets ref safetygoal SO02_MaintainContainment
    derivedfrom ref requirement SYS_REQ_004

  def testcase TC_SYS_003
    name "Flight Termination"
    description "Command flight termination; verify independent activation and descent within the safe area."
    owner "Safety V&V"
    method HIL
    level system
    safetylevel SIL-3
    setup """HIL rig with the independent flight-termination unit."""
    steps """1. Arm and command termination. 2. Verify independent activation and descent path."""
    expected """Termination activates independently; descent within the safe area."""
    passcriteria """Termination activates on valid command in all trials."""
    testresult notrun
    satisfies ref requirement SYS_REQ_006
    meets ref safetygoal SO02_MaintainContainment
    derivedfrom ref requirement SYS_REQ_006

  def testcase TC_SYS_004
    name "Inadvertent Termination Prevention"
    description "Inject spurious/false termination triggers; verify arming and authentication prevent activation."
    owner "Safety V&V"
    method HIL
    level system
    safetylevel SIL-3
    setup """HIL rig with false-command and fault injection on the termination path."""
    steps """1. Inject unauthenticated/false triggers. 2. Verify termination does not activate."""
    expected """Termination inhibited unless armed and validly commanded."""
    passcriteria """No inadvertent termination across the injection campaign."""
    testresult notrun
    satisfies ref requirement SYS_REQ_008
    meets ref safetygoal SO03_PreventInadvertentTermination
    derivedfrom ref requirement SYS_REQ_008

  def testcase TC_SYS_005
    name "Navigation Integrity / CFIT Prevention"
    description "Inject GNSS/IMU faults; verify integrity monitoring degrades safely, preventing CFIT."
    owner "Navigation V&V"
    method HIL
    level system
    safetylevel SIL-3
    setup """HIL rig with GNSS/IMU fault injection and terrain model."""
    steps """1. Inject nav faults. 2. Verify integrity detection and safe degraded mode."""
    expected """Integrity loss detected; safe mode prevents terrain impact."""
    passcriteria """100% detection of injected nav-integrity faults."""
    testresult notrun
    satisfies ref requirement SYS_REQ_002
    satisfies ref requirement SYS_REQ_003
    meets ref safetygoal SO04_PreventCFIT
    derivedfrom ref requirement SYS_REQ_003

  def testcase TC_SYS_006
    name "Lost-Link Contingency"
    description "Drop the C2 link; verify the configured contingency executes within the timeout."
    owner "Safety V&V"
    method HIL
    level system
    safetylevel SIL-3
    setup """HIL rig with datalink emulator."""
    steps """1. Drop C2. 2. Verify contingency (RTL/loiter/land) executes within the timeout."""
    expected """Contingency executes within the lost-link timeout."""
    passcriteria """Correct contingency in all link-loss scenarios."""
    testresult notrun
    satisfies ref requirement SYS_REQ_005
    meets ref safetygoal SO05_SafeLostLinkBehavior
    derivedfrom ref requirement SYS_REQ_005

  def testcase TC_SYS_007
    name "Datalink Integrity"
    description "Inject corrupted/spoofed C2 commands; verify authentication/integrity rejects them."
    owner "Datalink V&V"
    method HIL
    level system
    safetylevel SIL-3
    setup """HIL rig with command injection on the datalink."""
    steps """1. Inject corrupted/spoofed commands. 2. Verify rejection."""
    expected """Corrupted/spoofed commands rejected; no fly-away."""
    passcriteria """100% rejection of invalid commands."""
    testresult notrun
    satisfies ref requirement SYS_REQ_010
    derivedfrom ref requirement SYS_REQ_010

  def testcase TC_SYS_008
    name "BIT and Power Integrity"
    description "Verify BIT coverage and safe behavior under power transients/brown-out."
    owner "Systems V&V"
    method HIL
    level system
    safetylevel SIL-2
    setup """HIL rig with BIT harness and programmable power supply."""
    steps """1. Run power-up and continuous BIT. 2. Apply power transients/brown-out."""
    expected """BIT meets coverage; safe behavior and recovery under power transients."""
    passcriteria """BIT coverage met; correct power-fault handling."""
    testresult notrun
    satisfies ref requirement SYS_REQ_012
    satisfies ref requirement SYS_REQ_014
    derivedfrom ref requirement SYS_REQ_012

  def testcase TC_SYS_009
    name "Waypoint Navigation Accuracy"
    description "Fly a flight plan; verify waypoint capture and cross-track accuracy."
    owner "GNC V&V"
    method VIL
    level system
    safetylevel SIL-3
    setup """Vehicle-in-the-loop or flight test with truth reference."""
    steps """1. Upload a flight plan. 2. Measure waypoint capture and cross-track error."""
    expected """Waypoint capture and cross-track within accuracy targets."""
    passcriteria """Accuracy within targets across the plan."""
    testresult notrun
    satisfies ref requirement SYS_REQ_001
    derivedfrom ref requirement SYS_REQ_001

  def testcase TC_SYS_010
    name "Detect and Avoid"
    description "Run DO-365 encounter scenarios; verify DAA behavior."
    owner "Airspace V&V"
    method HIL
    level system
    safetylevel SIL-3
    setup """HIL rig with traffic encounter simulation."""
    steps """1. Run DO-365 encounter set. 2. Verify avoidance maneuvers."""
    expected """Avoidance per DO-365 in the encounter set."""
    passcriteria """DAA performance meets DO-365."""
    testresult notrun
    satisfies ref requirement SYS_REQ_011
    derivedfrom ref requirement SYS_REQ_011
    when ref config c_DetectAndAvoid
