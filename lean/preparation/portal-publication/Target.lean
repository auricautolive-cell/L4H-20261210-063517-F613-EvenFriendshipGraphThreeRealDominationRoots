import Mathlib

/-- The vertex `none` is the common hub. Each index has two outer vertices. -/
def FriendshipDominationRootTarget.adjacency {n : ℕ} :
    Option (Fin n × Bool) → Option (Fin n × Bool) → Prop
  | none, none => False
  | none, some _ => True
  | some _, none => True
  | some u, some v => u.1 = v.1 ∧ u.2 ≠ v.2

/-- The friendship graph formed from `n` triangles meeting at the hub. -/
def FriendshipDominationRootTarget.graph (n : ℕ) : SimpleGraph (Option (Fin n × Bool)) where
  Adj := FriendshipDominationRootTarget.adjacency
  symm := ⟨by
    intro u v h
    cases u with
    | none => cases v <;> exact h
    | some u =>
      cases v with
      | none => exact h
      | some v =>
        change u.1 = v.1 ∧ u.2 ≠ v.2 at h
        change v.1 = u.1 ∧ v.2 ≠ u.2
        exact ⟨h.1.symm, Ne.symm h.2⟩⟩
  loopless := ⟨by
    intro v h
    cases v with
    | none => exact h
    | some v =>
      change v.1 = v.1 ∧ v.2 ≠ v.2 at h
      exact h.2 rfl⟩

/-- The ordinary domination polynomial, with one monomial for each dominating subset. -/
noncomputable def FriendshipDominationRootTarget.polynomial (n : ℕ) : Polynomial ℝ := by
  classical
  let G := FriendshipDominationRootTarget.graph n
  let dominatingSets := (Finset.univ : Finset (Option (Fin n × Bool))).powerset.filter
    (fun S => ∀ v, v ∈ S ∨ ∃ w ∈ S, G.Adj v w)
  exact dominatingSets.sum (fun S => (Polynomial.X : Polynomial ℝ) ^ S.card)

/-- Alikhani–Brown–Jahari, Question 3.1, as restated in Rather, Open Problem 2.6(i). -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 ≤ n → Even n →
    Set.ncard {x : ℝ | (FriendshipDominationRootTarget.polynomial n).IsRoot x} = 3
