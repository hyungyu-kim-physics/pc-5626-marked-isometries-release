# PC-5626 • Arithmetic and formal checks

Run from this directory. On the recorded Linux environment Python was 3.12.16, SymPy 1.14.0, and Lean 4.20.0 (commit 77cfc4d1a4f6). The scripts require Bash and standard Unix tools. No command below downloads dependencies.

## Exact finite comparisons

Use a Python installation with SymPy available to isolated mode. The replay driver enables assertions, treats Python warnings as errors and compares every line against the corresponding log. No random seed selection is needed. The nonsingular transported examples in decide.py use seed 5626.

```bash
python3 -I -c 'import sympy; print(sympy.__version__)'
bash replay.sh
```

| File | Scope | Recorded outcome |
| --- | --- | --- |
| verify.py | Truncated binary Gram orbits, congruence kernels, sharpness examples, scaled Newton iterations and rank-one spin states | Four Newton sequences capped at 96 digits. 55 spin orbits on 372 states |
| residue.py | Column-based residue test versus depth-three lift search on five mixed Jordan types, with matching determinant classes | 26,896 decisions, 3,584 positive, 23,312 negative, zero mismatches |
| decide.py | Laurent matrix algorithm over the exact rational function field, including nonadapted bases | Tests include six rank-four witnesses with largest Smith exponent up to 14 |
| check_marked.py | Images of unit coboundaries and the class of t, with actual norm-one lifts | Agreement for truncation depths 1 through 14. See marked.log |
| depth5.py | New comparison of decide.py with a separate two-generator finite-ring search | 66 decisions, 23 positive, 43 negative, zero mismatches |

The algorithms in residue.py and decide.py use different conventions. The first lists columns. The second accepts matrices in row-major order and an optional predicate on the proposed binary matrix. For instance, the following rejects a required shear at distance two.

```python
from decide import decide, u
H = [[1, 0], [0, u]]
assert decide(H, H, lambda R: R[1][0] == 1) is None
```

The domain consists of nonempty nonsingular Hermitian Laurent matrices and a predicate on residues. Input spin coordinates, parity and total Gauss sums must already have been handled. The returned matrix witnesses the binary test. Constructing the global Laurent isometry, computing every physical marking and implementing the distant-variable optimization are outside the program.

### Separate depth-five test

The oracle enumerates all six invertible binary matrices on eleven specified rank-two pairs. These pairs have identical determinants and Smith factors within each pair, with largest exponent 3 or 4. The pairs include a shifted odd block, two alternation types at the same even scale and two examples in nonadapted bases. In the ring modulo π⁵ each element is uniquely x + yπ with x in F₂[u]/(u³) and y in F₂[u]/(u²). The operations use π² = u + uπ and bar(π) = π + u. The five basis vectors have distinct valuations 0, 2, 4, 1, 3. Dropping the u² bit implements reduction to depth four.

For each prescribed binary column the oracle tests the 256 lifts against its norm, then checks the off-diagonal pairing for the surviving column pairs until it finds a witness or exhausts all possibilities. The second off-diagonal pairing follows by symmetry. No residue formula, pivot decomposition, scale flag or exact-field code is used to select lifts. Only after collecting the results does depth5.py load decide.py for the comparison. In the two sharpness examples all six maps survive at depth four. At depth five the even example admits no map, and neither successful odd map fixes the second basis vector.

These are exact finite comparisons. They cannot establish the lifting theorem at unrestricted depth. A truncated automorphism can fail to lift, so verify.py's truncated determinant sets are distinct from check_marked.py's actual norm-one images.

## Lean companions

Use prebuilt mathlib and its package dependencies for Lean 4.20.0. The build uses direct Lean invocations with warnings as errors. Set both paths to absolute paths.

```bash
export MATHLIB_ROOT=/path/to/mathlib
export LEAN=/path/to/lean-4.20.0-linux/bin/lean
bash formal/replay.sh
bash formal/fingerprints.sh | diff -u formal/oleans.sha256 -
```

The final line is an optional byte identity comparison for the toolchain file, dependency manifest and directly imported mathlib objects. A different build may change those bytes. The environment had a prebuilt mathlib cache with no verified repository revision. No clean rebuild of its dependency graph or independent kernel replay is claimed.

- Precision.lean proves eight exported facts about scaled corrections, transport of a scaled inverse, growth, convergence, abstract lifting and the critical identity. The abstract existence theorem needs a complete topological setting, trace solvability, a scaled inverse, a small subgroup with a unit neighborhood, and sufficiently accurate initial alignment.
- Determinant.lean proves six exported facts about scaling orthogonal lines, basis change, a Hilbert 90 witness and hyperbolic planes. Transport and valuation bounds that ensure integrality in general are separate.
- Binary.lean adds an arbitrary finite-rank proof of the binary correction equivalence. For c nonzero choose a coordinate vector e with eᵀc = 1. If fᵀc = 0, the symmetric matrix feᵀ + efᵀ has zero diagonal and sends c to f. For c zero take the diagonal matrix of f. Necessity follows by cancellation of the symmetric double sum.

The driver checks all 15 exported axiom reports against the allowed set propext, Classical.choice and Quot.sound. See formal/formal.log. The valuation estimates, deduction of the critical compatibility condition from a determinant norm, full determinant image, residue classification, spin and approximation arguments remain written mathematics. No official problem checker was run.

## Provenance

The four earlier Python sources, their expected text outputs, both earlier Lean files, build.sh and lean-toolchain were retained byte for byte. The new oracle, binary proof and replay checks were added during the submission audit. The audit used a separate model context with access to previous conclusions. It is an independent implementation check with no claim of blind or external expert review.

## Revision 4

The replay now also runs independent_binary.py and index_rc4.py. The latter inverts units digit by digit and substitutes the conjugate via binomial coefficients. Its four columns give depth m, the size of U1 modulo Um, the order of t and the index in Proposition 6.1. Arithmetic is exact. This uses the proved coboundary parametrization to avoid extraneous solutions in finite norm kernels. See rc4-python.log and formal/rc4-lean.log for the new runs. Previously bundled logs are reference results.

## Revision 5

spin5.py enumerates 56 admissible binary parameter sets with 2,464 states and checks invariants against 322 orbits generated by rank-two gauge moves. probe_break.py computes truncated images of genuine unit coboundaries for different exponents 2, 4, 6 and 8. It checks 2,048 unit representatives per extension and principal depths 1 through 12. Neither experiment proves the unrestricted statements.
