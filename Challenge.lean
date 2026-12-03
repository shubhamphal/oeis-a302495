module

public import Mathlib.Data.Nat.Totient
public import Mathlib.Topology.Algebra.InfiniteSum.Real

@[expose] public section

namespace OeisA302495

/-- A positive even integer that is not a value of Euler's totient function (OEIS A005277). -/
def IsNontotient (N : ℕ) : Prop :=
  0 < N ∧ Even N ∧ ¬ ∃ m : ℕ, Nat.totient m = N

/-- A natural number lying in the image of Euler's totient function (OEIS A002202). -/
def IsTotientValue (t : ℕ) : Prop := ∃ m : ℕ, Nat.totient m = t

/-- A positive even integer `N` has rigid `(k, M)`-totient-multiplier spectrum if for every `j`
with `1 ≤ j ≤ M`, `j * N` is a totient value if and only if `k ∣ j` and `j / k` is a totient
value. -/
def HasTotientMultiplierSpectrum (k M N : ℕ) : Prop :=
  0 < N ∧ Even N ∧
    ∀ j : ℕ, 1 ≤ j → j ≤ M → (IsTotientValue (j * N) ↔ k ∣ j ∧ IsTotientValue (j / k))


/-- For every `k ≥ 1` and `M ≥ k`, the reciprocals of the positive even integers `N` exhibiting
exact `(k, M)`-totient-multiplier rigidity (`∀ j ∈ [1, M], j * N ∈ φ(ℕ) ↔ k ∣ j ∧ j / k ∈ φ(ℕ)`)
form a divergent series over `ℝ`. -/
theorem not_summable_inv_totientMultiplierSpectrum {k M : ℕ} (hk : 0 < k) (hkM : k ≤ M) :
    ¬ Summable (fun N : {N : ℕ // HasTotientMultiplierSpectrum k M N} ↦ (1 : ℝ) / (N.1 : ℝ)) := by
  sorry

/-- For every `k ≥ 1` and `M ≥ k`, there are infinitely many positive even integers `N` with
rigid `(k, M)`-totient-multiplier spectrum. -/
theorem infinite_totientMultiplierSpectrum {k M : ℕ} (hk : 0 < k) (hkM : k ≤ M) :
    {N : ℕ | HasTotientMultiplierSpectrum k M N}.Infinite := by
  sorry

/-- For every integer `k > 1`, the reciprocals of the even nontotients `N` whose least positive
totient multiplier equals `k` form a divergent series over `ℝ`. -/
theorem not_summable_inv_nontotients_least_totient_mul {k : ℕ} (hk : 1 < k) :
    ¬ Summable (fun N : {N : ℕ // IsNontotient N ∧
        IsLeast {j : ℕ | 0 < j ∧ IsTotientValue (j * N)} k} ↦ (1 : ℝ) / (N.1 : ℝ)) := by
  sorry

/-- For every integer `k > 1`, infinitely many even nontotients `N` have least positive totient
multiplier `k`. -/
theorem infinite_nontotients_least_totient_mul {k : ℕ} (hk : 1 < k) :
    {N : ℕ | IsNontotient N ∧ IsLeast {j : ℕ | 0 < j ∧ IsTotientValue (j * N)} k}.Infinite := by
  sorry

/-- Affirmative resolution of Torlach Rush's OEIS A302495 conjecture: every integer `k > 1` is
the least positive integer `j` such that `j * N` is a value of Euler's totient function, for some
even nontotient `N`. -/
theorem oeis_a302495 : ∀ k : ℕ, 1 < k → ∃ N : ℕ, IsNontotient N ∧
    IsLeast {j : ℕ | 0 < j ∧ IsTotientValue (j * N)} k := by
  sorry

/-- Sharp characterization of the range of OEIS A302495: an integer `k : ℕ` arises as the least
positive totient multiplier of some even nontotient `N` if and only if `1 < k`. -/
theorem exists_nontotient_least_totient_mul_iff (k : ℕ) :
    (∃ N : ℕ, IsNontotient N ∧ IsLeast {j : ℕ | 0 < j ∧ IsTotientValue (j * N)} k) ↔ 1 < k := by
  sorry

/-- For every positive even integer `k`, the reciprocals of the odd nontotients `N` whose least
positive totient multiplier equals `k` form a divergent series over `ℝ`. -/
theorem not_summable_inv_odd_nontotients_least_totient_mul {k : ℕ} (hk : 0 < k) (hke : Even k) :
    ¬ Summable (fun N : {N : ℕ // 0 < N ∧ Odd N ∧ ¬ IsTotientValue N ∧
        IsLeast {j : ℕ | 0 < j ∧ IsTotientValue (j * N)} k} ↦ (1 : ℝ) / (N.1 : ℝ)) := by
  sorry

/-- Sharp characterization of least positive totient multipliers of odd nontotients: an integer
`k : ℕ` arises as the least positive totient multiplier of some odd nontotient `N` if and only if
`0 < k` and `Even k`. -/
theorem exists_odd_nontotient_least_totient_mul_iff (k : ℕ) :
    (∃ N : ℕ, 0 < N ∧ Odd N ∧ ¬ IsTotientValue N ∧
      IsLeast {j : ℕ | 0 < j ∧ IsTotientValue (j * N)} k) ↔ 0 < k ∧ Even k := by
  sorry

end OeisA302495

end
