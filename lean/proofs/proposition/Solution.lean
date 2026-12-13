-- trureturing-ref: 60e05b8f00446405fcf3d4251896a4c004852ef7
import Target
import D5.S3.Quantum.RandomCircuits.PermutedBrickworkEvenRefutation

open scoped BigOperators ComplexOrder

namespace PermutedBrickworkEvenSolution

open D5.S3.Quantum.RandomCircuits

/-- The partner maps for the three matchings in the upstream order. -/
private def partner (k : Fin 3) : Fin 4 → Fin 4 :=
  if k = 0 then ![1, 0, 3, 2]
  else if k = 1 then ![2, 3, 0, 1]
  else ![3, 2, 1, 0]

private theorem partner_injective : Function.Injective partner := by
  have firstSite : ∀ a b : Fin 3, partner a 0 = partner b 0 → a = b := by
    decide
  intro a b h
  exact firstSite a b (congrFun h 0)

private theorem partner_isMatching (k : Fin 3) : PermutedBrickworkEven.IsMatching (partner k) := by
  unfold PermutedBrickworkEven.IsMatching
  fin_cases k <;> decide

set_option maxHeartbeats 1000000 in
private theorem classifyTable (a b c d : Fin 4) :
    PermutedBrickworkEven.IsMatching (![a, b, c, d] : Fin 4 → Fin 4) →
    ∃ k : Fin 3, ∀ i : Fin 4, partner k i = (![a, b, c, d] : Fin 4 → Fin 4) i := by
  unfold PermutedBrickworkEven.IsMatching
  fin_cases a <;> revert b c d <;> decide

private theorem classifyMatching (m : Fin 4 → Fin 4) (hm : PermutedBrickworkEven.IsMatching m) :
    ∃ k : Fin 3, partner k = m := by
  have htable : (![m 0, m 1, m 2, m 3] : Fin 4 → Fin 4) = m := by
    funext i
    fin_cases i <;> rfl
  obtain ⟨k, hk⟩ := classifyTable (m 0) (m 1) (m 2) (m 3) (by rwa [htable])
  exact ⟨k, (funext hk).trans htable⟩

set_option maxHeartbeats 1000000 in
private theorem connectedUnion_iff (a b : Fin 3) :
    PermutedBrickworkEven.ConnectedUnion (partner a) (partner b) ↔ a ≠ b := by
  unfold PermutedBrickworkEven.ConnectedUnion
  fin_cases a <;> fin_cases b <;> decide

private def encodeWord (d : ℕ) : (Fin d → Fin 3) ↪ (Fin d → Fin 4 → Fin 4) :=
  ⟨fun w i => partner (w i), by
    intro w v h
    funext i
    exact partner_injective (congrFun h i)⟩

private theorem admissible_encodeWord (d : ℕ) (w : Fin d → Fin 3) :
    PermutedBrickworkEven.Admissible (encodeWord d w) ↔
      PermutedBrickworkEvenRefutation.NoRepeat d w := by
  constructor
  · intro h i hi
    exact (connectedUnion_iff _ _).mp (h.2 i hi)
  · intro h
    exact ⟨fun i => partner_isMatching (w i), fun i hi => (connectedUnion_iff _ _).mpr (h i hi)⟩

private theorem admissibleWords_map (d : ℕ) :
    (PermutedBrickworkEvenRefutation.admissibleWords d).map (encodeWord d) =
      PermutedBrickworkEven.admissibleWords 4 d := by
  classical
  apply Finset.ext
  intro w
  simp only [Finset.mem_map, PermutedBrickworkEvenRefutation.admissibleWords,
    PermutedBrickworkEven.admissibleWords, Finset.mem_filter, Finset.mem_univ, true_and]
  constructor
  · rintro ⟨v, hv, rfl⟩
    exact (admissible_encodeWord d v).mpr hv
  · intro hw
    choose v hv using fun i => classifyMatching (w i) (hw.1 i)
    have h : encodeWord d v = w := funext hv
    refine ⟨v, (admissible_encodeWord d v).mp ?_, h⟩
    rwa [h]

