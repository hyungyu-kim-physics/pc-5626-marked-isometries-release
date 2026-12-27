# Sharp lifting depth and residue tests for exponent-four planon theories

Hyungyu Kim · Department of Physics, KAIST

[Technical note](submission/PC5626.pdf) · [TeX](submission/PC5626.tex) · [Proof map](Proof-map.md) · [Comparison](Comparison.md) · [Evidence](CLAIM-TO-EVIDENCE.md)

This partial result for [PC-5626](https://openrsi.foundation/openrsi-physics/commons/p/PC-005626/) concerns perfect theories with fixed transverse translation at the prime two. Spin restricts the allowable residue maps. Which of them lift to Laurent isometries?

## What to check first

1. Read Theorem 1.1 with the comparison table. Retain ranks, determinants and Smith ideals. If the largest local Smith exponent is d, the plain marked test works at depth 2 ceil(d/2)+1. Proposition 7.3 supplies the worst cases for positive d.
2. Compare [Chen, Rev 2](https://github.com/bochencs/pc5626-planon-exponent-p2-isometry-classification/blob/7d33bfef3dc4985eb105e4f47a8b3ad7c7475f76/PROOF.md) with Sections 2–4. The determinant norm removes the critical lifting obstruction. The binary test avoids searching higher coefficients of the map once Jordan coordinates are known. The set of binary maps can itself be large.
3. Sections 5–6 distinguish prescribing a residue from matching an exact local map at greater precision. On the hyperbolic plane the first obstruction occurs at depth six. Section 7 explains the spin restrictions. Section 8 extends the determinant calculation separately.

## Precision at a fixed residue

| Test for H = u² I₄ | Precision | Candidate higher coefficients before pruning |
|---|---|---|
| Chen, Theorem 9 | 38 digits | 2⁵⁹² choices |
| Theorem 3.3 | 5 digits | 2⁶⁴ choices |
| Theorem 4.1 | Gram data in Jordan bases | One deterministic test |

Each of the 16 matrix entries contributes one bit at each digit after the residue. These counts compare plain searches. Forming Jordan data and finding a spin-compatible residue still require work. The rank-two examples establish uniform worst-case sharpness.

## Reproduce

Run bash build.sh with TeX Live, Latin Modern, AMS, microtype, booktabs, fancyhdr, xcolor, hyperref and Poppler for a three-pass clean build and text comparison. Compare page text and references. PDF timestamps can change.

Use a new extraction on Linux with Bash, GNU coreutils and Python 3.12. Install the versions in reproduction/requirements.txt in an isolated environment. From the repository root run

    bash reproduce.sh python

For a full run set MATHLIB_ROOT to a built Mathlib checkout matching Lean 4.20.0 and LEAN to the Lean executable. Run

    bash reproduce.sh all

The script checks both manifests. See [reproduction notes](reproduction/README.md) and [recorded run](verification.log). Nine Python checks include 26,962 finite comparisons, 9,015 separate correction cases and tests of gauge orbits and unit coboundaries. Lean recompiles three modules and checks axiom reports for 15 auxiliary results. The general proofs require the manuscript. No official automatic checker is registered.

## Development record

AI assisted with research, writing and verification. See [log](log.md), [trajectory](TRAJECTORY.md), [provenance](PROVENANCE.md) and [inventory](EVIDENCE-MANIFEST.md). [Discovery evidence](trace/README.md) is partial (complete=false). No independent human sign-off or priority across the full literature is asserted.

[Contribution disclosure](PROVENANCE.md) · [References](REFERENCES.md) · [Reuse](REUSE.md)

The recorded full run in verification.log is historical. The release audit reran Python, reviewed the Lean sources and compared the saved axiom reports. It did not rerun Lean. For replay use the [Mathlib 4.20.0 source](https://github.com/leanprover-community/mathlib4/tree/c211948581bde9846a99e32d97a03f0d5307c31e) with its pinned dependencies and compiled modules.
