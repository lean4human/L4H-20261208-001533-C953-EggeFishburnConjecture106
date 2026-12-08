-- trureturing-ref: 5946c2135a8058501e3e5253290a7f766ae1443c
import Target
import D5.S3.Combinatorics.Fishburn.FishburnTenTenAEnumeration

open D5.S3.Combinatorics.Fishburn

private theorem occurs_iff (pattern word : List ℕ) :
    EggeFishburnTenSix.occurs pattern word ↔
      D5.S3.Combinatorics.Nonnesting.NonnestingDefs.Occurs pattern word := by
  simp [EggeFishburnTenSix.occurs,
    D5.S3.Combinatorics.Nonnesting.NonnestingDefs.Occurs,
    D5.S3.Combinatorics.Nonnesting.NonnestingDefs.letters,
    D5.S3.Combinatorics.ArrowWilfDefs.Contains]

private theorem fishburnAvoiders_eq (n : ℕ) (patterns : List (List ℕ)) :
    EggeFishburnTenSix.fishburnAvoiders n patterns = FishburnDefs.avoiders n patterns := by
  ext word
  change (_ ∧ EggeFishburnTenSix.isFishburn word ∧ _) ↔
    (_ ∧ FishburnDefs.IsFishburn word ∧ _)
  simp only [EggeFishburnTenSix.isFishburn, FishburnDefs.IsFishburn, occurs_iff]

private theorem actual_count (n : ℕ) (hn : 1 ≤ n) :
    (EggeFishburnTenSix.fishburnAvoiders n [[2, 1, 4, 3], [1, 4, 2, 3], [3, 1, 2, 4]]).ncard =
      n + 2 * n.choose 3 := by
  rw [fishburnAvoiders_eq]
  simpa [show n ≠ 0 by omega] using FishburnTenTenAEnumeration.a_enumeration n

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro conjectured
  have printed := conjectured 1 (by decide)
  have actual := actual_count 1 (by decide)
  exact (by decide : 1 + 2 * Nat.choose 1 3 ≠ 2 * Nat.choose (1 + 1) 3 + 1 + 1)
    (actual.symm.trans printed)
