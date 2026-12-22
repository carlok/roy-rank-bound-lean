# Roy's rank bound for matrices of logarithms in Lean 4, with the strong six exponentials and five exponentials theorems

This repository holds three theorems of transcendental number theory and their proofs, extracted
from a larger library so that they can be checked on their own, in the form that
[Palomar](https://palomar-registry.org/), a registry of machine-checked proofs, accepts.

Write Q̄ for the algebraic numbers in ℂ, ℒ for the logarithms of algebraic numbers (the
complex numbers u with e^u algebraic) and ℒ̃ for the Q̄-vector space spanned by 1 and ℒ, whose
elements are the linear forms in logarithms β₀ + β₁ log α₁ + ⋯ + βₙ log αₙ with algebraic βᵢ.

## Why these results matter

Many questions in number theory turn on whether a matrix of logarithms of algebraic numbers,
complex or p-adic, has the rank one expects; Leopoldt's conjecture and the Gross–Kuz'min
conjecture are p-adic questions of this kind (S. Dasgupta and M. Kakde, *Ranks of matrices of
logarithms of algebraic numbers II: the matrix coefficient conjecture*,
[arXiv:2408.08178](https://arxiv.org/abs/2408.08178), 2024, §1). Roy's structural rank
conjecture predicts the rank of every matrix with entries in ℒ, and Roy proved it equivalent to
the case of Schanuel's conjecture for logarithms of algebraic numbers (D. Roy, Acta Math. 175
(1995), 49–73; S. Dasgupta, *Ranks of matrices of logarithms of algebraic numbers I: the
theorems of Baker and Waldschmidt–Masser*, [arXiv:2303.02037](https://arxiv.org/abs/2303.02037),
2023, Theorem 1.5). What is known unconditionally are lower bounds for the rank. Dasgupta calls
the theorem of Waldschmidt and Masser, for matrices over ℒ, the strongest unconditional evidence
toward the conjecture (2023, §1), and Dasgupta and Kakde recall that Roy extended it to ℚ + ℒ
and to the Q̄-span of ℚ + ℒ, which is ℒ̃ (2024, §2).

**Roy's rank bound** (D. Roy, *Matrices whose coefficients are linear forms in logarithms*,
J. Number Theory 41 (1992), 22–47, Corollary 1; M. Waldschmidt, *Diophantine Approximation on
Linear Algebraic Groups*, Grundlehren 326, Springer, 2000, Theorem 12.20) is such a lower bound
for matrices with entries in ℒ̃. For a d × l matrix M with entries in ℒ̃, let θ(M) be the least
ratio l′/d′ over the block forms PMQ = (A 0; B C) with P, Q invertible matrices with algebraic
entries, A of size d′ × l′, 0 < d′ ≤ d and 0 ≤ l′ ≤ l. Then rank M ≥ d θ(M) / (1 + θ(M)).
A. Maksoud states the p-adic form
of this bound as Roy's sharpening of a theorem of Waldschmidt, and uses it to bound Leopoldt's
and Gross's defects; one consequence is that Gross's p-adic regulator has at least half of its
conjectured rank (*On the rank of Leopoldt's and Gross's regulator maps*, Doc. Math. 28 (2023),
1441–1471, [arXiv:2201.08203](https://arxiv.org/abs/2201.08203), §2.2 and §4). **The Lean proof
here is of the complex case only; the p-adic forms are not formalised.**

**Roy's strong six exponentials theorem** (Roy 1992, Corollary 2; Waldschmidt 2000, Corollary
11.16) is the case d = 2, l = 3, and Roy deduced it from the rank bound (Maksoud 2023, §2.2): if
x₁, x₂ are linearly independent over Q̄ and y₁, y₂, y₃ are linearly independent over Q̄, one of
the six products xᵢyⱼ is not in ℒ̃. For, if all six were in ℒ̃, the matrix (xᵢyⱼ) would have
rank 1 while every entry of PMQ is non-zero, which forces l′ = 3 and then 2 · 3 ≤ d′ + 3, against
d′ ≤ 2. Waldschmidt described it in 2005 as the sharpest known result toward the strong four
exponentials conjecture (*Variations on the six exponentials theorem*, in *Algebra and Number
Theory*, Hindustan Book Agency, 2005, §2, Theorem 2.1). It implies the six exponentials theorem
and the five exponentials theorem (M. Waldschmidt, *From highly composite numbers to
transcendental number theory*, text of a lecture at *The Legacy of Srinivasa Ramanujan*,
December 2012, version of 25 May 2013,
[PDF](https://www.imj-prg.fr/~michel.waldschmidt/articles/pdf/LegacyRamanujan2013Text.pdf), §3).

**The five exponentials theorem** (M. Waldschmidt, *On the transcendence methods of Gel'fond and
Schneider in several variables*, in *New Advances in Transcendence Theory*, Cambridge University
Press, 1988, 375–398, Corollary 2.2): if x₁, x₂ are linearly independent over ℚ, y₁, y₂ are
linearly independent over ℚ and γ ≠ 0 is algebraic, one of e^{x₁y₁}, e^{x₁y₂}, e^{x₂y₁}, e^{x₂y₂},
e^{γx₂/x₁} is transcendental. It refines the six exponentials theorem, registered from the same
library as
[PALOMAR-2026-11-22-000020](https://palomar-registry.org/entry?id=PALOMAR-2026-11-22-000020&version=1),
in that two numbers y suffice instead of three, at the cost of the fifth exponential. For
instance, with x = (1, π), y = (log 2, log 3) and γ = i, where e^{iπ} = −1, it says that 2^π or
3^π is transcendental; the six exponentials theorem, with y = (log 2, log 3, log 5), says it of
2^π, 3^π or 5^π. It follows from the strong six exponentials theorem with y₃ = γ/x₁, Baker's
theorem making x₁, x₂ and y₁, y₂, y₃ linearly independent over Q̄; Waldschmidt makes the same
deduction from the sharp six exponentials theorem (*Dependence of logarithms on commutative
algebraic groups*, lecture at the symposium in honour of W. Schmidt, ESI Vienna, 7 October 2003,
[slides](https://www.imj-prg.fr/~michel.waldschmidt/articles/pdf/Wien-ESI.pdf), slide 14).

The intended readers are those working in transcendental number theory (linear independence and
rank of logarithms, the four exponentials conjecture and its strong forms), algebraic number
theorists who bound ranks of regulators, and those working on formal analytic number theory.

## The Lean statements

```lean
theorem RoyRankBound.roy_rank_bound_theorem {d l : ℕ} (M : Matrix (Fin d) (Fin l) ℂ)
    (hM : ∀ i j, M i j ∈ Submodule.span (algebraicClosure ℚ ℂ).toSubfield
      (insert 1 {u : ℂ | IsAlgebraic ℚ (Complex.exp u)}))
    (hd : 0 < d) :
    ∃ (d' l' : ℕ) (P : Matrix (Fin d) (Fin d) ℂ) (Q : Matrix (Fin l) (Fin l) ℂ),
      0 < d' ∧ d' ≤ d ∧ l' ≤ l ∧ IsUnit P.det ∧ IsUnit Q.det ∧
      (∀ i j, P i j ∈ (algebraicClosure ℚ ℂ).toSubfield) ∧
      (∀ i j, Q i j ∈ (algebraicClosure ℚ ℂ).toSubfield) ∧
      (∀ (i : Fin d) (j : Fin l), i.val < d' → l' ≤ j.val → (P * M * Q) i j = 0) ∧
      d * l' ≤ M.rank * (d' + l')

theorem RoyRankBound.strong_six_exponentials_theorem :
    ∀ (x : Fin 2 → ℂ) (y : Fin 3 → ℂ),
      LinearIndependent (↥(algebraicClosure ℚ ℂ).toSubfield) x →
      LinearIndependent (↥(algebraicClosure ℚ ℂ).toSubfield) y →
      ¬ (∀ i j, x i * y j ∈ Submodule.span (algebraicClosure ℚ ℂ).toSubfield
        (insert 1 {u : ℂ | IsAlgebraic ℚ (Complex.exp u)}))

theorem RoyRankBound.five_exponentials_theorem :
    ∀ x y : Fin 2 → ℂ, ∀ η : ℂ, LinearIndependent ℚ x → LinearIndependent ℚ y →
      IsAlgebraic ℚ η → η ≠ 0 →
      ¬ ((∀ i j, IsAlgebraic ℚ (Complex.exp (x i * y j))) ∧
          IsAlgebraic ℚ (Complex.exp (η * x 1 / x 0)))
```

`(algebraicClosure ℚ ℂ).toSubfield` is Q̄ and the span is ℒ̃. The rank bound is stated in the
form of one block form: d l′ ≤ rank(M)(d′ + l′) is rank M ≥ d (l′/d′) / (1 + l′/d′), and since
t ↦ dt/(1 + t) increases, such a block form exists exactly when rank M ≥ d θ(M) / (1 + θ(M)).
`Challenge.lean` explains each statement in detail. All three are compared by Comparator.

## Where the proof lives

The canonical home of these proofs, and of the wider library on Diaz's conjecture they belong
to, is **https://github.com/carlok/diaz-modulus-lean**. There the theorems are
`Diaz.roy_rank_bound` (in the library since 13 November 2026),
`Diaz.strong_six_exponentials_unconditional` (30 October 2026) and `Diaz.five_exponentials`
(1 November 2026), in `Diaz/Mirror/`. The 146 modules in `RoyRankBound/Basic/` are their import
closure at commit `3fc8382`, 21,929 lines in the original, copied verbatim apart from the
renamed import paths and namespaces (`Diaz` to `RoyRankBound`, `Transcendence` to
`RoyRankBound.Transcendence`). Each file's header names the file it came from. Corrections are
made in the library first. For Lean 4.37.1 (22 December 2026) proof steps in 19 of the modules
were updated for the new Mathlib, the same updates as in the library's own move (commit
`ac47318`); no statement changed.

131 of the modules come from `Diaz/Mirror/`: each is a proof submitted to the Prove2Me platform
and accepted there. The other 15 are library modules from `Diaz/`, the base the mirrored proofs
are stated on, among them Hermite–Lindemann and the Lindemann–Weierstrass development it rests
on.

**Credit.** `RoyRankBound/Basic/LindemannWeierstrass.lean` is not our work. It is Yuyang Zhao's
Lean proof of the Lindemann–Weierstrass theorem, from the unmerged Mathlib pull request
[leanprover-community/mathlib4#28013](https://github.com/leanprover-community/mathlib4/pull/28013),
released under Apache-2.0. diaz-modulus-lean adapted it to its Mathlib revision, and the file
keeps his copyright notices.

## How the proofs go

- **The multiplicity estimate** (`RoyRankBound.multiplicityEstimateElem`; 66 modules, 7,402
  lines). The case G⁻ = {e} of Waldschmidt's Theorem 8.1 (Chapter 8 of the book is D. Roy's),
  which is the case the arguments below need. It follows §8.4 of the book: a lower bound for a
  Hilbert function on rays, an upper bound by the leading coefficient, and Macaulay's
  unmixedness theorem for polynomial rings.
- **The linear subgroup theorem** (`RoyRankBound.linear_subgroup_transcendence`; 19 modules,
  3,208 lines). Waldschmidt's Theorem 11.21 in the case d₀ ≤ dim V < d, from the multiplicity
  estimate: an interpolation determinant, bounded above with a Schwarz lemma and below with
  Liouville's inequality, and the obstruction subgroup that the multiplicity estimate returns.
- **Roy's rank bound** (`RoyRankBound.roy_rank_bound`; 10 modules, 2,541 lines). Roy's Theorem 4
  (`RoyRankBound.roy_theorem_four`, Waldschmidt's Proposition 11.19) by an induction on d: a
  semistable column space gets one application of the linear subgroup theorem; otherwise ℂᵈ splits
  along a rational subspace of maximal slope. Corollary 1 is Theorem 4 at a rational subspace
  that minimises Roy's ratio, written in block form.
- **The strong six exponentials theorem** (`RoyRankBound.strong_six_exponentials_unconditional`;
  10 modules, 1,207 lines). The linear subgroup theorem in 𝔾ₐ² × 𝔾ₘ^{2m}, applied to the preimage
  of the line ℂx under a map built from m algebraic numbers linearly independent over ℚ. It does
  not go through the rank bound.
- **Baker's theorem** (`RoyRankBound.Transcendence.baker_linear_forms_in_logarithms`; 25
  modules, 4,629 lines), by the route of D. Bertrand and D. W. Masser as in Chapter 4 of
  Waldschmidt's book. It is in the import closure for the five exponentials theorem and is not
  compared here; it is the compared theorem of the separate extract
  [carlok/baker-linear-forms-lean](https://github.com/carlok/baker-linear-forms-lean).
- **The five exponentials theorem** (`RoyRankBound.five_exponentials`; one module, 98 lines), as
  above.

## Related work

- **Lean, the strong six exponentials theorem, earlier.** Shawn Krisman's
  [telaviv/strong-six-exponentials](https://github.com/telaviv/strong-six-exponentials) proves
  Roy's strong six exponentials theorem completely. The README of its first commit (2026-10-18
  08:28 UTC) marks the theorem done on 2026-10-17; the repository was created on 2026-10-18, the
  day of its announcement on Hexagon ([hexagon:2610.00338v1](https://hexagonmath.org/2610.00338v1)).
  It has been in the LeanPool collection as `LeanPool/RoyStrongSix` since 2026-11-14
  ([LeanPool/lean-pool#815](https://github.com/LeanPool/lean-pool/pull/815)). **It came first:**
  the unconditional strong six exponentials theorem has been in diaz-modulus-lean since
  2026-10-30. That development has what this one lacks: Philippon's multiplicity estimate on
  𝔾ₐ^{d₀} × 𝔾ₘ^{d₁} in general (over any algebraically closed field of characteristic 0),
  Waldschmidt's theorem in the form of Roy's Theorem 1, and its own proof of the six exponentials
  theorem. Its README lists neither Roy's Corollary 1 nor the five exponentials theorem, which
  are the results this record adds; its multiplicity estimate is more general than the case
  proved here. Only its README, commit dates and file names were read; no code was taken from it.
- **Lean, Baker's theorem.** M. Karatarakis formalises Baker's theorem by the same route on the
  branch `baker` of
  [github.com/mkaratarakis/mathlib4](https://github.com/mkaratarakis/mathlib4/tree/baker) (last
  commit 2026-09-24 22:37 UTC), not in Mathlib. Baker's theorem has been in diaz-modulus-lean
  since 2026-10-02; the proofs here were written without use of that branch.
- **The same library.** Baker's theorem is extracted on its own as
  [carlok/baker-linear-forms-lean](https://github.com/carlok/baker-linear-forms-lean). The six
  exponentials theorem is registered as
  [PALOMAR-2026-11-22-000020](https://palomar-registry.org/entry?id=PALOMAR-2026-11-22-000020&version=1),
  and the four exponentials theorem in transcendence degree one as
  [PALOMAR-2026-11-28-000054](https://palomar-registry.org/entry?id=PALOMAR-2026-11-28-000054&version=1).
  None of the three theorems compared here is compared there. An earlier extract of the five
  exponentials theorem alone,
  [carlok/five-exponentials-palomar](https://github.com/carlok/five-exponentials-palomar), has
  the same proof; this repository compares it together with Roy's theorems.
- **Nothing else found.** On 2026-11-30 no other machine-checked proof of Roy's rank bound or of
  the five exponentials theorem was found in the Palomar registry (all 1,814 records), on GitHub
  (repository and code search for the theorems' names), in the LeanPool collection, in Mathlib
  v4.36.0, or in the number theory section of the Isabelle Archive of Formal Proofs.

## What is here

| File | Contents |
| --- | --- |
| `Challenge.lean` | The three statements, with `sorry`, and how to read them. Imports Mathlib only. |
| `Solution.lean` | The same declarations, proved by the library theorems. |
| `RoyRankBound/` | The proof development: 146 modules, 21,929 lines in the original. |
| `comparator.json` | Which declarations Comparator compares, and the permitted axioms. |
| `formalization.yaml` | Sources, provenance, scope, automation and review. |

## Build and check

Lean `v4.36.0` and Mathlib `v4.36.0`, as pinned in `lean-toolchain` and `lake-manifest.json`.

```sh
lake exe cache get                                # Mathlib build cache
lake build                                        # library, Challenge, Solution
python3 scripts/check_axioms.py                   # propext, Classical.choice, Quot.sound only
python3 scripts/check-lean-sources.py             # module headers, 10,000-line cap
ruby scripts/validate-formalization.rb formalization.yaml
./scripts/verify-comparator.sh                    # Linux only
```

`verify-comparator.sh` runs the `lake comparator` that ships with the pinned toolchain. It
checks that `Solution` proves exactly the statements of `Challenge` with only the permitted
axioms, replaying the proofs through Lean's kernel and the toolchain's independent kernels NanoDa
and con-ron. Its sandbox uses bubblewrap, which needs Linux, so this step does not run on macOS;
CI runs it on Ubuntu.

## How it was made

Claude agents (Anthropic) wrote the Lean proofs and the texts in this repository under the
direction of Carlo Perassi, who is responsible for them. The exception is the
Lindemann–Weierstrass module credited above. The 131 proofs from `Diaz/Mirror/` were first
submitted to the Prove2Me platform, which checked and accepted them, and then mirrored into
diaz-modulus-lean; the other 15 modules were written in, or ported to, the library itself. No
mathematician has reviewed the Lean code; its correctness rests on Lean's kernel, and in
Comparator on the independent kernels as well.

## Licence

Apache-2.0; see [`LICENSE`](LICENSE).
