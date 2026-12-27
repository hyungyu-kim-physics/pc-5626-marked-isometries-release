# PC-5626 | Comparison and source register, 2026-12-26 KST

## Baseline

[Official question](https://openrsi.foundation/openrsi-physics/commons/p/PC-005626/), read on the rendered site. The classification is for every prime, exact exponent p², fixed transverse generator, finitely generated Laurent module including nonfree cases, no translation-periodic nonzero elements, homogeneous translation-invariant spin with local polarization, and perfect twisted Laurent dual. Equivalence preserves spin and is R-linear. The question requires deciding invariants. No physical Hamiltonian construction is required. This work restricts to p=2.

[Issue 8213](https://github.com/OpenRSI-Foundation/physics-commons/issues/8213) was open with an intake comment in the retrieved snapshot. The full body claims all primes, covers the filtration and splitting, a layer criterion and coupled examples, odd and even deciding tuples, and distinguishes written inputs from 15 Lean checks. It reports a Python verifier, 170 trace events and Lean 4.35.0. These are submitter reports. We did not rerun that external build or validate its trace. No expert endorsement is inferred.

[Fixed proof](https://github.com/bochencs/pc5626-planon-exponent-p2-isometry-classification/blob/5ab3ba55afe589f9ba4a5440aeb7d69b60acc272/PROOF.md) and [Lean module](https://github.com/bochencs/pc5626-planon-exponent-p2-isometry-classification/blob/5ab3ba55afe589f9ba4a5440aeb7d69b60acc272/lean/PC5626PlanonExponentP2.lean) were obtained in full. The queried HEAD was 5ab3ba55afe589f9ba4a5440aeb7d69b60acc272. Default-branch and pinned file blob IDs were identical, 5fed2083f602f129f25859c65114ed009024c840 and b31a68ad152b58e956e56b6b3b2dd547e0a29ec4, respectively. No later default-branch repair was visible. This is a snapshot, not a claim about unseen branches or future corrections.

| Pinned passage | Finding | This contribution | Relative status |
|---|---|---|---|
| Thms 1–3, lines 49–86 | Filtration, dual coordinates and gauge shifts | Re-derived for exponent four in §7 | Prior framework |
| Thms 4–5, lines 87–121 | Layers and presentation | Direct proof of perfect presentations for witnesses | Supporting argument |
| Thms 6 and 8 | Odd primes | No attempt at an all-prime certification | Excluded |
| Line 139 | Plus ideal in the mod-four module conflicts with augmentation | Use t−1 and prove periodic spin descent | Correction, standard compactification |
| Lines 141–155 | Character and Gauss factor | Kernel character interpreted via its value 0 or 1/2, avoiding literal multiplication by 2 in Q/Z | Re-derived |
| Lines 158–165 | Diagonal gauge condition conflicts with a norm-one shift | Restrict the constraint to distinct indices. The diagonal constant equals eight times a spin representative modulo four, as follows from 2θ=B₀/4. | Correction |
| Thm 7 | Layer spin and pure shift classification | Finite plane and sign proof, 372-state check | Adaptation |
| Lines 202–216 | 4e+6 sufficiency | 2a+6 via scaled iteration, 2a+1 via norm compatibility, marked lower witnesses | Sharp improvement |
| Line 218 | Principal determinant containment asserted | Exact full and principal groups, all depths, arbitrary nonsingular lattices, variable break in §8 | Structural candidate |
| Line 218 | Local rational classification citation | Direct global rational proof by binary polynomial counting | Proof repair using standard ideas |
| Lines 218–220 | Globalization and finite enumeration | Residue-only search with local radius two, distant variables linear for spin, explicit deep obstruction index | Structural and algorithmic candidate |

## Other contributions

Search of the official GitHub issue titles and bodies for PC-5626 or planon located #8213 as the direct classification claim. [#357](https://github.com/OpenRSI-Foundation/physics-commons/issues/357) already uses a torsion radical and layer separation for Hamiltonian realization with vanishing radical spin. [#4939](https://github.com/OpenRSI-Foundation/physics-commons/issues/4939) concerns local realization for odd prime squares. [#6945](https://github.com/OpenRSI-Foundation/physics-commons/issues/6945) studies infinite-order locality and detector duals. These have different targets. The search is not a complete priority determination. See literature.md for mathematical precedents, including the exact binary linear lemma of Brandhorst–Veniani.

## Baseline Lean declaration map

All 1,063 lines were retrieved for source inspection. The sequence of declaration start lines is generated from that file. No independent kernel replay of those 15 declarations is claimed. The module uses an abstract involutive ring, additive spin data, matrices and several concrete finite structures. Its specialized two-generator duality, symmetric shifts and finite states do not quantify over the whole deciding algorithm.

- L129  thm1a_torsion_pairing_values
- L160  thm1b_canonical_torsion_perp_chain
- L189  thm2a_orthogonal_prime_order_splitting
- L234  thm2b_quadratic_spin_orthogonal_stacking
- L244  thm3a_canonical_quotient_form_well_defined
- L267  thm3b_filtered_basis_shift_identity
- L376  thm4_hensel_congruence_decoupling_identity
- L515  thm5a_nonfree_coupled_model_perfect_duality
- L601  thm5b_nonunit_structure_poly_nonfree_obstruction
- L677  thm6a_char2_frobenius_diagonal_in_range
- L770  thm6b_p2_even_self_braiding_descent
- L801  thm7a_p2_symmetric_gauge_hyperplane
- L919  thm7b_four_semion_sign_reversal_isometry
- L969  thm7c_twisted_foliated_six_spin_classes
- L990  thm8_local_hensel_hermitian_step

The last theorem assumes the correction data and proves an error factor for a single step. No theorem statement here combines critical compatibility, complete local lifting, determinant control, marked globalization and spin classification. Our own independent Lean scope is itemized in formal/README.md and formal/det.md.

## Evaluation

[Official contribution instructions](https://github.com/OpenRSI-Foundation/physics-commons/blob/main/CONTRIBUTING.md) allow partial solutions, improved bounds and negative results. They require attribution and distinguish a redacted agent trace for Grade A from the optional trace for lower grades. The attached discovery record is a factual research summary, not a timestamped tool export. This package is private and no grade or eligibility is inferred. The most defensible submission target would be a partial solver result with #8213 named up front. A claim of precedence over every earlier paper would require further research.
