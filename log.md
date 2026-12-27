# PC-5626 research log

The project asks how much local precision is needed for exponent-four planon theories with a fixed translation. The starting reference is [Chen, #8213](https://github.com/OpenRSI-Foundation/physics-commons/issues/8213). See TRAJECTORY.md for dates and record gaps, PROVENANCE.md for attribution and CLAIM-TO-EVIDENCE.md for scope.

## Initial work (C, retrospective explanation)

The early research notes document two failed simplifications. First, prescribing a residue action means that it is the determinant of the congruence kernel that matters. A line action loses two digits on an even hyperbolic block. Splitting a plane and using unit coboundaries recovers the missing digit. Second, lifting at critical precision without checking the determinant fails already for the lines 1 and 1+u. The determinant norm condition supplies exactly the compatibility relation for the binary symmetric correction. A full congruence search was then reduced to block tests on residual maps.

For the lower bound, the unmarked odd-plane candidate admits a shear. Prescribing the second basis vector blocks it. Evaluating the reduced norm on that vector excludes every lift with the marking. At even scale the divided leading forms have opposite alternation types. The early notes also record that truncated norm kernels have spurious determinants, so the finite counts cannot establish the exact filtration.

## Revisions (B, reconstruction from artifacts)

- The first computational audit checked the mixed-scale comparison and developed the depth-five test. A draft Lean proof of binary correction failed at two rewrite steps involving unapplied simplifications. Reducing the lambdas before rewriting fixed the failures. The rejected draft and diagnostics remain in the private audit record. The auxiliary Lean files were recompiled.
- The next review compared the [accepted revision](https://github.com/bochencs/pc5626-planon-exponent-p2-isometry-classification/blob/7d33bfef3dc4985eb105e4f47a8b3ad7c7475f76/PROOF.md). It credited the earlier principal determinant lower bound and rational isometry argument. It added independent finite tests of the correction equation. A missing local TeX format and font map were rebuilt from installed sources.
- Revision 4 clarified inverse transport, even-column normalization, and the variable-break valuation. An initial build failed to find the article class. Correcting the TeX search path allowed compilation. The added unit calculation found the first nontrivial obstruction at modulus exponent seven.
- Revision 5 revisited the accepted proof's compactification and gauge convention and checked the smallest alternating and odd layers. A separate rank-two orbit calculation in eighths of a turn covered 56 parameter sets, 2,464 states and 322 orbits under the tested moves. These are tests of the normalized binary data. They do not classify all Laurent modules by computation.

## Reproduction

For the bundled finite checks use `bash reproduction/replay.sh` from the project root. Follow reproduction/README.md for Lean dependencies and command details. The paper gives the general proof. The case of an arbitrary finite presentation requires a promised input and the separate coordinate extraction argument.

## RC5 execution
The initial trial used seven checks. The expanded run used nine including spin5.py and probe_break.py. The Lean modules were compiled with warnings treated as errors and existing Mathlib object files. Run bash reproduce.sh all with the environment described in README.md.

## Editorial review, 27 December 2026

The manuscript was edited for scope, attribution and notation. The finite Python checks were replayed. Earlier filenames and run logs describe historical versions. This entry summarizes a later review and supplies no missing discovery events.
