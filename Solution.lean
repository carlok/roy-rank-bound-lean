/-
Copyright (c) 2026 Carlo Perassi. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib
public import RoyRankBound

public section

/-!
# Proved solution

The proved counterparts of the three declarations stated in `Challenge.lean`. Comparator checks
that each has exactly the same name and type as its counterpart there, and that it depends on no
axiom beyond `propext`, `Quot.sound` and `Classical.choice`.

Each is proved by the library theorem named below. The library states them with its own names
`Qbar` for `(algebraicClosure ℚ ℂ).toSubfield` and `LogAlgTilde` for
`Submodule.span Qbar (insert 1 LogAlg)`, `LogAlg` being `{u : ℂ | IsAlgebraic ℚ (Complex.exp u)}`.
With these three definitions unfolded, the statements are the same term, except for one proof
argument of an instance, which the library's term takes from an auxiliary lemma and the term
here spells out.

* `RoyRankBound.roy_rank_bound_theorem` is `RoyRankBound.roy_rank_bound`. Roy's Theorem 4
  (`RoyRankBound.roy_theorem_four`, Waldschmidt's Proposition 11.19) is proved by an induction on
  the dimension, with one application of the linear subgroup theorem
  (`RoyRankBound.linear_subgroup_transcendence`, Waldschmidt's Theorem 11.21) at each
  semistable step. The bound is Theorem 4 at a rational subspace `S ≠ ℂᵈ` that minimises
  `(rank M − dim (U ∩ S)) / (d − dim S)`, `U` the column space of `M`.
* `RoyRankBound.strong_six_exponentials_theorem` is
  `RoyRankBound.strong_six_exponentials_unconditional`, which applies
  `RoyRankBound.strong_six_exponentials`: the linear subgroup theorem in `𝔾ₐ² × 𝔾ₘ^{2m}`, at the
  preimage of the line `ℂx` under the map `Υ(u, v)ᵢ = uᵢ + Σₖ ωₖ v₍ₖ,ᵢ₎`, for algebraic
  `ω₁, …, ωₘ` linearly independent over `ℚ`.
* `RoyRankBound.five_exponentials_theorem` is `RoyRankBound.five_exponentials`: with
  `y₃ = η / x₁`, Baker's theorem (`RoyRankBound.Transcendence.baker_linear_forms_in_logarithms`)
  makes `(x₁, x₂)` and `(y₁, y₂, y₃)` linearly independent over `Q̄`, and the six products lie in
  `ℒ̃`, against the strong six exponentials theorem.

The linear subgroup theorem is used in the form that rests on `RoyRankBound.multiplicityEstimateElem`,
the case of Waldschmidt's Theorem 8.1 (a multiplicity estimate) that these arguments need.
-/

namespace RoyRankBound

theorem roy_rank_bound_theorem {d l : ℕ} (M : Matrix (Fin d) (Fin l) ℂ)
    (hM : ∀ i j, M i j ∈ Submodule.span (algebraicClosure ℚ ℂ).toSubfield
      (insert 1 {u : ℂ | IsAlgebraic ℚ (Complex.exp u)}))
    (hd : 0 < d) :
    ∃ (d' l' : ℕ) (P : Matrix (Fin d) (Fin d) ℂ) (Q : Matrix (Fin l) (Fin l) ℂ),
      0 < d' ∧ d' ≤ d ∧ l' ≤ l ∧ IsUnit P.det ∧ IsUnit Q.det ∧
      (∀ i j, P i j ∈ (algebraicClosure ℚ ℂ).toSubfield) ∧
      (∀ i j, Q i j ∈ (algebraicClosure ℚ ℂ).toSubfield) ∧
      (∀ (i : Fin d) (j : Fin l), i.val < d' → l' ≤ j.val → (P * M * Q) i j = 0) ∧
      d * l' ≤ M.rank * (d' + l') :=
  roy_rank_bound M hM hd

theorem strong_six_exponentials_theorem :
    ∀ (x : Fin 2 → ℂ) (y : Fin 3 → ℂ),
      LinearIndependent (↥(algebraicClosure ℚ ℂ).toSubfield) x →
      LinearIndependent (↥(algebraicClosure ℚ ℂ).toSubfield) y →
      ¬ (∀ i j, x i * y j ∈ Submodule.span (algebraicClosure ℚ ℂ).toSubfield
        (insert 1 {u : ℂ | IsAlgebraic ℚ (Complex.exp u)})) :=
  strong_six_exponentials_unconditional

theorem five_exponentials_theorem :
    ∀ x y : Fin 2 → ℂ, ∀ η : ℂ, LinearIndependent ℚ x → LinearIndependent ℚ y →
      IsAlgebraic ℚ η → η ≠ 0 →
      ¬ ((∀ i j, IsAlgebraic ℚ (Complex.exp (x i * y j))) ∧
          IsAlgebraic ℚ (Complex.exp (η * x 1 / x 0))) :=
  five_exponentials

end RoyRankBound
