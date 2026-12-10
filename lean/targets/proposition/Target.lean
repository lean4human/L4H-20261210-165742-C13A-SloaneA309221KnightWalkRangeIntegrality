import Mathlib

open Finset

private def knightWalkMove : Fin 8 → ℤ × ℤ :=
  ![(1, 2), (2, 1), (2, -1), (1, -2), (-1, -2), (-2, -1), (-2, 1), (-1, 2)]

private def knightWalkPosition {n : ℕ} (w : Fin n → Fin 8) (j : ℕ) : ℤ × ℤ :=
  ∑ i : Fin n, if (i : ℕ) < j then knightWalkMove (w i) else 0

private def knightWalkVisited {n : ℕ} (w : Fin n → Fin 8) : Finset (ℤ × ℤ) :=
  (range (n + 1)).image (knightWalkPosition w)

private def knightWalkExpectedRange (n : ℕ) : ℚ :=
  (∑ w : Fin n → Fin 8, ((knightWalkVisited w).card : ℚ)) / 8 ^ n

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 ≤ n → ∃ m : ℤ, knightWalkExpectedRange n * 2 ^ (3 * n - 3) = (m : ℚ)
