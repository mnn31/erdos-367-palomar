module

public import Erdos367

@[expose] public section

open Asymptotics Filter

namespace Erdos367

theorem erdos_367.variants.higher_full_parts_even :
    ∀ r k : ℕ, 2 ≤ r → Even r → 2 ≤ k → ∀ ε : ℝ, ε < 1 / ((r : ℝ) - 1) →
      atTop.limsup (fun n ↦
        ((∏ m ∈ .Ico n (n + k), B r m : ℕ) / (n : ℝ) ^ (1 + ε) |>.toEReal)) = ⊤ :=
  ErdosLean.Erdos367EvenR.erdos_367.variants.higher_full_parts_even

theorem erdos_367.variants.higher_full_parts_abc_two (habc : ABC.abcConjecture) :
    ∀ r : ℕ, 2 ≤ r → ∀ ε : ℝ, 1 / ((r : ℝ) - 1) < ε →
      Tendsto (fun n ↦ ((∏ m ∈ .Ico n (n + 2), B r m : ℕ) : ℝ) / (n : ℝ) ^ (1 + ε))
        atTop (nhds 0) :=
  ErdosLean.Erdos367EvenR.erdos_367.variants.higher_full_parts_abc_two habc

theorem erdos_367.variants.five_full_lower :
    ∀ k : ℕ, 2 ≤ k → ∀ ε : ℝ, 0 < ε →
      ∃ᶠ n : ℕ in atTop,
        (n : ℝ) ^ ((5 : ℝ) / 4 - ε) ≤ ((∏ m ∈ .Ico n (n + k), B 5 m : ℕ) : ℝ) :=
  ErdosLean.Erdos367OddR5.erdos_367.variants.five_full_lower

theorem erdos_367.variants.three_full_lower :
    ∀ k : ℕ, 2 ≤ k → ∀ ε : ℝ, 0 < ε →
      ∃ᶠ n : ℕ in atTop,
        (n : ℝ) ^ ((3 : ℝ) / 2 - ε) ≤ ((∏ m ∈ .Ico n (n + k), B 3 m : ℕ) : ℝ) :=
  ErdosLean.Erdos367OddR5.erdos_367.variants.three_full_lower

theorem erdos_367.variants.odd_full_lower :
    ∀ r k : ℕ, 5 ≤ r → Odd r → 2 ≤ k → ∀ ε : ℝ, 0 < ε →
      ∃ᶠ n : ℕ in atTop,
        (n : ℝ) ^ (1 + ((r : ℝ) ^ 2 + 1) / ((r : ℝ) * ((r : ℝ) ^ 2 - r + 1)) - ε) ≤
          ((∏ m ∈ .Ico n (n + k), B r m : ℕ) : ℝ) :=
  ErdosLean.Erdos367OddR5.erdos_367.variants.odd_full_lower

end Erdos367
