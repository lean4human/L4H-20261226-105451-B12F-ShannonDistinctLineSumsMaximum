import Mathlib.Data.List.Dedup
import Mathlib.Algebra.BigOperators.Group.List.Defs
import Mathlib.Algebra.Group.Prod
import Mathlib.Algebra.Group.Int.Defs

def shannonCell (i : ℕ) : ℤ × ℤ :=
  let steps := (List.range i).flatMap fun k =>
    let d : ℤ × ℤ := match k % 4 with
      | 0 => (1, 0)
      | 1 => (0, 1)
      | 2 => (-1, 0)
      | _ => (0, -1)
    List.replicate (k / 2 + 1) d
  (steps.take i).sum

def shannonTotals (coord : (ℤ × ℤ) → ℤ) (a : ℕ → ℕ) (n : ℕ) : List ℕ :=
  let line := fun i => coord (shannonCell i)
  let cells := List.range n
  (cells.map line).dedup.map fun h =>
    ((cells.filter fun i => line i == h).map a).sum

def shannonFits (a : ℕ → ℕ) (i m : ℕ) : Prop :=
  let b := fun j => if j = i then m else a j
  0 < m ∧ (shannonTotals Prod.snd b (i + 1) ++
    shannonTotals Prod.fst b (i + 1)).Nodup

def shannonStep (a : ℕ → ℕ) (i : ℕ) : Prop :=
  shannonFits a i (a i) ∧ ∀ m : ℕ, shannonFits a i m → a i ≤ m

def wishpool_target_prop : Prop :=
  ∃ a : ℕ → ℕ, a 0 = 1 ∧
    (∀ i : ℕ, 0 < i → i < 10000000 → shannonStep a i) ∧
    a 6454126 = 248 ∧ ∀ i : ℕ, i < 10000000 → a i ≤ 248
