/-
Copyright (c) 2026 Carlo Perassi. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import RoyRankBound.Basic.roy_rank_bound
public import RoyRankBound.Basic.strong_six_exponentials_unconditional
public import RoyRankBound.Basic.five_exponentials
public import RoyRankBound.Basic.baker_linear_forms_in_logarithms
public import RoyRankBound.Basic.baker_number_field_basis
public import RoyRankBound.Basic.boxHilb_add_finrank_inf
public import RoyRankBound.Basic.boxHilb_anti
public import RoyRankBound.Basic.boxHilb_chain_bound
public import RoyRankBound.Basic.boxHilb_hilbert_side
public import RoyRankBound.Basic.boxHilb_le_of_height
public import RoyRankBound.Basic.boxHilb_map_algEquiv
public import RoyRankBound.Basic.boxHilb_mono
public import RoyRankBound.Basic.boxHilb_sup_span_add_le
public import RoyRankBound.Basic.boxHilb_torusIdeal
public import RoyRankBound.Basic.box_ray_lower_bound
public import RoyRankBound.Basic.box_ray_upper_bound
public import RoyRankBound.Basic.card_le_boxHilb_of_linearIndependent
public import RoyRankBound.Basic.card_le_height_add_of_ringKrullDim_quotient_le
public import RoyRankBound.Basic.card_multiIndex
public import RoyRankBound.Basic.cartesian_schwarz
public import RoyRankBound.Basic.coord_hermite_step
public import RoyRankBound.Basic.derivation_pow_mul_mem
public import RoyRankBound.Basic.eval_eq_zero_of_sum_mul_char
public import RoyRankBound.Basic.eval_eq_zero_on_span_of_addSubgroup
public import RoyRankBound.Basic.eval_torusDerivList_eq_zero
public import RoyRankBound.Basic.eval_torusDerivList_torusCoeffPoly
public import RoyRankBound.Basic.exists_boxHilb_family
public import RoyRankBound.Basic.exists_card_mul_boxHilb_le_translates
public import RoyRankBound.Basic.exists_chain_prime
public import RoyRankBound.Basic.exists_coord_complement
public import RoyRankBound.Basic.exists_coordinate_section_add
public import RoyRankBound.Basic.exists_coordinate_section_mul
public import RoyRankBound.Basic.exists_denom_house_monomial_le
public import RoyRankBound.Basic.exists_exp_monomials_small_on_grid
public import RoyRankBound.Basic.exists_isRegular_quotient_ofList
public import RoyRankBound.Basic.exists_isWeaklyRegular_append_of_height
public import RoyRankBound.Basic.exists_isWeaklyRegular_vanishing
public import RoyRankBound.Basic.exists_le_translate_of_le_torusVanishing
public import RoyRankBound.Basic.exists_mem_forall_notMem_of_not_subset
public import RoyRankBound.Basic.exists_mem_isSMulRegular_of_associatedPrimes
public import RoyRankBound.Basic.exists_ne_zero_mulVec_eq_zero_of_minors
public import RoyRankBound.Basic.exists_obstruction
public import RoyRankBound.Basic.exists_schneider_lang_parameters
public import RoyRankBound.Basic.exists_sse_lifts
public import RoyRankBound.Basic.exists_tangent_dual
public import RoyRankBound.Basic.exists_tangent_dual_cosets
public import RoyRankBound.Basic.exists_translation_algEquiv
public import RoyRankBound.Basic.expPoly_ne_zero
public import RoyRankBound.Basic.exp_monomial_derivs
public import RoyRankBound.Basic.exp_monomials_deriv_lattice
public import RoyRankBound.Basic.exp_monomials_liouville_lower
public import RoyRankBound.Basic.exp_monomials_ne_zero
public import RoyRankBound.Basic.grid_schwarz_cauchy
public import RoyRankBound.Basic.height_le_length_of_mem_associatedPrimes
public import RoyRankBound.Basic.hermite_basis
public import RoyRankBound.Basic.hermite_division_bound
public import RoyRankBound.Basic.hlow_le_boxHilb
public import RoyRankBound.Basic.intMatrix_ker_facts
public import RoyRankBound.Basic.interp_det_liouville
public import RoyRankBound.Basic.interp_det_upper
public import RoyRankBound.Basic.interp_kernel
public import RoyRankBound.Basic.interpolation_det_order
public import RoyRankBound.Basic.isPrime_iInf_ker_eval_of_analytic
public import RoyRankBound.Basic.isSMulRegular_quotient_of_isWeaklyRegular_append
public import RoyRankBound.Basic.isWeaklyRegular_torusList
public import RoyRankBound.Basic.iteratedDeriv_det_eq_sum
public import RoyRankBound.Basic.iteratedDeriv_iteratedFDeriv_line
public import RoyRankBound.Basic.iteratedFDeriv_expMono_eq_op
public import RoyRankBound.Basic.le_boxHilb_torusVanishing_subgroup
public import RoyRankBound.Basic.le_hME_constant
public import RoyRankBound.Basic.le_height_obstruction
public import RoyRankBound.Basic.le_height_torusVanishing
public import RoyRankBound.Basic.le_of_forall_mul_pow_le
public import RoyRankBound.Basic.length_le_ringKrullDim_quotient_of_mem_associatedPrimes
public import RoyRankBound.Basic.linearIndependent_on_subgroup
public import RoyRankBound.Basic.linear_subgroup_transcendence
public import RoyRankBound.Basic.liouville_house
public import RoyRankBound.Basic.multiplicityEstimateElem
public import RoyRankBound.Basic.nat_telescope_iter
public import RoyRankBound.Basic.nat_telescope_step
public import RoyRankBound.Basic.obstructionSpan_vanishOrd
public import RoyRankBound.Basic.obstruction_1123
public import RoyRankBound.Basic.op_entry_denom_house
public import RoyRankBound.Basic.op_monomial_eval_norm_le
public import RoyRankBound.Basic.params_1122_eventually
public import RoyRankBound.Basic.params_exponents
public import RoyRankBound.Basic.partials_eq_iteratedFDeriv
public import RoyRankBound.Basic.polydisc_cauchy
public import RoyRankBound.Basic.rank_le_of_injOn_lattice
public import RoyRankBound.Basic.restrictSupport_block_filtration
public import RoyRankBound.Basic.ringKrullDim_quotient_sectionIdeal_le
public import RoyRankBound.Basic.roy_field_lifts
public import RoyRankBound.Basic.roy_intKer_image
public import RoyRankBound.Basic.roy_period_space
public import RoyRankBound.Basic.roy_rational_adapted_basis
public import RoyRankBound.Basic.roy_relation_rank_le
public import RoyRankBound.Basic.roy_semistable_node
public import RoyRankBound.Basic.roy_slope_bound
public import RoyRankBound.Basic.roy_theorem_four
public import RoyRankBound.Basic.roy_upsilon_dims
public import RoyRankBound.Basic.schneider_lang_cartesian
public import RoyRankBound.Basic.schneider_lang_extrapolation_ineq
public import RoyRankBound.Basic.schneider_lang_vanishing_ineq
public import RoyRankBound.Basic.schwarz_order_at_zero
public import RoyRankBound.Basic.siegel_small_values
public import RoyRankBound.Basic.siegel_small_values_of_count
public import RoyRankBound.Basic.siegel_small_values_parameters
public import RoyRankBound.Basic.sse_independence_facts
public import RoyRankBound.Basic.sse_relRank_generic
public import RoyRankBound.Basic.sse_relRank_rational
public import RoyRankBound.Basic.sse_setup
public import RoyRankBound.Basic.sse_tangent_count
public import RoyRankBound.Basic.strong_six_exponentials
public import RoyRankBound.Basic.sum_boxHilb_le_boxHilb_iInf
public import RoyRankBound.Basic.taylor_coeff_forms
public import RoyRankBound.Basic.taylor_tail_le
public import RoyRankBound.Basic.thetaN_ge_mul_sub
public import RoyRankBound.Basic.thue_siegel_real
public import RoyRankBound.Basic.torusDeriv_mem_torusBox
public import RoyRankBound.Basic.torusDeriv_torusTransl
public import RoyRankBound.Basic.torusStab_subgroup
public import RoyRankBound.Basic.torusTransl_algEquiv
public import RoyRankBound.Basic.torusVanishing_torusZero
public import RoyRankBound.Basic.torusVanishing_univ
public import RoyRankBound.Basic.torus_coeff_poly
public import RoyRankBound.Basic.torus_hilbert_side
public import RoyRankBound.Basic.torus_reduce_mem_restrictSupport
public import RoyRankBound.Basic.torus_reduced_inf_eq_bot
public import RoyRankBound.Basic.unmixedHeight_mvPolynomial
public import RoyRankBound.Basic.vanishOrd_ideal
public import RoyRankBound.Basic.wustholz_le_boxHilb
public import RoyRankBound.Basic.Axioms
public import RoyRankBound.Basic.Closure
public import RoyRankBound.Basic.HermiteLindemann
public import RoyRankBound.Basic.HilbertBox
public import RoyRankBound.Basic.Instantiation
public import RoyRankBound.Basic.LindemannWeierstrass
public import RoyRankBound.Basic.Model
public import RoyRankBound.Basic.Multiplicity
public import RoyRankBound.Basic.MultiplicityEstimate
public import RoyRankBound.Basic.Multipliers
public import RoyRankBound.Basic.Platform
public import RoyRankBound.Basic.Quantisation
public import RoyRankBound.Basic.Rigidity
public import RoyRankBound.Basic.SFE
public import RoyRankBound.Basic.Transfer

