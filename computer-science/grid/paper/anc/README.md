# Template Recovery and Translation Invariance on Finite Grids

These programs accompany the paper by Dmitrii Gorev and Alexey Dolotov. They require CPython 3.10 or later with the standard library and assertions enabled. Keep the directory containing these programs next to the file `main.tex` as in the source archive. No network connection is needed.

## Reproducing the results

From this directory run

~~~sh
python3 -IB run_checks.py
~~~

Each program runs in a fresh interpreter. The driver checks the exit status and compares the entire standard output, including intermediate lines, with the corresponding text file in `outputs/`. It reports a difference with line numbers. The elapsed times and interpreter information in `outputs/run-record.txt` describe the recorded run and are separate from the numerical results. A full run takes about a minute on a typical desktop. To run individual checks, use

~~~sh
python3 -IB run_checks.py check_tables.py
python3 -IB run_checks.py check_grid.py
python3 -IB run_checks.py check_windows.py
python3 -IB run_checks.py check_extensions.py
~~~

The normal run leaves the reference files unchanged. To replace them after a deliberate update, run `python3 -IB run_checks.py --record`. This option requires a full run. It writes the results and timing log after all programs finish successfully.

## Coverage

| Program | Finite checks | Where to read |
|---|---|---|
| check_tables.py | The displayed inputs, answers and totals of Table 1, all twelve square percentages and the limits row of Table 2, the rule names and class symbols of Table 3, and the bit strings, formulas, minimum sizes and counts of Table 4. It also checks the opening percentages, the six-cell example and the counts for a two-by-three grid directly in the TeX source. Missing source or inconsistent numbers cause a failure. | Tables 1–4, §§1–6, Appendix B |
| check_windows.py | Truth tables of every search on all 63 nonempty subsets of a two-by-three rectangle and four further windows. The program groups searches by black figure, checks the count in each group and the strict bound for the movable sample, and compares the three samples. | §4, §5 |
| check_grid.py | Direct enumeration of 96,774 search descriptions on 15 grids. Each placement is isolated and each prescribed bit is flipped. The program checks uniqueness, representation by whole figures, counts conditional on accepting a movable figure, both formulas for the number of searches, and the numerical examples in the figures. It also compares exact DNF optima for 400 searches. | §§2–5, Appendices A and B |
| check_differences.py | In-place second differences against direct face sums on 176 grids and exact proportions for the three samples on binary cubes through dimension ten and squares with matching numbers of cells where possible. | §§5–6, Appendix C |
| check_extensions.py | Nonrectangular windows, strip counts, the decomposition of the error terms for the uniform bounds with constants 20 and 2, and the dual count. Additional experiments cover estimates on squares, cyclic shifts, unrestricted dictionary costs, the endpoint reduction in Proposition 15 and a preliminary test on uniformly sampled truth tables evaluated by exact averaging. | §§5–6, Appendices A and C |
| check_wide.py | Losses when a box is shortened on one or several axes, the count of full searches, the first corrections and the three leading terms in Corollary 12 on rectangles of fixed dimension. | §6, Appendix C |
| verify_table.py | A separate implementation using packed truth tables. It checks all truth tables on six small grids and recovers 4,118 descriptions on a row of seven cells. The one-bit perturbation test changes each answer of the **corner detector** on each of six specified grids with at least three cells. This test concerns that particular detector. | §2, Appendix A |
| check_dictionary_distance.py | Minimum disagreement with a dictionary of bounded size by exhaustive search on rows of one to four cells and the two-by-two square. | §3, Appendix B |
| check_axes.py | A bijection for shifts with a common transverse vector, missing faces, and a finite geometric sum. A further numerical check bounds the error on a square of side 32. | §§5–6, Appendix C |

## Interpreting the checks

The numerical comparisons use integers and rational numbers. The square percentages in Table 2 are obtained by rounding the exact ratios to the displayed precision. Other decimals in the output illustrate the estimates on a finite sample of grids. The limits row is compared with the values stated in the paper. Its proof is asymptotic.

The 63 windows in check_windows.py include six singletons. The program checks that the movable sample is empty in each singleton and forms no conditional ratio there. Across the 63 windows the program enumerates 5,330 searches. The four additional windows are counted separately.

The 15 grids in check_grid.py include rows of lengths 1 through 9 and six further shapes. Some shapes agree after deleting unit axes. On those with at most four cells, the program compares the layer scans and depth-first recognition algorithm with exhaustive membership in three classes on all 196,884 truth tables. The classes are searches with specified shifts, full searches and full searches for rectangular patches. It records every probed index to detect a repeated read. This instrumentation uses extra memory. The Python implementation tests the answers and probe order only. The word-RAM cost is proved in Appendix A. The separate packed implementation in verify_table.py uses the enumeration routine in verify_positive.py.

For the width-three reduction, check_grid.py takes all 256 subsets of the eight signed three-variable clauses. It constructs the DNF, checks the width of every term and compares its output with the complement of the auxiliary CNF. It compares satisfiability with existence of a nonzero witness for the constructed formula, verifies the extreme inputs and checks the translated witness on 419,904 extended assignments in total. The same program checks the dual count and the strict bound for movable figures, where applicable, on all 1,364 ordered side-length tuples of dimensions one through five with entries from one through four.

For Proposition 15, check_extensions.py considers all 65,814 Boolean functions on zero to four interior cells. The count includes the two constants at each size. The program enumerates ordinary terms independently of the search rules. It keeps exactly the rules that imply both endpoint literals. Breadth-first search over unions of truth tables computes the minimum numbers of terms, full searches and searches with specified shifts. The three optima agree for each interior function. For rectangular patches on the extended row, the same search returns the number of accepting interior assignments. This last comparison concerns only the instances produced by the reduction.

The extra finite estimates for square grids in check_axes.py and check_extensions.py supplement the first corrections in Appendix C.3. The proofs in the paper do not depend on these computations. Finite tests cannot establish the running time, the asymptotic estimates or the complexity classification.

## Bibliographic detail for reference 11

The original title page identifies the following work.

Османзаде Айтана Али гызы. Свойства булевых функций, представляющих изображения на ячеистом экране. Магистерская диссертация. Московский государственный университет имени М. В. Ломоносова, филиал МГУ в городе Баку, факультет прикладной математики. Баку, 2014.

Pages 5 to 7 introduce equivalence by translation on a square screen. Lemma 2 on pages 9 and 10 counts the placements of a nonempty figure. The thesis is cited for these two points.
