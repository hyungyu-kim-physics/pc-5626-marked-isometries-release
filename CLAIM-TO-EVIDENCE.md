# Claim-to-evidence map

The manuscript supplies the general arguments. Paths below are relative to reproduction/. The checks describe limited domains and selected identities.

| Claim | Mathematical evidence | Computational scope or dependency |
|---|---|---|
| Exact determinant images | §2, decomposition, line action, hyperbolic splitting, trace and Pfaffian upper bounds | formal/Determinant.lean checks construction identities. Truncated kernels in verify.py can contain nonliftable elements. |
| Critical precision | §3, inverse transport, unit norm compatibility and convergent lifting | formal/Precision.lean and formal/Binary.lean check algebra and conditional lifting. independent_binary.py checks 9,015 compatible instances and 30 characters. |
| Prescribed binary map | §4, normalized block columns, determinant correction, Schur elimination | residue.py and depth5.py compare 26,896 and 66 finite cases. decide.py checks coordinate examples. |
| Local to global | §§1 and 5, common determinant and a split infinite place | Written proof with a cited strong approximation theorem. No machine proof of the adelic argument. |
| Deep marking | §6, congruence-kernel image and the order of the Laurent generator | check_marked.py and index_rc4.py test finite quotient data. The obstruction concerns reproducing a fixed local map. |
| Spin isometry | §7, duality, augmentation at one, orthogonal shifts, normalized Gauss sum | verify.py tests 372 small states. Separate review tested rank-two binary gauges. Full input reduction and spin completeness are written arguments. |
| Sharpness | §7, divided alternating type and the marked odd plane | Symbolic all-depth families. The lower bound concerns the plain marked congruence criterion. |
| Variable break | §8, weighted Pfaffian and the trace ideal | Separate written argument over totally ramified separable quadratic extensions in equal characteristic two. |

The 15 original auxiliary declarations do not cover the full chain. The proof of the spin test uses the arithmetic theorem in the unimodular case after the proof of that theorem has been completed.

## Surviving development evidence

The paths identify earlier artifacts in the private inventory. File modification times may postdate discovery.

| Claim | Earlier witness | Review question |
|---|---|---|
| Filtration | det.tex, wild.tex | Where does an even hyperbolic block recover the digit lost by the line action? |
| Critical equation and depth | precision.tex, formal/Precision.lean, later Binary-v1.lean and diagnostics | Does a unit norm kill the full compatibility obstruction? |
| Sharpness | audit-sharp.md, spin.tex | Which vector rules out every marked lift despite the shear? |
| Binary decision | audit-residue.md, residue.py and residue.log | Why do adjacent scales give two additional diagonal digits? |
| Deeper marking | check_marked.py, marked.log, marked.tex | Why does modulus exponent seven correspond to depth six on the plane? |
| Variable break | wild.tex and RC5 probe_break.py | Does a weighted Pfaffian control the cross-scale error? |

The additional spin5.py test compares generated gauge orbits with the predicted invariants in restricted rank-two cases.
