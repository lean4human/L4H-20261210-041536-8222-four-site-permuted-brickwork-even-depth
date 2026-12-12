import Mathlib.Analysis.Matrix.Spectrum
import Mathlib.Analysis.Matrix.PosDef
import Mathlib.MeasureTheory.Measure.Haar.Unique
import Mathlib.Topology.Algebra.Star.Unitary
import Mathlib.LinearAlgebra.Matrix.Vec
import Mathlib.LinearAlgebra.Matrix.Permutation
import Mathlib.MeasureTheory.SpecificCodomains.Pi

open Matrix MeasureTheory TopologicalSpace
open scoped BigOperators Kronecker ComplexOrder Matrix.Norms.Elementwise

/- The matrix definitions follow TrureTuring's HaarTwoCopyTwirl and
PermutedBrickworkEvenRefutation modules. -/

local instance PermutedBrickworkEven.unitaryCompactSpace {n : Type*}
    [Fintype n] [DecidableEq n] : CompactSpace (Matrix.unitaryGroup n ℂ) := by
  apply isCompact_iff_compactSpace.mp
  apply Metric.isCompact_of_isClosed_isBounded
  · exact isClosed_unitary (R := Matrix n n ℂ)
  · apply (Metric.isBounded_closedBall (x := (0 : Matrix n n ℂ)) (r := 1)).subset
    intro U hU
    simp only [Metric.mem_closedBall, dist_zero_right]
    rw [Matrix.norm_le_iff (by norm_num : (0 : ℝ) ≤ 1)]
    exact entry_norm_bound_of_unitary hU

local noncomputable instance PermutedBrickworkEven.unitaryMeasurableSpace {n : Type*}
    [Fintype n] [DecidableEq n] : MeasurableSpace (Matrix.unitaryGroup n ℂ) :=
  borel _

local instance PermutedBrickworkEven.unitaryBorelSpace {n : Type*}
    [Fintype n] [DecidableEq n] : BorelSpace (Matrix.unitaryGroup n ℂ) := ⟨rfl⟩

abbrev PermutedBrickworkEven.Replica (I : Type*) := (I × I) × (I × I)

/-- The literal second moment of a unitary, using entrywise conjugation. -/
def PermutedBrickworkEven.literalMoment {I : Type*} (U : Matrix I I ℂ) :
    Matrix (PermutedBrickworkEven.Replica I) (PermutedBrickworkEven.Replica I) ℂ :=
  Matrix.kronecker (Matrix.kronecker (U.map star) (U.map star))
    (Matrix.kronecker U U)

/-- Haar averaging on the two-site unitary group uses total mass one. -/
noncomputable def PermutedBrickworkEven.haarAverage (n : Type*) [Fintype n] [DecidableEq n] :
    Matrix (PermutedBrickworkEven.Replica n) (PermutedBrickworkEven.Replica n) ℂ :=
  fun r c => ∫ U : Matrix.unitaryGroup n ℂ,
    PermutedBrickworkEven.literalMoment U.val r c
      ∂(Measure.haarMeasure (⊤ : PositiveCompacts (Matrix.unitaryGroup n ℂ)))

def PermutedBrickworkEven.matching (m : Fin 3) : Fin 2 → Fin 4 × Fin 4 :=
  if m = 0 then ![(0, 1), (2, 3)]
  else if m = 1 then ![(0, 2), (1, 3)]
  else ![(0, 3), (1, 2)]

def PermutedBrickworkEven.restrictReplica {q : ℕ} (p : Fin 4 × Fin 4)
    (r : PermutedBrickworkEven.Replica (Fin 4 → Fin q)) :
    PermutedBrickworkEven.Replica (Fin q × Fin q) :=
  (((r.1.1 p.1, r.1.1 p.2), (r.1.2 p.1, r.1.2 p.2)),
   ((r.2.1 p.1, r.2.1 p.2), (r.2.2 p.1, r.2.2 p.2)))

/-- Each matching edge receives its own independent two-site Haar gate. -/
noncomputable def PermutedBrickworkEven.layerMoment (q : ℕ) (m : Fin 3) :
    Matrix (PermutedBrickworkEven.Replica (Fin 4 → Fin q))
      (PermutedBrickworkEven.Replica (Fin 4 → Fin q)) ℂ :=
  fun r c => ∏ e : Fin 2,
    PermutedBrickworkEven.haarAverage (Fin q × Fin q)
      (PermutedBrickworkEven.restrictReplica (PermutedBrickworkEven.matching m e) r)
      (PermutedBrickworkEven.restrictReplica (PermutedBrickworkEven.matching m e) c)

/-- The layer at index zero acts first. -/
noncomputable def PermutedBrickworkEven.wordMoment (q d : ℕ) (w : Fin d → Fin 3) :
    Matrix (PermutedBrickworkEven.Replica (Fin 4 → Fin q))
      (PermutedBrickworkEven.Replica (Fin 4 → Fin q)) ℂ :=
  (((List.finRange d).reverse).map (fun i => PermutedBrickworkEven.layerMoment q (w i))).prod

/-- Different four-site matchings have connected union. -/
def PermutedBrickworkEven.NoRepeat (d : ℕ) (w : Fin d → Fin 3) : Prop :=
  ∀ i : ℕ, ∀ hi : i + 1 < d, w ⟨i, by omega⟩ ≠ w ⟨i + 1, hi⟩

noncomputable def PermutedBrickworkEven.admissibleWords (d : ℕ) : Finset (Fin d → Fin 3) := by
  classical
  exact Finset.univ.filter (PermutedBrickworkEven.NoRepeat d)

/-- Uniform averaging over admissible matching lists. -/
noncomputable def PermutedBrickworkEven.vecPhi (q d : ℕ) :
    Matrix (PermutedBrickworkEven.Replica (Fin 4 → Fin q))
      (PermutedBrickworkEven.Replica (Fin 4 → Fin q)) ℂ :=
  ((PermutedBrickworkEven.admissibleWords d).card : ℂ)⁻¹ •
    ∑ w ∈ PermutedBrickworkEven.admissibleWords d, PermutedBrickworkEven.wordMoment q d w

def wishpool_target_prop : Prop :=
  ∀ q : ℕ, 2 ≤ q → ∀ d : ℕ, 2 ≤ d → Even d → (PermutedBrickworkEven.vecPhi q d).PosSemidef
