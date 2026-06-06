use requirementset FMC_SoftwareReqs

hdef testset FMC_SoftwareTests
  name "FMC Software Verification Tests (DO-178C)"
  description """
    Requirements-based software verification cases for the FMC flight software per DO-178C at
    DAL-B, supporting structural coverage objectives. Each case satisfies a software requirement.
    """
  owner "FMC Software V&V"
  safetylevel SIL-3
  level module
  tags "verification", "DO-178C", "SIL"

  def testcase TC_SW_001
    name "Flight Plan Sequencing"
    description "Verify flight-plan storage and waypoint/mission-item sequencing in SIL."
    owner "FMC Software V&V"
    method SIL
    level module
    safetylevel SIL-3
    setup """SIL harness with representative flight plans."""
    steps """1. Load plans. 2. Verify sequencing and mission-item execution."""
    expected """Correct sequencing for all plans."""
    passcriteria """All plans sequence correctly; coverage achieved."""
    testresult notrun
    satisfies ref requirement FMC_SWREQ_001
    derivedfrom ref requirement FMC_SWREQ_001

  def testcase TC_SW_002
    name "Guidance/Autopilot Laws"
    description "Verify guidance and autopilot laws against reference models with envelope limits."
    owner "FMC Software V&V"
    method SIL
    level module
    safetylevel SIL-3
    setup """SIL harness with reference model and limit cases."""
    steps """1. Apply input profiles. 2. Compare outputs and verify limits."""
    expected """Outputs match reference; limits enforced."""
    passcriteria """Within tolerance; limits never exceeded."""
    testresult notrun
    satisfies ref requirement FMC_SWREQ_002
    derivedfrom ref requirement FMC_SWREQ_002

  def testcase TC_SW_003
    name "Mode Logic and Fly-Away Monitor"
    description "Verify mode-transition coverage and fly-away monitor detection."
    owner "FMC Software V&V"
    method SIL
    level module
    safetylevel SIL-3
    setup """SIL harness exercising transitions and fault injection."""
    steps """1. Drive all transitions. 2. Inject fly-away; verify detection."""
    expected """All transitions correct; fly-away detected."""
    passcriteria """Full transition coverage; detection within budget."""
    testresult notrun
    satisfies ref requirement FMC_SWREQ_003
    derivedfrom ref requirement FMC_SWREQ_003

  def testcase TC_SW_004
    name "BIT and Health"
    description "Verify BIT and vehicle-health aggregation."
    owner "FMC Software V&V"
    method SIL
    level module
    safetylevel SIL-2
    setup """SIL harness with seeded faults."""
    steps """1. Run BIT. 2. Verify health aggregation and reporting."""
    expected """Seeded faults detected and reported."""
    passcriteria """BIT coverage met."""
    testresult notrun
    satisfies ref requirement FMC_SWREQ_004
    derivedfrom ref requirement FMC_SWREQ_004
