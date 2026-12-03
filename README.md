# OEIS A302495: Least Totient Multipliers of Nontotients

Lean 4 formalization of an unconditional affirmative solution to Torlach Rush's
conjecture on [OEIS A302495](https://oeis.org/A302495) (2018), together with
initial-segment totient-multiplier rigidity and reciprocal divergence for
Euler's totient function $\varphi$, and the companion paper in
[`paper/oeis_a302495.pdf`](paper/oeis_a302495.pdf).

## Main Results

All definitions and theorems are in `OeisA302495.lean` (namespace
`OeisA302495`), depending on four Mathlib modules and only the standard axioms
`propext`, `Classical.choice`, and `Quot.sound`:

- `not_summable_inv_totientMultiplierSpectrum` and
  `infinite_totientMultiplierSpectrum`: for all `0 < k` and `k ≤ M`, the set of
  positive even `N : ℕ` such that for every `1 ≤ j ≤ M`,
  `IsTotientValue (j * N) ↔ k ∣ j ∧ IsTotientValue (j / k)` has divergent
  reciprocal series over `ℝ` and is infinite.
- `not_summable_inv_nontotients_least_totient_mul` and
  `infinite_nontotients_least_totient_mul`: for every `k > 1`, the set of even
  nontotients `N` (OEIS A005277) with least positive totient multiplier `k` has
  divergent reciprocal series over `ℝ` and is infinite.
- `oeis_a302495` and `exists_nontotient_least_totient_mul_iff`: every `k > 1`
  appears in OEIS A302495, and an even nontotient has least positive totient
  multiplier `k` if and only if `1 < k`.
- `not_summable_inv_odd_nontotients_least_totient_mul` and
  `exists_odd_nontotient_least_totient_mul_iff`: an odd nontotient has least
  positive totient multiplier `k` if and only if `0 < k ∧ Even k`, and for
  every such `k` the witnessing odd nontotients have divergent reciprocal
  series over `ℝ`.

## Repository Layout

- `OeisA302495.lean`: complete self-contained formalization (Dirichlet
  prime-reciprocal divergence via discrete harmonic averaging, two-dimensional
  Selberg sieve, Chinese Remainder Theorem progression, dyadic totient-preimage
  analysis, and main theorems).
- `Challenge.lean`, `Solution.lean`, `comparator.json`: statement-only
  challenge module, solution entry point, and comparator configuration.
- `formalization.yaml`: project and theorem-alignment metadata.
- `paper/oeis_a302495.tex`, `paper/oeis_a302495.pdf`: companion AMS LaTeX paper.

## Building

Requires Lean `v4.35.0-rc2` (via `elan`):

```sh
lake exe cache get
lake build
```

## License

Apache-2.0 (see `LICENSE`).
