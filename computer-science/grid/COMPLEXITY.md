# Appendix A in Lean

Import `Grid.ComplexityMetered` for the recognition, reduction and
scan-accounting results. The three companion modules listed below provide
the remaining routing and verification results.
The source is Appendix A of Grid 15.3, TeX SHA-256
`ac944d8473ae4faa5f6e8e09e284e286533d8672781da3d7d29819b1aeb2e6d8`.

## Truth tables and shift lists

`Grid.Recognition.DFS.proposition13` combines the two scans, the candidate,
the final comparison and the principal resource counts. The parameter
`Grid.Complexity.Mode` selects `Grid.searches`, `Grid.fullSearches` or `Grid.patches`.
These are exactly the three finite families used in the enumeration proofs.
The theorem applies to a nonempty rectangular grid with any finite axis
type. The positive entries of the input table are a finite set of supports.

* `Grid.ShiftList.Store.uninitialized` quantifies over both initial arrays.
  The occupied prefix invariant proves that the two lookups detect exactly
  the duplicates. Address validation is a parameter.
* `Grid.Recognition.Scan.summary_eq` identifies the results of two successive
  first-hit scans with the extreme support families. On a single occupied
  layer, the second scan reuses the first result.
* `Grid.Recognition.recover_table` recovers the normalized triple. For either
  nonempty colour, locate the origins of its translates. The origin of this
  set differs from the origin of a chosen copy by the translation needed to
  put the copy in the frame anchored at the shift set. Align both colours
  that way and normalize their union. This avoids sorting the two lists.
* `Grid.Recognition.DFS.runTest_spec` characterizes the returned triple.
  `grid_test` proves that acceptance is equivalent to membership.

The following statements are in `Grid.Recognition.DFS`.

| Result | What the proof checks |
| --- | --- |
| `execute_eq` | Direct recursion with a consumer agrees with the leaf sequence of the trace. |
| `rank_exact`, `full_exact` | A rank traversal generates exactly its rank. The full traversal reaches every image with the right mask of surviving shifts. Neither traversal repeats an address. |
| `rankExec_eq`, `compare_exec` | The bounded list collector realizes one rank scan. A second consumer compares the interior ranks using the live masks at the leaves. |
| `buffer_sizes`, `stored_prefix` | A successful pair of buffers contains exactly the two extreme lists. After any accepted prefix of the stream, the buffer has at most n supports. |
| `initial_reads_bound`, `checked_reads` | The probe schedule has no duplicates and length at most 2ⁿ. This also covers a negative input that reaches the final comparison. |
| `visits_bound` | The sum of traversal calls is less than 10 · 2ⁿ, including tests at pruned branches. The bound charges a full final traversal even on early rejection. |
| `setup_and_scans` | For any fixed setup polynomial bounded by c nᵏ, the resulting charge is at most d + c(kᵏ + 10)2ⁿ, given cost at most c per traversal call. The metered version below specializes this estimate. |
| `word_transition`, `frame_inj` | Shift-mask intersections are bitwise ANDs. An image prefix, a live mask, two counters and a branch bit fit in five screen words. |
| `description_words`, `axis_fits` | The normalized description is recoverable from three words. Every active axis length fits a counter. |
| `screen_registers`, `bits_linear` | The depth-first stack has at most n+1 frames. The listed traversal arrays, buffers, frame slots, candidate and retained lengths have at most 11n+10 screen-word slots. |

The probe lists and traversal trees specify observations. The recursion
`execute` directly invokes the consumer without first constructing these
objects. `observed` includes the first excess hit of a failed scan.
The final comparison is charged for all interior addresses even if it
terminates early.

`Grid.Recognition.exact_probe` proves the deterministic lower bound.
`Grid.Recognition.sharp_grid` with `classes_admit` proves the exact randomized
probe bound. Each seed selects a finite binary decision tree, allowing
adaptive and repeated queries. The upper bound uses a three-outcome seed.
Probabilities range over a linearly ordered field. The lower bound
quantifies over all finite seed spaces.

## Accounting for setup

`Grid.Recognition.Setup.proposition13_metered` proves that the charged
recognizer returns the same description and decision. Its charge is at most
d + (100 · 6⁶ + 10)2ⁿ. Here d counts the initial side-length scan.
The rest counts coordinate scans and traversal calls. These are different
kinds of work. The constant in this sum has no claim to optimality.

* `coords_eq` and `recover_common` show that the candidate arithmetic needs
  only the nontrivial axes and one representative of all unit axes.
  The latter can be omitted when there are no unit axes. The proof covers
  candidates that fail validation.
* `check_eq` uses scans of the two supplied lists and the allowed starts.
  Full shifts and rectangularity are checked by two cardinality products.
  `sizes_compressed` justifies omitting unit factors. `count_registers`
  bounds both products by the number of cells after validation.
