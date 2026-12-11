import Mathlib

def wishpool_target_prop : Prop := by
  classical
  exact
    ∃ (n : ℕ) (G : SimpleGraph (Fin n)),
      let D : Polynomial ℚ :=
        ((Finset.univ : Finset (Fin n)).powerset).sum (fun S =>
          if (∀ v : Fin n, v ∉ S → ∃ u ∈ S, G.Adj v u) then
            Polynomial.X ^ S.card
          else 0)
      G.Connected ∧ Nat.card D.Gal = 8 ∧ IsCyclic D.Gal
