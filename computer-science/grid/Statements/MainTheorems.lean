import Grid

/-! Selected statements in the order of the manuscript. -/

-- Theorem 1. Recovery
#check Grid.theorem1_weights
#check Grid.theorem1_lower
#check Grid.theorem1_upper
#check Grid.absent_layer
#check Grid.theorem1_size
#check Grid.theorem1_recovery

-- Lemma 2. Placement isolation
#check Grid.Isolation.isolation
#check Grid.Isolation.Witness.restrict
#check Grid.Isolation.integer_isolation

-- Corollary 3. Essential variables and DNF minima
#check Grid.Isolation.essential_iff
#check Grid.Isolation.cellBounds
#check Grid.Isolation.placementDNF
#check Grid.Isolation.placementCost
#check Grid.Isolation.dnf_bounds
#check Grid.Isolation.dnf_unique
#check Grid.Isolation.uniquePrime

-- Theorem 4. Representation and failure certificates
#check Grid.dictionary_invariant
#check Grid.theorem4
#check Grid.theorem4_layer
#check Grid.theorem4_rectangle
#check Grid.cardinal_test
#check Grid.failure_certificate
#check Grid.first_missing
#check Grid.CertificateBits.address_size
#check Grid.CertificateBits.certificate
#check Grid.Criterion.measured
#check Grid.Criterion.shift_check
#check Grid.Criterion.address_bound
#check Grid.Criterion.checked
#check Grid.Criterion.check_bound

-- Proposition 5. Whole figures
#check Grid.theorem5
#check Grid.Classes.minimum_lower
#check Grid.Classes.minimum_attained
#check Grid.Classes.minimum_unique

-- Theorem 6. Probability on arbitrary windows
#check Grid.theorem6
#check Grid.movable_probability
#check Grid.theorem6_boundary
#check Grid.boundary_box
#check Grid.Estimates.group_probability
#check Grid.two_start_equality
#check Grid.Estimates.shared_numerator
#check Grid.Estimates.sample_positive
#check Grid.Estimates.one_cell

-- Proposition 7. Enumeration on arbitrary windows
#check Grid.proposition7_figures
#check Grid.proposition7_search
#check Grid.proposition7_full
#check Grid.proposition7_good

-- Theorem 8. Rectangles and the intersections
#check Grid.theorem8_v
#check Grid.theorem8_i
#check Grid.theorem8_a
#check Grid.theorem8_r
#check Grid.theorem8_dual
#check Grid.theorem8_g
#check Grid.Classes.universal_dictionaries
#check Grid.Classes.card_representable_patches
#check Grid.Classes.figure_intersections
#check Grid.Classes.card_figure_searches
#check Grid.Classes.rectangle_good
#check Grid.Inclusion.lower_counts

-- Proposition 9. Finite differences
#check Grid.Differences.proposition9
#check Grid.Differences.proposition9_black
#check Grid.Differences.integer_black
#check Grid.Differences.execute_spec
#check Grid.Differences.proposition9_counts
#check Grid.Differences.arithmetic_bound
#check Grid.Differences.slots_bound
#check Grid.Differences.bits
#check Grid.Differences.five_accumulators

-- Theorem 10. Uniform estimates
#check Grid.theorem10
#check Grid.Estimates.patch_remainder_lower
#check Grid.Estimates.search_remainder_lower
#check Grid.Estimates.strip_actual
#check Grid.Estimates.information_limit
#check Grid.Estimates.growing_counts
#check Grid.Estimates.movable_equivalent
#check Grid.Longitudinal.spread_iff
#check Grid.Longitudinal.concrete_errors

-- Corollary 11. First corrections
#check Grid.corollary11

-- Corollary 12. Three samples
#check Grid.corollary12
#check Grid.Rectangles.samples
#check Grid.Rectangles.conditional
#check Grid.Rectangles.multiple_limit
#check Grid.Estimates.rectangular_samples
#check Grid.Estimates.square_sharp
#check Grid.Estimates.binary_samples
#check Grid.Cube.partial_fraction
#check Grid.Cube.unbounded_factor
#check Grid.Square.failure
#check Grid.Square.among_good
#check Grid.Cube.rate

-- Proposition 13. Truth tables
#check Grid.ShiftList.Store.uninitialized
#check Grid.Recognition.DFS.proposition13
#check Grid.Recognition.DFS.checked_work
#check Grid.Recognition.DFS.setup_and_scans
#check Grid.Recognition.exact_probe
#check Grid.Recognition.sharp_grid
#check Grid.Recognition.Setup.proposition13_metered

-- Proposition 14. DNF input
#check Grid.Recognition.screen_DNF
#check Grid.Succinct.verifyDNF_correct
#check Grid.Succinct.figureDict_test
#check Grid.Succinct.Solver.decide_sat
#check Grid.Succinct.Solver.polynomial
#check Grid.Succinct.search_bound
#check Grid.Succinct.dictionary_bound
#check Grid.SuccinctCost.figure_raw
#check Grid.SuccinctCost.dictionary_raw
#check Grid.SuccinctCost.search_raw
#check Grid.Complexity.Row.finite_search_unsat
#check Grid.Complexity.Row.finite_figureDict_unsat
#check Grid.Routing.uniform14
#check Grid.Routing.gadget_runtime
#check Grid.Routing.proposition14_hardness

-- Proposition 15. Dictionaries
#check Grid.Complexity.Row.finite_grid_reduction
#check Grid.Complexity.proposition15_reduction
#check Grid.Complexity.proposition15_patch
#check Grid.Verifier.rectangular_verifier
#check Grid.Verifier.projected
#check Grid.Routing.uniform15
#check Grid.Routing.guard_runtime
#check Grid.Routing.proposition15_hardness
#check Grid.Verifier.Loop.indexed_cost
#check Grid.Verifier.Loop.indexed_correct
#check Grid.Verifier.Loop.program_size

-- Both reductions. Layout, execution and composition
#check Grid.Routing.safe_addresses
#check Grid.Routing.values
#check Grid.Routing.append_polynomial
#check Grid.Routing.chain_transfer

-- Appendix B. Shortest DNFs, approximation, rows and patterns
#check Grid.Isolation.nonunique_iff
#check Grid.Approximation.greedy
#check Grid.Approximation.unrestrictedBound
#check Grid.Approximation.unrestrictedAttained
#check Grid.Row.figures_count
#check Grid.Row.dictionaries_count
#check Grid.Row.patches_count
#check Grid.Row.empty_pattern
#check Grid.Row.full_count
#check Grid.Row.search_count
#check Grid.Row.search_step
#check Grid.Row.good_count
#check Grid.Row.figure_search_count
#check Grid.Classes.Family.exhaustive
#check Grid.Classes.Family.rowCounts
#check Grid.Classes.strict

-- Illustrations and finite numerical results
#check Grid.Examples.figure1
#check Grid.Examples.figure2
#check Grid.Examples.histogram
#check Grid.Examples.ring_collision
#check Grid.Examples.prime01
#check Grid.Examples.table1
#check Grid.Percentages.actual
#check Grid.Percentages.table3
#check Grid.Percentages.table4
#check Grid.Percentages.table8
#check Grid.Percentages.table16
#check Grid.SmallNumbers.table23
#check Grid.SmallNumbers.table3
#check Grid.SmallNumbers.samples_23
#check Grid.Estimates.row_constants
#check Grid.Estimates.width_two
