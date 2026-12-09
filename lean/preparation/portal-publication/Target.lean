import Mathlib.Algebra.Group.Pointwise.Finset.Basic

open scoped Pointwise

universe u

/-- Evans–Mammoliti–Wanless, Conjecture 4.1. Each row and column uses the original symbols. -/
def wishpool_target_prop : Prop :=
  ∀ (G : Type u) [Group G] [DecidableEq G] (X Y : Finset G),
    (X * Y).card < 2 * X.card →
    2 * (X * Y).card < 3 * Y.card →
    ∃ R C : Finset G,
      X ⊆ R ∧ Y ⊆ C ∧
      R.card = (X * Y).card ∧ C.card = (X * Y).card ∧
      (∀ r ∈ R, ({r} : Finset G) * C = X * Y) ∧
      (∀ c ∈ C, R * ({c} : Finset G) = X * Y)
