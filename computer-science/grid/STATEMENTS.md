# Statement index

[Template Recovery and Translation Invariance on Finite Grids](paper/grid.pdf) · [TeX](paper/main.tex) · [159 selected declarations](Statements/MainTheorems.lean) · [Build and verification](README.md)

A black support is a finite set of cells. [Search](Proofs/Grid/Basic.lean#L18) asks whether some allowed shift matches it. [Valid](Proofs/Grid/Basic.lean#L20) records the assumptions on the window, the prescribed black and white cells and the shifts. The [truth table](Proofs/Grid/Recovery.lean#L10) is the family of accepted supports, so counting distinct tables counts distinct functions.

## Sections 2–4. Recovery and representation

| Result | Where to read the proof |
| --- | --- |
| Theorem 1 | The [minimum and maximum weights](Proofs/Grid/Recovery.lean#L36) identify two layers. The [black sets](Proofs/Grid/Recovery.lean#L49) of the lightest accepted images and the [white sets](Proofs/Grid/Recovery.lean#L59) of the heaviest accepted images determine the [normalized template and shifts](Proofs/Grid/Recovery.lean#L133), even when [one colour is absent](Proofs/Grid/Recovery.lean#L80). |
| Lemma 2 | [Fixing the cells outside one placement](Proofs/Grid/IsolationVectors.lean#L28) leaves exactly [its own matching condition](Proofs/Grid/Isolation.lean#L122). |
| Corollary 3 | The [essential cells](Proofs/Grid/Isolation.lean#L172) are the union of the placed masks. The [placement DNF](Proofs/Grid/IsolationDNF.lean#L62) attains both [lower bounds](Proofs/Grid/IsolationDNF.lean#L197). Equality in the literal count [determines all terms](Proofs/Grid/IsolationDNF.lean#L207). |
| Theorem 4 | For a search, [representation by whole figures](Proofs/Grid/Dictionary.lean#L41) is equivalent to the [lower-layer criterion](Proofs/Grid/Dictionary.lean#L117). On a rectangle this gives a [bounding-box test](Proofs/Grid/Boxes.lean#L123). A [failure certificate](Proofs/Grid/Failure.lean#L16) consists of the empty support or two translates with different labels. |
| Proposition 5 | A [single whole figure](Proofs/Grid/Dictionary.lean#L161) defines a search exactly when it fits in one position. In a [minimum dictionary](Proofs/Grid/IsolationMinimum.lean#L28) there is [one representative per accepted translation class](Proofs/Grid/IsolationMinimum.lean#L23). |
| Theorem 6 | On a window with at least two cells, the [least boundary loss](Proofs/Grid/SharpBoundary.lean#L13) determines a [strict upper bound on the probability of representation](Proofs/Grid/SharpBoundary.lean#L46) among searches accepting a [movable figure](Proofs/Grid/Movable.lean#L11). On a rectangle the loss equals the [cross-section size](Proofs/Grid/SharpBoundary.lean#L55) perpendicular to a longest axis. |

## Sections 5–6. Counting functions and taking limits

| Result | Where to read the proof |
| --- | --- |
| Proposition 7 | On an arbitrary finite window, sum over shapes to count [figures](Proofs/Grid/Black.lean#L135), [searches](Proofs/Grid/Shapes.lean#L187), [full searches](Proofs/Grid/Shapes.lean#L194) and [representable searches](Proofs/Grid/Black.lean#L107). |
| Theorem 8 | On rectangles, the five sums count [figures](Proofs/Grid/Enumeration.lean#L71), [patches](Proofs/Grid/Enumeration.lean#L112), [full searches](Proofs/Grid/Enumeration.lean#L76), [all searches](Proofs/Grid/Enumeration.lean#L81) and [representable searches](Proofs/Grid/Enumeration.lean#L97). The [dual sum](Proofs/Grid/Enumeration.lean#L89) groups searches by the shape of the shift set. |
| Proposition 9 | [Second differences](Proofs/Grid/IsolationCountsBoxes.lean#L161) and the [scaled transform](Proofs/Grid/IsolationCountsInteger.lean#L44) give [all five counts](Proofs/Grid/IsolationCountsScreen.lean#L94). Separate bounds cover [arithmetic operations](Proofs/Grid/IsolationCountsCost.lean#L106), [storage](Proofs/Grid/IsolationCountsCost.lean#L130) and [bit lengths](Proofs/Grid/IsolationCountsWidth.lean#L84). |
| Theorem 10 | When the longest side has length at least two, the [normalized counts](Proofs/Grid/Uniform.lean#L9) satisfy [five uniform estimates](Proofs/Grid/Uniform.lean#L16). The [explicit inequalities](Proofs/Grid/EstimatesUniform.lean#L94) are independent of dimension. The two nonnegative remainders [count specific subfamilies](Proofs/Grid/Residual.lean#L138) and vanish on a row. |
| Corollary 11 | The [first corrections](Proofs/Grid/Corrections.lean#L36) have explicit error bounds once the cross-section has at least as many cells as there are axes. |
| Corollary 12 | [Finite bounds](Proofs/Grid/Corrections.lean#L46) give the three limits on [rectangles of fixed dimension](Proofs/Grid/EstimatesSampleLimits.lean#L31). Compare the [sharp estimate for squares](Proofs/Grid/EstimatesSampleLimits.lean#L59) with the [limits on binary cubes](Proofs/Grid/EstimatesSampleLimits.lean#L47). |

Corollary 12 compares the proportions of representable searches in three samples.

1. All searches.
2. Searches accepting a movable figure.
3. Searches allowing at least two shifts.

The last two samples differ but contain [the same representable searches](Proofs/Grid/EstimatesMultiple.lean#L107). When the cross-section grows in [fixed dimension](Proofs/Grid/Asymptotic.lean#L26), the three proportions tend to $(1,0,1)$. On binary cubes of growing dimension they tend to $(1,0,0)$.

## Appendix A. Recognition and dictionary minimization

**Proposition 13.** The [truth-table recognizer](Proofs/Grid/ComplexityComplete.lean#L48) recovers a normalized description whenever one exists. It reads each entry at most once and uses at most $11n+10$ auxiliary words. The [operation bound](Proofs/Grid/ComplexityMetered.lean#L91) uses the [word and scan model](COMPLEXITY.md). The [optimal expected number of probes](Proofs/Grid/ComplexityGridProbes.lean#L76) is a separate decision-tree result.

**Proposition 14.** For DNF input of width at most two, the [search test](Proofs/Grid/ComplexityTwoSAT.lean#L89) and [dictionary test](Proofs/Grid/ComplexityTwoSAT.lean#L152) use a [polynomial 2-SAT solver](Proofs/Grid/ComplexitySatBound.lean#L145). For unrestricted width, see the [single-figure test](Proofs/Grid/SuccinctCostRaw.lean#L50) and the certificates for failure of [search](Proofs/Grid/SuccinctCostRaw.lean#L69) and [dictionary](Proofs/Grid/SuccinctCostRaw.lean#L57) membership. The reduction from 3-CNF unsatisfiability produces a [DNF of width at most three](Proofs/Grid/ComplexityGridSAT.lean#L66). On a row, unsatisfiability is equivalent to membership in any one of the [three search families](Proofs/Grid/ComplexityGridSAT.lean#L90). The same holds for [whole-figure dictionaries](Proofs/Grid/ComplexityGridSAT.lean#L95).

**Proposition 15.** Adding two prescribed black endpoints gives the [row reduction from Min-DNF](Proofs/Grid/ComplexityGridMin.lean#L157). For full searches and for searches with specified shifts, the same budget works in both directions, including zero. The [certificate formula](Proofs/Grid/VerifierScreens.lean#L61) and the [indexed verifier](Proofs/Grid/VerifierUniform.lean#L85) check the dictionary against the truth table. See the [verification costs](Proofs/Grid/VerifierUniform.lean#L60) and [certificate layout](VERIFIER.md).

### Where the complexity assumptions enter

Lean checks the programs for the [3-CNF reduction](Proofs/Grid/RouterUniform.lean#L75) and the [Min-DNF reduction](Proofs/Grid/RouterUniform.lean#L87), their [address bounds](Proofs/Grid/RouterComposition.lean#L8) and [polynomial composition](Proofs/Grid/RouterTransfer.lean#L20). The two hardness transfers have explicit hypotheses.

| Conclusion | Premise named `base` |
| --- | --- |
| [`proposition14_hardness`](Proofs/Grid/RouterComposition.lean#L67) | `Hard (chained R) K clauseInput` for 3-CNF unsatisfiability |
| [`proposition15_hardness`](Proofs/Grid/RouterComposition.lean#L72) | `Hard (chained R) K tableInput` for Min-DNF with a truth table |

[`Hard`](Proofs/Grid/RouterTransfer.lean#L40) quantifies over all problems in the class `K`. [`Chain`](Proofs/Grid/RouterComposition.lean#L43) allows a computation in the base model `R` followed by finitely many block programs with matching layouts. The paper uses references 10 and 19 for the source problems. The formalization does not prove their hardness, the correspondence between encodings or a general simulation theorem relating the block model to Turing machines. The [coverage notes](PROOFS.md) explain the scope of the NP- and coNP-completeness claims.

## Other proofs and examples

- **Appendix B.** Minimizing the term count alone can give [several shortest DNFs](Proofs/Grid/IsolationShortest.lean#L188). The appendix also covers [best approximation with a bounded dictionary](Proofs/Grid/SelectionCost.lean#L20) and [counts on a row](Proofs/Grid/IsolationRow.lean#L161).
- **Appendix C.** The [transverse sum](Proofs/Grid/Estimates.lean#L96), [growing cross-sections](Proofs/Grid/EstimatesConsequences.lean#L66) and [face estimates](Proofs/Grid/Corrections.lean#L16) support the asymptotics. See [the estimates guide](ESTIMATES.md).
- **Figures 1 and 2.** Check [four matches](Proofs/Grid/Illustrations.lean#L17), the [22 accepted words](Proofs/Grid/IsolationExamples.lean#L138) and the [weight histogram and two extreme layers](Proofs/Grid/Illustrations.lean#L31).
- **Tables 1–4.** Check the [four-cell examples](Proofs/Grid/IsolationExamples.lean#L34), [rounding](Proofs/Grid/Percentages.lean#L126) for [all four squares](Proofs/Grid/Percentages.lean#L105), dictionaries of [whole figures](Proofs/Grid/IsolationMinimum.lean#L35) or [template searches](Proofs/Grid/IsolationPatches.lean#L162), and [nine membership patterns](Proofs/Grid/IsolationPatterns.lean#L53) with [their counts](Proofs/Grid/IsolationPatterns.lean#L187).
