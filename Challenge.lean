/-
Copyright (c) 2026 Carlo Perassi. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
-- The whole of Mathlib is imported on purpose. `Solution` sees all of Mathlib
-- through the proof development, and Comparator compares the statements as
-- elaborated terms, instance arguments included. Importing the same closure here
-- makes the instances found for the modules over `Q̄` and `ℚ`, for the matrix
-- product and for the determinant the same in both.
module

public import Mathlib

public section

/-!
# Roy's rank bound, the strong six exponentials theorem and the five exponentials theorem

Write `Q̄` for the field of algebraic numbers in `ℂ`, `ℒ` for the set of logarithms of algebraic
numbers (the complex numbers `u` with `exp u` algebraic), and `ℒ̃` for the `Q̄`-vector space
spanned by `1` and `ℒ`: its elements are the linear forms in logarithms
`β₀ + β₁ log α₁ + ⋯ + βₙ log αₙ` with algebraic `βᵢ` and non-zero algebraic `αᵢ`.

Three theorems are stated below.

* **Roy's rank bound** (D. Roy, *Matrices whose coefficients are linear forms in logarithms*,
  J. Number Theory 41 (1992), 22–47, Corollary 1; M. Waldschmidt, *Diophantine Approximation on
  Linear Algebraic Groups*, Springer, 2000, Theorem 12.20). For a `d × l` matrix `M` with
  entries in `ℒ̃`, Roy defines `θ(M)` as the least ratio `l'/d'` over the block forms
  `PMQ = (A 0; B C)` with `P`, `Q` invertible algebraic matrices, `A` of size `d' × l'`,
  `0 < d' ≤ d` and `0 ≤ l' ≤ l`, and proves `rank M ≥ d θ(M) / (1 + θ(M))`.
* **Roy's strong six exponentials theorem** (Roy 1992, Corollary 2; Waldschmidt 2000,
  Corollary 11.16). If `x₁, x₂` are linearly independent over `Q̄` and `y₁, y₂, y₃` are linearly
  independent over `Q̄`, one of the six products `xᵢ yⱼ` is not in `ℒ̃`.
* **The five exponentials theorem** (M. Waldschmidt, *On the transcendence methods of Gel'fond
  and Schneider in several variables*, in *New Advances in Transcendence Theory*, Cambridge
  University Press, 1988, 375–398, Corollary 2.2). If `x₁, x₂` are linearly independent over
  `ℚ`, `y₁, y₂` are linearly independent over `ℚ` and `γ` is a non-zero algebraic number, one of
  the five numbers `exp (xᵢ yⱼ)` and `exp (γ x₂ / x₁)` is transcendental.

Roy's strong six exponentials theorem is the case `d = 2`, `l = 3` of the rank bound. If all six
products `xᵢ yⱼ` were in `ℒ̃`, the matrix `M = (xᵢ yⱼ)` would have rank `1`, and every entry of
`PMQ` would be non-zero, since the `xᵢ` and the `yⱼ` are linearly independent over `Q̄`. A block
form must then have `l' = 3`, and the bound reads `2 · 3 ≤ 1 · (d' + 3)`, which is impossible
with `d' ≤ 2`. In this repository the two theorems are proved separately, both from the linear
subgroup theorem.

## Reading the Lean statements

* `(algebraicClosure ℚ ℂ).toSubfield` is `Q̄`, the algebraic numbers as a subfield of `ℂ`.
* `Submodule.span (algebraicClosure ℚ ℂ).toSubfield (insert 1 {u : ℂ | IsAlgebraic ℚ
  (Complex.exp u)})` is `ℒ̃`. `IsAlgebraic ℚ a` says that `a` is a root of a non-zero polynomial
  with rational coefficients; no branch of the logarithm is chosen.
* In `roy_rank_bound_theorem` the existential gives one block form. The zero block is the
  entries `(P * M * Q) i j` with `i < d'` and `j ≥ l'`; `P` and `Q` have algebraic entries and a
  determinant that is a unit (non-zero); `M.rank` is Mathlib's rank over `ℂ`. The conclusion
  `d * l' ≤ M.rank * (d' + l')` says `rank M ≥ d (l'/d') / (1 + l'/d')`. Since `t ↦ d t / (1 + t)`
  increases, the existence of such a block form is equivalent to Roy's
  `rank M ≥ d θ(M) / (1 + θ(M))`. The hypothesis `0 < d` excludes the matrices with no rows, for
  which no `d'` with `0 < d' ≤ d` exists.
