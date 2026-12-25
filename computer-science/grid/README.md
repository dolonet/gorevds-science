# Template Recovery and Translation Invariance on Finite Grids

**Dmitrii Gorev and Alexey Dolotov** · [PDF](paper/grid.pdf) · [TeX](paper/main.tex) · [Statement index](STATEMENTS.md) · [Proof guide](PROOFS.md) · [Verification](#checking-the-proofs)

A template specifies black and white cells and leaves the remaining cells free. An image is accepted if it matches the template at one of the allowed positions. Which images determine the template and its positions?

The two extreme layers suffice. The lightest accepted images give all translates of the prescribed black cells. The heaviest images give the corresponding white cells. [Theorem 1](Proofs/Grid/Recovery.lean#L133) shows how to align the two lists, including the case in which one colour is absent.

## Reading the proofs

1. Start with the [six-cell example](Proofs/Grid/IsolationExamples.lean#L138) in Figure 2. The two lists have three entries each. The paper recovers all three placements from the 22 accepted words.
2. [Lemma 2](Proofs/Grid/IsolationVectors.lean#L28) isolates a chosen placement by fixing the cells outside its mask. This gives both [DNF lower bounds](Proofs/Grid/IsolationDNF.lean#L197).
3. [Theorem 4](Proofs/Grid/Dictionary.lean#L117) tests when a search rejects the empty image and is invariant under every translation that keeps the black figure in the window. The [estimates guide](ESTIMATES.md) explains why the probability of this event changes with the choice of sample.

The [statement index](STATEMENTS.md) links all 15 numbered results to their proofs. [MainTheorems.lean](Statements/MainTheorems.lean) lists 159 selected declarations in paper order. Their [types](audit/result-types.txt) can be read without installing Lean.

For Propositions 14 and 15, the formalization checks the reductions and verifiers. The hardness transfers take the source hardness results as [explicit hypotheses](Proofs/Grid/RouterComposition.lean#L67). See the [proof guide](PROOFS.md#interpreting-complexity-statements) for the computational models and the external ingredients.

## Building the paper

The TeX source contains both vector figures. With pdfLaTeX, Latin Modern, Cyrillic support and CM-Super installed, run the following from the repository root.

~~~sh
cd computer-science/grid/paper
mkdir -p build
pdflatex -no-shell-escape -halt-on-error -output-directory=build main.tex
pdflatex -no-shell-escape -halt-on-error -output-directory=build main.tex
~~~

The result is `build/main.pdf`. From the same directory, run `python3 -IB anc/run_checks.py` to reproduce the four tables and the finite checks. The [program guide](paper/anc/README.md) lists the inputs and expected outputs. These checks are independent of the Lean proofs.

## Checking the proofs

From the repository root, with Git and [elan](https://github.com/leanprover/elan) installed, run

~~~sh
cd computer-science/grid
lake exe cache get
lake build
~~~

The [toolchain](lean-toolchain) selects Lean 4.8.0. The [manifest](lake-manifest.json) pins mathlib and its dependencies. The default target checks the library and the 159 selected statements.

For a fresh build and [kernel replay](audit/README.md), run the following in the same directory with Python 3.10 or later. Once the dependencies are available, this command works offline and can replace `lake build`.

~~~sh
python3 -IB check.py --jobs 3
~~~

## Edition

The [tag grid-v15.3](https://github.com/gorevds/science/tree/grid-v15.3/computer-science/grid) identifies the paper and proofs together. The TeX source has SHA-256 `ac944d8473ae4faa5f6e8e09e284e286533d8672781da3d7d29819b1aeb2e6d8`. The [source manifest](audit/sources.sha256) identifies every Lean source used by the audit.