/-!
# Roy's rank bound, the strong six exponentials theorem and the five exponentials theorem

The modules below `RoyRankBound/Basic/` are the import closure of three theorems of
https://github.com/carlok/diaz-modulus-lean, copied with the import paths and the namespaces
renamed (`Diaz` to `RoyRankBound`, `Transcendence` to `RoyRankBound.Transcendence`). Those from
`Diaz/Mirror/` are proofs accepted on Prove2Me; the others are library modules from `Diaz/`, among
them the Lindemann–Weierstrass development, which is Yuyang Zhao's (Mathlib pull request #28013).

* `RoyRankBound.roy_rank_bound` is Roy's rank bound (Roy 1992, Corollary 1). It comes from Roy's
  Theorem 4 (`RoyRankBound.roy_theorem_four`, Waldschmidt's Proposition 11.19), proved by an
  induction on the dimension with one application of the linear subgroup theorem
  (`RoyRankBound.linear_subgroup_transcendence`, Waldschmidt's Theorem 11.21) at each semistable
  step.
* `RoyRankBound.strong_six_exponentials_unconditional` is Roy's strong six exponentials theorem
  (Roy 1992, Corollary 2). It applies `RoyRankBound.strong_six_exponentials`, which proves the
  theorem from the linear subgroup theorem as in Waldschmidt's §11.6, to
  `RoyRankBound.multiplicityEstimateElem`, the case of Waldschmidt's Theorem 8.1 (a multiplicity
  estimate) that the argument needs.
* `RoyRankBound.five_exponentials` is the five exponentials theorem (Waldschmidt 1988,
  Corollary 2.2), deduced from the strong six exponentials theorem and Baker's theorem
  (`RoyRankBound.Transcendence.baker_linear_forms_in_logarithms`), as in Waldschmidt's remark
  after Corollary 11.16.

The linear subgroup theorem in the form used here rests on the multiplicity estimate as well, so
the rank bound and the strong six exponentials theorem share both.
-/
