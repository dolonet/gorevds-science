import Grid.Representation
import Grid.IsolationLongMain
/-! All five uniform estimates with counts of distinct truth tables. -/
namespace Grid
open Finset Estimates
variable {ι : Type} [Fintype ι] [DecidableEq ι]
variable {n x : ι → ℤ} {i j : ι} {D : Finset (ι → ℤ)}

noncomputable def counts (n : ι → ℤ) : Counts where
  v := ((figures (axes ι) (screen n)).card : ℚ) / 2^volume n
  i := ((Grid.patches n).card : ℚ) / 2^volume n
  a := ((fullSearches (screen n)).card : ℚ) / 3^volume n
  r := ((searches (screen n)).card : ℚ) / 3^volume n
  g := ((good (screen n)).card : ℚ) / 3^volume n

theorem theorem10 (hn : ∀ j, 1 ≤ n j) (i : ι) (hN : 2 ≤ (n i).toNat) :
    ∃ Ei Er, Uniform (n i).toNat (area n i) (counts n) Ei Er := by
  obtain ⟨Ei,Er,hi,hr,hi₀,hi₁,hr₀,hr₁,row⟩ := Longitudinal.theorem10_ir hn i hN
  exact ⟨Ei,Er,theorem10_v hn i hN,hi,theorem10_a hn i hN,hr,theorem10_g hn i hN,
    ⟨hi₀,hi₁⟩,⟨hr₀,hr₁⟩,row⟩

end Grid
