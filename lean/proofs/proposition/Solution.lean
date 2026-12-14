-- trureturing-ref: 60e05b8f00446405fcf3d4251896a4c004852ef7
import Target
import D5.S3.Quantum.RandomCircuits.PermutedBrickworkEvenRefutation

open scoped BigOperators ComplexOrder

/-- The partner maps for the three matchings in the upstream order. -/
private def brickworkPartner (k : Fin 3) : Fin 4 → Fin 4 :=
  if k = 0 then ![1, 0, 3, 2]
  else if k = 1 then ![2, 3, 0, 1]
  else ![3, 2, 1, 0]

private theorem brickworkPartner_injective : Function.Injective brickworkPartner := by
  have firstSite : ∀ a b : Fin 3, brickworkPartner a 0 = brickworkPartner b 0 → a = b := by
    decide
  intro a b h
  exact firstSite a b (congrFun h 0)

private theorem brickworkPartner_isMatching (k : Fin 3) :
    PermutedBrickworkEven.IsMatching (brickworkPartner k) := by
  unfold PermutedBrickworkEven.IsMatching
  fin_cases k <;> decide

private theorem brickworkMatching_reverseEdge {m : Fin 4 → Fin 4}
    (hm : PermutedBrickworkEven.IsMatching m) {i j : Fin 4} (h : m i = j) :
    m j = i :=
  (congrArg m h.symm).trans (hm.1 i)

private theorem brickworkMatching_remainingEdge (m : Fin 4 → Fin 4)
    (hm : PermutedBrickworkEven.IsMatching m) (a b c : Fin 4) (h0a : m 0 = a)
    (hb0 : b ≠ 0) (hba : b ≠ a)
    (remaining : ∀ i : Fin 4, i ≠ 0 → i ≠ a → i ≠ b → i = c) : m b = c := by
  have inj : Function.Injective m := by
    intro i j hij
    calc
      i = m (m i) := (hm.1 i).symm
      _ = m (m j) := congrArg m hij
      _ = j := hm.1 j
  have ha0 : m a = 0 := brickworkMatching_reverseEdge hm h0a
  apply remaining
  · intro h
    exact hba (inj (h.trans ha0.symm))
  · intro h
    exact hb0 (inj (h.trans h0a.symm))
  · exact hm.2 b

private theorem brickworkClassifyMatching (m : Fin 4 → Fin 4)
    (hm : PermutedBrickworkEven.IsMatching m) : ∃ k : Fin 3, brickworkPartner k = m := by
  have firstSite : ∀ i : Fin 4, i ≠ 0 → i = 1 ∨ i = 2 ∨ i = 3 := by
    decide
  rcases firstSite (m 0) (hm.2 0) with h01 | h02 | h03
  · have h23 :=
      brickworkMatching_remainingEdge m hm 1 2 3 h01 (by decide) (by decide) (by decide)
    refine ⟨0, ?_⟩
    funext i
    fin_cases i
    · exact h01.symm
    · exact (brickworkMatching_reverseEdge hm h01).symm
    · exact h23.symm
    · exact (brickworkMatching_reverseEdge hm h23).symm
  · have h13 :=
      brickworkMatching_remainingEdge m hm 2 1 3 h02 (by decide) (by decide) (by decide)
    refine ⟨1, ?_⟩
    funext i
    fin_cases i
    · exact h02.symm
    · exact h13.symm
    · exact (brickworkMatching_reverseEdge hm h02).symm
    · exact (brickworkMatching_reverseEdge hm h13).symm
  · have h12 :=
      brickworkMatching_remainingEdge m hm 3 1 2 h03 (by decide) (by decide) (by decide)
    refine ⟨2, ?_⟩
    funext i
    fin_cases i
    · exact h03.symm
    · exact h12.symm
    · exact (brickworkMatching_reverseEdge hm h12).symm
    · exact (brickworkMatching_reverseEdge hm h03).symm

private theorem brickworkLabel_constant (label : Fin 4 → Bool)
    (h1 : label 1 = label 0) (h2 : label 2 = label 0) (h3 : label 3 = label 0) :
    ∀ i j : Fin 4, label i = label j := by
  have hzero (i : Fin 4) : label i = label 0 := by
    fin_cases i
    · rfl
    · exact h1
    · exact h2
    · exact h3
  intro i j
  exact (hzero i).trans (hzero j).symm

private theorem brickworkConnectedUnion_zero_one :
    PermutedBrickworkEven.ConnectedUnion (brickworkPartner 0) (brickworkPartner 1) := by
  intro label ha hb
  have h1 : label 1 = label 0 := ha 0
  have h2 : label 2 = label 0 := hb 0
  have h3 : label 3 = label 2 := ha 2
  exact brickworkLabel_constant label h1 h2 (h3.trans h2)

