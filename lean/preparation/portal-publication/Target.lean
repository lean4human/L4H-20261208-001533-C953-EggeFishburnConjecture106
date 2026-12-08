import Mathlib

/-- Classical containment. The entries of the pattern give the ranks of a subsequence.
    The selected values are strictly increasing with rank. -/
def EggeFishburnTenSix.occurs (pattern word : List ℕ) : Prop :=
  let ranks := pattern.foldr max 0
  ∃ value : ℕ → ℕ,
    (∀ r, 1 ≤ r → r < ranks → value r < value (r + 1)) ∧
    (∀ r, 1 ≤ r → r ≤ ranks → value r ∈ word) ∧
    (pattern.map value).Sublist word

/-- Fishburn avoidance in zero-based positions. The first two positions are adjacent,
    and the first value of a forbidden occurrence is one more than the last value. -/
def EggeFishburnTenSix.isFishburn (word : List ℕ) : Prop :=
  ∀ i j, i + 1 < j → j < word.length →
    ¬ (word.getD i 0 = word.getD j 0 + 1 ∧
      word.getD j 0 + 1 < word.getD (i + 1) 0)

/-- Permutations of 1 through n that are Fishburn and avoid each listed classical pattern. -/
def EggeFishburnTenSix.fishburnAvoiders
    (n : ℕ) (patterns : List (List ℕ)) : Set (List ℕ) :=
  {word | word.Perm (List.range' 1 n) ∧ isFishburn word ∧
    ∀ pattern ∈ patterns, ¬ occurs pattern word}

/-- Egge, arXiv:2208.01484v1, §10, Conjecture 10.6 as printed. -/
def wishpool_target_prop : Prop :=
  open EggeFishburnTenSix in
  ∀ n : ℕ, 1 ≤ n →
    (fishburnAvoiders n [[2, 1, 4, 3], [1, 4, 2, 3], [3, 1, 2, 4]]).ncard =
      2 * (n + 1).choose 3 + n + 1
