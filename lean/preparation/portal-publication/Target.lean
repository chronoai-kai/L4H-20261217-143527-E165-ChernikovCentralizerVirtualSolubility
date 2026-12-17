import Mathlib.GroupTheory.Index
import Mathlib.GroupTheory.OrderOfElement
import Mathlib.GroupTheory.Solvable
import Mathlib.GroupTheory.Subgroup.Centralizer

def quasicyclicAt (p : ℕ) (A : Type*) [Group A] : Prop :=
  p.Prime ∧ ∃ a : ℕ → A,
    (∀ i, orderOf (a i) = p ^ (i + 1)) ∧
    (∀ i, a (i + 1) ^ p = a i) ∧
    ∀ x : A, ∃ i k : ℕ, x = a i ^ k

def chernikovGroup (C : Type*) [Group C] : Prop :=
  ∃ D : Subgroup C, D.Normal ∧ D.FiniteIndex ∧
    ∃ (n : ℕ) (P : Fin n → Subgroup D) (p : Fin n → ℕ),
      (∀ i, quasicyclicAt (p i) (P i)) ∧
      Nonempty (D ≃* ((i : Fin n) → P i))

def wishpool_target_prop : Prop :=
  ∀ (G : Type*) [Group G],
    (∀ S : Set G, S.Finite → Finite (Subgroup.closure S)) →
    (∃ x : G, chernikovGroup (Subgroup.centralizer ({x} : Set G))) →
    ∃ H : Subgroup G, H.FiniteIndex ∧ Group.IsSolvable H