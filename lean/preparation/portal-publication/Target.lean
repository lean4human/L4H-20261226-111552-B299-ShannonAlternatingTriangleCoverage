import Mathlib.Data.Nat.GCD.Basic

def shannonRank (r c : ℕ) : ℕ :=
  r * (r + 1) / 2 + if r % 2 = 0 then r - c else c

def shannonAdmissible (a : ℕ → ℕ → ℕ) (r c m : ℕ) : Prop :=
  0 < m ∧ ∀ s d : ℕ, d ≤ s → shannonRank s d < shannonRank r c →
    m ≠ a s d ∧
      (((s + 1 = r ∧ (d + 1 = c ∨ d = c)) ∨
        (s = r ∧ (d + 1 = c ∨ c + 1 = d))) → 1 < Nat.gcd m (a s d))

def wishpool_target_prop : Prop :=
  ∃ a : ℕ → ℕ → ℕ, a 0 0 = 2 ∧
    (∀ r c : ℕ, 0 < r → c ≤ r →
      shannonAdmissible a r c (a r c) ∧
      ∀ m : ℕ, shannonAdmissible a r c m → a r c ≤ m) ∧
    ∀ v : ℕ, 1 < v → ∃ r c : ℕ, c ≤ r ∧ a r c = v
