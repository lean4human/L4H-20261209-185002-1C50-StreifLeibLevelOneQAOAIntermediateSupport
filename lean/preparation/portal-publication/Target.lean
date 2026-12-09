import Mathlib

open Matrix
open scoped BigOperators Matrix.Norms.L2Operator

/- The mixer, propagator and initial amplitudes follow the corresponding definitions
   in TrureTuring at 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5. -/

/-- The sum of the Pauli-X operators, one per qubit. -/
noncomputable def StreifLeibQAOA.mixer (n : ℕ) :
    Matrix (Fin n → Bool) (Fin n → Bool) ℂ :=
  ∑ i : Fin n,
    Equiv.Perm.permMatrix ℂ
      (Equiv.piCongrRight (Function.update (fun _ : Fin n => Equiv.refl Bool)
        i Equiv.boolNot))

/-- The Hamiltonian evolution `exp (-i t H)` in the matrix operator norm. -/
noncomputable def StreifLeibQAOA.propagator {ι : Type*} [Fintype ι] [DecidableEq ι]
    (H : Matrix ι ι ℂ) (t : ℝ) : Matrix ι ι ℂ :=
  letI : NormedAddCommGroup (Matrix ι ι ℂ) := Matrix.instL2OpNormedAddCommGroup
  letI : NormedSpace ℂ (Matrix ι ι ℂ) := Matrix.instL2OpNormedSpace
  letI : NormedRing (Matrix ι ι ℂ) := Matrix.instL2OpNormedRing
  letI : NormedAlgebra ℂ (Matrix ι ι ℂ) := Matrix.instL2OpNormedAlgebra
  NormedSpace.exp (t • ((-Complex.I) • H))

/-- The product of the one-qubit plus states in the computational basis. -/
noncomputable def StreifLeibQAOA.plusState (n : ℕ) : (Fin n → Bool) → ℂ :=
  fun _ => (((Real.sqrt 2)⁻¹ ^ n : ℝ) : ℂ)

/-- The phase separator followed by the mixer, as in Eq. (2) at level one. -/
noncomputable def StreifLeibQAOA.state (n : ℕ) (e : (Fin n → Bool) → ℝ)
    (β γ : ℝ) : (Fin n → Bool) → ℂ :=
  StreifLeibQAOA.propagator (StreifLeibQAOA.mixer n) β *ᵥ
    (StreifLeibQAOA.propagator (diagonal (fun x => (e x : ℂ))) γ *ᵥ
      StreifLeibQAOA.plusState n)

/-- Genuine superposition means exact computational-basis support. -/
def StreifLeibQAOA.HasExactSupport {n : ℕ} (ψ : (Fin n → Bool) → ℂ)
    (t : Finset (Fin n → Bool)) : Prop :=
  ∀ x, ψ x ≠ 0 ↔ x ∈ t

/-- The unrestricted exclusion of exact supports of intermediate size. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (e : (Fin n → Bool) → ℝ) (β γ : ℝ) (t : Finset (Fin n → Bool)),
    2 < t.card → t.card < 2 ^ n → ¬ StreifLeibQAOA.HasExactSupport (StreifLeibQAOA.state n e β γ) t
