import Mathlib.Analysis.Matrix.Spectrum
import Mathlib.Analysis.Matrix.PosDef
import Mathlib.MeasureTheory.Measure.Haar.Unique
import Mathlib.Topology.Algebra.Star.Unitary
import Mathlib.LinearAlgebra.Matrix.Vec
import Mathlib.LinearAlgebra.Matrix.Permutation
import Mathlib.MeasureTheory.SpecificCodomains.Pi

open Matrix MeasureTheory TopologicalSpace
open scoped BigOperators Kronecker ComplexOrder Matrix.Norms.Elementwise

/- The literal moment and normalized Haar average are the ones used in the
four-site target. The subsequent definitions give the general matching model. -/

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

noncomputable local instance PermutedBrickworkEven.unitaryMeasurableSpace {n : Type*}
    [Fintype n] [DecidableEq n] : MeasurableSpace (Matrix.unitaryGroup n ℂ) :=
  borel _

local instance PermutedBrickworkEven.unitaryBorelSpace {n : Type*}
    [Fintype n] [DecidableEq n] : BorelSpace (Matrix.unitaryGroup n ℂ) := ⟨rfl⟩

abbrev PermutedBrickworkEven.Replica (I : Type*) := (I × I) × (I × I)

/-- The literal second moment of a unitary, using entrywise conjugation. -/
noncomputable def PermutedBrickworkEven.literalMoment {I : Type*} (U : Matrix I I ℂ) :
    Matrix (PermutedBrickworkEven.Replica I) (PermutedBrickworkEven.Replica I) ℂ :=
  Matrix.kronecker (Matrix.kronecker (U.map star) (U.map star))
    (Matrix.kronecker U U)

/-- Haar averaging on the two-site unitary group uses total mass one. -/
noncomputable def PermutedBrickworkEven.haarAverage (n : Type*) [Fintype n] [DecidableEq n] :
    Matrix (PermutedBrickworkEven.Replica n) (PermutedBrickworkEven.Replica n) ℂ :=
  fun r c => ∫ U : Matrix.unitaryGroup n ℂ,
    PermutedBrickworkEven.literalMoment U.val r c
      ∂(Measure.haarMeasure (⊤ : PositiveCompacts (Matrix.unitaryGroup n ℂ)))

abbrev PermutedBrickworkEven.Index (n q : ℕ) :=
  PermutedBrickworkEven.Replica (Fin n → Fin q)

/-- A perfect matching is represented by the map taking each site to its partner. -/
def PermutedBrickworkEven.IsMatching {n : ℕ} (m : Fin n → Fin n) : Prop :=
  (∀ i, m (m i) = i) ∧ (∀ i, m i ≠ i)

/-- If a Boolean label agrees on every edge in both matchings, it agrees on all vertices. -/
def PermutedBrickworkEven.ConnectedUnion {n : ℕ} (a b : Fin n → Fin n) : Prop :=
  ∀ label : Fin n → Bool,
    (∀ i, label (a i) = label i) →
    (∀ i, label (b i) = label i) →
    ∀ i j, label i = label j

def PermutedBrickworkEven.Admissible {n d : ℕ} (w : Fin d → Fin n → Fin n) : Prop :=
  (∀ i, PermutedBrickworkEven.IsMatching (w i)) ∧
    ∀ i : ℕ, ∀ hi : i + 1 < d,
      PermutedBrickworkEven.ConnectedUnion (w ⟨i, by omega⟩) (w ⟨i + 1, hi⟩)

noncomputable def PermutedBrickworkEven.admissibleWords (n d : ℕ) :
    Finset (Fin d → Fin n → Fin n) := by
  classical
  exact Finset.univ.filter PermutedBrickworkEven.Admissible

def PermutedBrickworkEven.restrictReplica {n q : ℕ} (i j : Fin n)
    (r : PermutedBrickworkEven.Index n q) :
    PermutedBrickworkEven.Replica (Fin q × Fin q) :=
  (((r.1.1 i, r.1.1 j), (r.1.2 i, r.1.2 j)),
   ((r.2.1 i, r.2.1 j), (r.2.2 i, r.2.2 j)))

/-- Select the smaller endpoint of each edge to apply its Haar factor exactly once. -/
noncomputable def PermutedBrickworkEven.layerMoment (n q : ℕ) (m : Fin n → Fin n) :
    Matrix (PermutedBrickworkEven.Index n q) (PermutedBrickworkEven.Index n q) ℂ :=
  fun r c => ∏ i : Fin n,
    if i < m i then
      PermutedBrickworkEven.haarAverage (Fin q × Fin q)
        (PermutedBrickworkEven.restrictReplica i (m i) r)
        (PermutedBrickworkEven.restrictReplica i (m i) c)
    else 1

/-- The earliest layer acts first, so its matrix is the rightmost factor. -/
noncomputable def PermutedBrickworkEven.wordMoment (n q d : ℕ) (w : Fin d → Fin n → Fin n) :
    Matrix (PermutedBrickworkEven.Index n q) (PermutedBrickworkEven.Index n q) ℂ :=
  (((List.finRange d).reverse).map (fun i => PermutedBrickworkEven.layerMoment n q (w i))).prod

noncomputable def PermutedBrickworkEven.vecPhi (n q d : ℕ) :
    Matrix (PermutedBrickworkEven.Index n q) (PermutedBrickworkEven.Index n q) ℂ :=
  ((PermutedBrickworkEven.admissibleWords n d).card : ℂ)⁻¹ •
    ∑ w ∈ PermutedBrickworkEven.admissibleWords n d,
      PermutedBrickworkEven.wordMoment n q d w

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 4 ≤ n → Even n →
    ∀ q : ℕ, 2 ≤ q →
      ∀ d : ℕ, 2 ≤ d → Even d → (PermutedBrickworkEven.vecPhi n q d).PosSemidef