private theorem brickworkConnectedUnion_zero_two :
    PermutedBrickworkEven.ConnectedUnion (brickworkPartner 0) (brickworkPartner 2) := by
  intro label ha hb
  have h1 : label 1 = label 0 := ha 0
  have h3 : label 3 = label 0 := hb 0
  have h2 : label 2 = label 3 := ha 3
  exact brickworkLabel_constant label h1 (h2.trans h3) h3

private theorem brickworkConnectedUnion_one_two :
    PermutedBrickworkEven.ConnectedUnion (brickworkPartner 1) (brickworkPartner 2) := by
  intro label ha hb
  have h2 : label 2 = label 0 := ha 0
  have h3 : label 3 = label 0 := hb 0
  have h1 : label 1 = label 3 := ha 3
  exact brickworkLabel_constant label (h1.trans h3) h2 h3

private theorem brickworkConnectedUnion_symm {a b : Fin 4 → Fin 4}
    (h : PermutedBrickworkEven.ConnectedUnion a b) :
    PermutedBrickworkEven.ConnectedUnion b a := by
  intro label hb ha
  exact h label ha hb

private theorem brickworkConnectedUnion_not_self (a : Fin 3) :
    ¬ PermutedBrickworkEven.ConnectedUnion (brickworkPartner a) (brickworkPartner a) := by
  let label (k : Fin 3) (i : Fin 4) : Bool := (i == 0) || (i == brickworkPartner k 0)
  have hedge (k : Fin 3) (i : Fin 4) : label k (brickworkPartner k i) = label k i := by
    fin_cases k <;> fin_cases i <;> rfl
  have hother (k : Fin 3) : ∃ j : Fin 4, label k j = false := by
    fin_cases k
    · exact ⟨2, rfl⟩
    · exact ⟨1, rfl⟩
    · exact ⟨1, rfl⟩
  intro h
  obtain ⟨j, hj⟩ := hother a
  have hzero : label a 0 = true := by rfl
  have heq := h (label a) (hedge a) (hedge a) 0 j
  exact (by decide : true ≠ false) (hzero.symm.trans (heq.trans hj))

private theorem brickworkConnectedUnion_iff (a b : Fin 3) :
    PermutedBrickworkEven.ConnectedUnion (brickworkPartner a) (brickworkPartner b) ↔ a ≠ b := by
  constructor
  · intro h hab
    subst b
    exact brickworkConnectedUnion_not_self a h
  · fin_cases a <;> fin_cases b <;> intro h
    · exact (h rfl).elim
    · exact brickworkConnectedUnion_zero_one
    · exact brickworkConnectedUnion_zero_two
    · exact brickworkConnectedUnion_symm brickworkConnectedUnion_zero_one
    · exact (h rfl).elim
    · exact brickworkConnectedUnion_one_two
    · exact brickworkConnectedUnion_symm brickworkConnectedUnion_zero_two
    · exact brickworkConnectedUnion_symm brickworkConnectedUnion_one_two
    · exact (h rfl).elim

private def brickworkEncodeWord (d : ℕ) : (Fin d → Fin 3) ↪ (Fin d → Fin 4 → Fin 4) :=
  ⟨fun w i => brickworkPartner (w i), by
    intro w v h
    funext i
    exact brickworkPartner_injective (congrFun h i)⟩

private theorem brickworkAdmissible_encodeWord (d : ℕ) (w : Fin d → Fin 3) :
    PermutedBrickworkEven.Admissible (brickworkEncodeWord d w) ↔
      D5.S3.Quantum.RandomCircuits.PermutedBrickworkEvenRefutation.NoRepeat d w := by
  constructor
  · intro h i hi
    exact (brickworkConnectedUnion_iff _ _).mp (h.2 i hi)
  · intro h
    exact ⟨fun i => brickworkPartner_isMatching (w i),
      fun i hi => (brickworkConnectedUnion_iff _ _).mpr (h i hi)⟩

private theorem brickworkAdmissibleWords_map (d : ℕ) :
    (D5.S3.Quantum.RandomCircuits.PermutedBrickworkEvenRefutation.admissibleWords d).map
        (brickworkEncodeWord d) =
      PermutedBrickworkEven.admissibleWords 4 d := by
  classical
  apply Finset.ext
  intro w
  simp only [Finset.mem_map, Finset.mem_filter, Finset.mem_univ, true_and,
    PermutedBrickworkEven.admissibleWords,
    D5.S3.Quantum.RandomCircuits.PermutedBrickworkEvenRefutation.admissibleWords]
  constructor
  · rintro ⟨v, hv, rfl⟩
    exact (brickworkAdmissible_encodeWord d v).mpr hv
  · intro hw
    choose v hv using fun i => brickworkClassifyMatching (w i) (hw.1 i)
    have h : brickworkEncodeWord d v = w := funext hv
    refine ⟨v, (brickworkAdmissible_encodeWord d v).mp ?_, h⟩
    rwa [h]