* `origin_visits`, `occurrence_visits`, `feasibility_visits` and
  `mask_visits` bound the comparison domains by the lengths of those
  actual lists and supports. `mask_scan` identifies the bits computed by
  the mask scans. `from_buffers` applies the setup estimate to both
  buffers of the capped recognizer.
* The meter charges full cross scans, including list terminators.
  It allows a fresh scan of the retained lengths for every coordinate
  of a point. `meter_bound` bounds setup by 50(n+1)⁶ coordinate visits.
  This estimate is deliberately conservative.

## DNF input

`Grid.Succinct` represents each consistent term by two disjoint supports.
Finite sets merge repetitions, and `clean_prune` removes contradictory terms.
The candidate comes from the terms themselves. `Grid.Recognition.screen_DNF`
connects the width-two search test to the same three counted families.
`figureDict_test` covers dictionaries of complete figures.
`figure_search` selects a witness for the single-figure criterion at
every width.

A forbidden assignment represents one CNF clause. `Grid.Succinct.Solver`
eliminates variables by taking pairs of residual forbidden assignments.
`decide_sat` proves correctness, including variables fixed to zero outside
the window. `polynomial` bounds the clause inspections and attempted pairs
on width-two inputs. `search_bound` and `dictionary_bound` sum these costs
over all calls. For m initial clauses the pool throughout elimination
has at most (2m + 1)² distinct clauses.

## Reductions on finite screens

`Grid.Complexity.Row` uses Unit as the axis type. Variable i on a zero-based
row occurs at coordinate i+1. Theorems `search_equiv`, `figure_equiv`,
`cover_equiv` and `dnf_equiv` identify the row predicates and budgets with
their finite-grid counterparts. `Related.placement` identifies individual
matches. The conversions allow n = 0 where relevant.

* `finite_search_unsat` and `finite_figureDict_unsat` prove the reduction from
  unsatisfiability of 3-CNF. The cleaned grid DNF has width at most three,
  m + k + 3 variables and at most m + 3k + 4 terms.
* `finite_grid_reduction` transforms a table by translating every accepted
  support one step and adjoining both endpoints. It preserves every DNF
  budget for either choice of the shift convention. `fourfold_grid` gives
  the table expansion. `finite_patches` identifies the patch threshold with
  the number of accepted inputs.

For an arbitrary nonempty screen, `Grid.Certificate.certificate` bounds
the number of rules by the smaller of the budget and the table length.
`bits_injective` encodes a rebased rule using two masks and one bit per
ordered pair of cells. `full_check` tests completeness by differences of
cell pairs. `scan_size` bounds the product of the loop domains.

`Grid.Complexity.Projection` gives bit-level layouts for both maps. At each
fixed shape, each output bit is a constant or one specified input bit.
`tableCopy` copies the binary threshold unchanged. `clauseCopy` uses
incidence vectors for signed literals and an explicit indexing of gadget
clauses. The respective span bounds are 4s and 80s² for input span s,
including the size parameters in unary. `copy_traffic` counts bit reads and
writes. `Copy.thenCopy` composes projections. `table_transfer` and
`clause_transfer` transfer a supplied hardness hypothesis under closure of
its reduction criterion under postcomposition with the given map.

## Companion modules

* [RouterComposition](Proofs/Grid/RouterComposition.lean) checks uniform
  address generation and composition. `Grid.Routing.safe_addresses`
  verifies the meaning and bounds of the flat addresses.
  `gadget_runtime` and `guard_runtime` bound the two fixed programs.
  `proposition14_hardness` and `proposition15_hardness` transfer a base
  hardness assumption through the composed programs.
* [SuccinctCostRaw](Proofs/Grid/SuccinctCostRaw.lean) starts from raw literal
  lists. `Grid.SuccinctCost.figure_raw`, `dictionary_raw` and
  `search_raw` include input preparation in the decision and verification
  costs.
* [VerifierScreens](Proofs/Grid/VerifierScreens.lean) provides the budget
  verifier. `Grid.Verifier.rectangular_verifier` bounds witness length
  and circuit cost and proves the accepting-witness equivalence on a
  rectangular screen.

## Scope of these results

The resource proofs above count mathematical registers, traversal calls,
set sizes, SAT elimination operations and logical bit traffic. In particular,
the 11n+10 bound applies to the explicitly listed slots in `Slots`.
The RAM interpretation uses the paper's unit-cost word operations.
The setup meter counts visits to explicitly bounded scan domains. It
does not expand coordinate arithmetic, address decoding, register allocation
or the handling of intermediate rejected candidates into machine instructions.
Several finite choices, such as a traversal order, are noncomputable in Lean.
The cited completeness
theorems for 3-SAT and Min-DNF remain external. These modules make no claim
to formalize general Turing machine definitions of P, NP and coNP.