* In `strong_six_exponentials_theorem`, `x : Fin 2 → ℂ` and `y : Fin 3 → ℂ` are `(x₁, x₂)` and
  `(y₁, y₂, y₃)`, and `LinearIndependent` is over `Q̄`.
* In `five_exponentials_theorem`, `x 0, x 1` are `x₁, x₂`, `y 0, y 1` are `y₁, y₂`, and `η` is
  `γ`. The conclusion is the negation of "the four numbers `exp (x i * y j)` and
  `exp (η * x 1 / x 0)` are all algebraic".
-/

namespace RoyRankBound

/-- **Roy's rank bound** (Roy 1992, Corollary 1; Waldschmidt 2000, Theorem 12.20). For a
`d × l` matrix `M` with entries in `ℒ̃`, `d > 0`, there are invertible algebraic matrices `P`,
`Q` and sizes `0 < d' ≤ d`, `l' ≤ l` such that `PMQ` vanishes in the rows `i < d'` and the
columns `j ≥ l'`, and `d l' ≤ rank(M) (d' + l')`: that is, `rank M ≥ d θ / (1 + θ)` with
`θ = l'/d'`. -/
theorem roy_rank_bound_theorem {d l : ℕ} (M : Matrix (Fin d) (Fin l) ℂ)
    (hM : ∀ i j, M i j ∈ Submodule.span (algebraicClosure ℚ ℂ).toSubfield
      (insert 1 {u : ℂ | IsAlgebraic ℚ (Complex.exp u)}))
    (hd : 0 < d) :
    ∃ (d' l' : ℕ) (P : Matrix (Fin d) (Fin d) ℂ) (Q : Matrix (Fin l) (Fin l) ℂ),
      0 < d' ∧ d' ≤ d ∧ l' ≤ l ∧ IsUnit P.det ∧ IsUnit Q.det ∧
      (∀ i j, P i j ∈ (algebraicClosure ℚ ℂ).toSubfield) ∧
      (∀ i j, Q i j ∈ (algebraicClosure ℚ ℂ).toSubfield) ∧
      (∀ (i : Fin d) (j : Fin l), i.val < d' → l' ≤ j.val → (P * M * Q) i j = 0) ∧
      d * l' ≤ M.rank * (d' + l') := by
  sorry

/-- **Roy's strong six exponentials theorem** (Roy 1992, Corollary 2; Waldschmidt 2000,
Corollary 11.16). If `x₁, x₂` and `y₁, y₂, y₃` are each linearly independent over the algebraic
numbers `Q̄`, then one of the six products `xᵢ yⱼ` lies outside `ℒ̃`, the `Q̄`-span of `1` and the
logarithms of algebraic numbers. -/
theorem strong_six_exponentials_theorem :
    ∀ (x : Fin 2 → ℂ) (y : Fin 3 → ℂ),
      LinearIndependent (↥(algebraicClosure ℚ ℂ).toSubfield) x →
      LinearIndependent (↥(algebraicClosure ℚ ℂ).toSubfield) y →
      ¬ (∀ i j, x i * y j ∈ Submodule.span (algebraicClosure ℚ ℂ).toSubfield
        (insert 1 {u : ℂ | IsAlgebraic ℚ (Complex.exp u)})) := by
  sorry

/-- **The five exponentials theorem** (Waldschmidt 1988, Corollary 2.2). If `x₁, x₂` are
linearly independent over `ℚ`, `y₁, y₂` are linearly independent over `ℚ`, and `η ≠ 0` is
algebraic, then one of the five numbers `exp (xᵢ yⱼ)` and `exp (η x₂ / x₁)` is
transcendental. -/
theorem five_exponentials_theorem :
    ∀ x y : Fin 2 → ℂ, ∀ η : ℂ, LinearIndependent ℚ x → LinearIndependent ℚ y →
      IsAlgebraic ℚ η → η ≠ 0 →
      ¬ ((∀ i j, IsAlgebraic ℚ (Complex.exp (x i * y j))) ∧
          IsAlgebraic ℚ (Complex.exp (η * x 1 / x 0))) := by
  sorry

end RoyRankBound