private theorem brickworkHaarAverage_eq (q : ℕ) :
    PermutedBrickworkEven.haarAverage (Fin q × Fin q) =
      D5.S3.Quantum.RandomCircuits.HaarTwoCopyTwirl.haarAverage (Fin q × Fin q) := by
  unfold PermutedBrickworkEven.haarAverage PermutedBrickworkEven.literalMoment
    D5.S3.Quantum.RandomCircuits.HaarTwoCopyTwirl.haarAverage
    D5.S3.Quantum.RandomCircuits.HaarTwoCopyTwirl.literalMoment
  rfl

private theorem brickworkLayerMoment_eq (q : ℕ) (k : Fin 3) :
    PermutedBrickworkEven.layerMoment 4 q (brickworkPartner k) =
      D5.S3.Quantum.RandomCircuits.PermutedBrickworkEvenRefutation.layerMoment q k := by
  apply Matrix.ext
  intro r c
  simp only [PermutedBrickworkEven.layerMoment, brickworkHaarAverage_eq,
    D5.S3.Quantum.RandomCircuits.PermutedBrickworkEvenRefutation.layerMoment]
  let gate (i j : Fin 4) : ℂ :=
    D5.S3.Quantum.RandomCircuits.HaarTwoCopyTwirl.haarAverage (Fin q × Fin q)
      (PermutedBrickworkEven.restrictReplica i j r) (PermutedBrickworkEven.restrictReplica i j c)
  change (∏ i : Fin 4, if i < brickworkPartner k i then gate i (brickworkPartner k i) else 1) =
    ∏ e : Fin 2, gate (D5.S3.Quantum.RandomCircuits.PermutedBrickworkEvenRefutation.matching k e).1
      (D5.S3.Quantum.RandomCircuits.PermutedBrickworkEvenRefutation.matching k e).2
  rw [Fin.prod_univ_four, Fin.prod_univ_two]
  fin_cases k
  · change gate 0 1 * 1 * gate 2 3 * 1 = gate 0 1 * gate 2 3
    simp only [mul_one]
  · change gate 0 2 * gate 1 3 * 1 * 1 = gate 0 2 * gate 1 3
    simp only [mul_one]
  · change gate 0 3 * gate 1 2 * 1 * 1 = gate 0 3 * gate 1 2
    simp only [mul_one]

private theorem brickworkWordMoment_eq (q d : ℕ) (w : Fin d → Fin 3) :
    PermutedBrickworkEven.wordMoment 4 q d (brickworkEncodeWord d w) =
      D5.S3.Quantum.RandomCircuits.PermutedBrickworkEvenRefutation.wordMoment q d w := by
  change (((List.finRange d).reverse).map
    (fun i => PermutedBrickworkEven.layerMoment 4 q (brickworkPartner (w i)))).prod =
    (((List.finRange d).reverse).map
      (fun i => D5.S3.Quantum.RandomCircuits.PermutedBrickworkEvenRefutation.layerMoment q (w i))).prod
  simp only [brickworkLayerMoment_eq]

private theorem brickworkVecPhi_eq (q d : ℕ) :
    PermutedBrickworkEven.vecPhi 4 q d =
      D5.S3.Quantum.RandomCircuits.PermutedBrickworkEvenRefutation.vecPhi q d := by
  unfold PermutedBrickworkEven.vecPhi
    D5.S3.Quantum.RandomCircuits.PermutedBrickworkEvenRefutation.vecPhi
  rw [← brickworkAdmissibleWords_map, Finset.card_map, Finset.sum_map]
  simp only [brickworkWordMoment_eq]

private theorem brickworkFourSiteNonPSD (q d : ℕ) (hq : 2 ≤ q) (hd : 2 ≤ d) (he : Even d) :
    ¬ (PermutedBrickworkEven.vecPhi 4 q d).PosSemidef := by
  rw [brickworkVecPhi_eq]
  exact D5.S3.Quantum.RandomCircuits.PermutedBrickworkEvenRefutation.result q hq d hd he

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  have evenFour : Even (4 : ℕ) := ⟨2, rfl⟩
  have evenTwo : Even (2 : ℕ) := ⟨1, rfl⟩
  exact brickworkFourSiteNonPSD 2 2 (by decide) (by decide) evenTwo
    (h 4 (by decide) evenFour 2 (by decide) 2 (by decide) evenTwo)
