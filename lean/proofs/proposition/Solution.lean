-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Quantum.Dynamics.LevelOneQAOAGenuineSuperposition

/-- The fixed upstream result refutes the unrestricted exclusion. -/
theorem wishpool_disproof : ¬ wishpool_target_prop := by
  change ¬ D5.S3.Quantum.Dynamics.LevelOneQAOAGenuineSuperposition.claim
  exact D5.S3.Quantum.Dynamics.LevelOneQAOAGenuineSuperposition.result