private theorem haarAverage_eq (q : ℕ) :
    PermutedBrickworkEven.haarAverage (Fin q × Fin q) =
      HaarTwoCopyTwirl.haarAverage (Fin q × Fin q) := by
  unfold PermutedBrickworkEven.haarAverage HaarTwoCopyTwirl.haarAverage
    PermutedBrickworkEven.literalMoment HaarTwoCopyTwirl.literalMoment
  rfl

private theorem layerMoment_eq (q : ℕ) (k : Fin 3) :
    PermutedBrickworkEven.layerMoment 4 q (partner k) =
      PermutedBrickworkEvenRefutation.layerMoment q k := by
  apply Matrix.ext
  intro r c
  simp only [PermutedBrickworkEven.layerMoment, PermutedBrickworkEvenRefutation.layerMoment,
    haarAverage_eq]
  let gate (i j : Fin 4) : ℂ := HaarTwoCopyTwirl.haarAverage (Fin q × Fin q)
    (PermutedBrickworkEven.restrictReplica i j r) (PermutedBrickworkEven.restrictReplica i j c)
  change (∏ i : Fin 4, if i < partner k i then gate i (partner k i) else 1) =
    ∏ e : Fin 2, gate (PermutedBrickworkEvenRefutation.matching k e).1
      (PermutedBrickworkEvenRefutation.matching k e).2
  rw [Fin.prod_univ_four, Fin.prod_univ_two]
  fin_cases k
  · change gate 0 1 * 1 * gate 2 3 * 1 = gate 0 1 * gate 2 3
    simp only [mul_one]
  · change gate 0 2 * gate 1 3 * 1 * 1 = gate 0 2 * gate 1 3
    simp only [mul_one]
  · change gate 0 3 * gate 1 2 * 1 * 1 = gate 0 3 * gate 1 2
    simp only [mul_one]

private theorem wordMoment_eq (q d : ℕ) (w : Fin d → Fin 3) :
    PermutedBrickworkEven.wordMoment 4 q d (encodeWord d w) =
      PermutedBrickworkEvenRefutation.wordMoment q d w := by
  change (((List.finRange d).reverse).map
    (fun i => PermutedBrickworkEven.layerMoment 4 q (partner (w i)))).prod =
    (((List.finRange d).reverse).map (fun i => PermutedBrickworkEvenRefutation.layerMoment q (w i))).prod
  simp only [layerMoment_eq]

private theorem vecPhi_eq (q d : ℕ) :
    PermutedBrickworkEven.vecPhi 4 q d = PermutedBrickworkEvenRefutation.vecPhi q d := by
  unfold PermutedBrickworkEven.vecPhi PermutedBrickworkEvenRefutation.vecPhi
  rw [← admissibleWords_map, Finset.card_map, Finset.sum_map]
  simp only [wordMoment_eq]

theorem fourSiteNonPSD (q d : ℕ) (hq : 2 ≤ q) (hd : 2 ≤ d) (he : Even d) :
    ¬ (PermutedBrickworkEven.vecPhi 4 q d).PosSemidef := by
  rw [vecPhi_eq]
  exact PermutedBrickworkEvenRefutation.result q hq d hd he

end PermutedBrickworkEvenSolution

theorem wishpool_solution : ¬ wishpool_target_prop := by
  intro h
  have evenFour : Even (4 : ℕ) := ⟨2, rfl⟩
  have evenTwo : Even (2 : ℕ) := ⟨1, rfl⟩
  exact PermutedBrickworkEvenSolution.fourSiteNonPSD 2 2 (by decide) (by decide) evenTwo
    (h 4 (by decide) evenFour 2 (by decide) 2 (by decide) evenTwo)
