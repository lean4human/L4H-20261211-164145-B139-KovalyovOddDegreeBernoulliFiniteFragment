import Mathlib

open Polynomial

def wishpool_target_prop : Prop :=
  ∀ (F : Type) [Field F] [LinearOrder F] [IsStrictOrderedRing F]
    (exp : F → F),
    (∀ u : F, 0 < exp u) →
    (∀ u v : F, exp (u + v) = exp u * exp v) →
    StrictMono exp →
    (∀ b : F, 0 < b → ∃ z : F, exp z = b) →
    ∀ (n : ℕ), Odd n →
      (∀ (k : ℕ), Odd k → k ≤ n → ∀ u : F,
        Finset.sum (Finset.range (k + 1)) (fun j => u ^ j / (Nat.factorial j : F)) ≤ exp u) →
      ∀ (x y z : F), -1 < x → (n : F) < y → exp z = 1 + x →
        Finset.sum (Finset.range (n + 1))
          (fun k => ((descPochhammer F k).eval y / (Nat.factorial k : F)) * x ^ k) ≤ exp (y * z)
