module

public import Mathlib

/-!
# Erdős Problem 367: exponents for products of r-full parts

`B r n` is the r-full part of `n`. These theorems give lower bounds for the exponent of
`∏_{n ≤ m < n+k} B r m` along infinitely many `n`: `r/(r-1)` for every even `r`, `3/2` for `r = 3`,
`5/4` for `r = 5`, and `1 + (r^2+1)/(r(r^2-r+1))` for odd `r ≥ 5`, and, conditional on the abc
conjecture, the matching upper bound `r/(r-1)` for `k = 2`. The definitions and statements are those
of `FormalConjectures/ErdosProblems/367.lean` and `FormalConjectures/Wikipedia/ABC.lean` in
google-deepmind/formal-conjectures (PR #8897), with `type_of% ABC.abc` written out as
`ABC.abcConjecture`.
-/

@[expose] public section

namespace Erdos367

/--
`B r n` is the $r$-full part of $n$: the product of prime powers $p^a \| n$ with $a \geq r$.
-/
def B (r n : ℕ) : ℕ :=
  ∏ i ∈ n.factorization.support with r ≤ n.factorization i, i ^ n.factorization i

end Erdos367

namespace ABC

/-- The radical of `n`, the product of its distinct prime factors. -/
def radical (n : ℕ) : ℕ := n.primeFactors.prod id

/-- The abc conjecture, in the form of `ABC.abc` in formal-conjectures: for every `ε > 0` there are
only finitely many triples of pairwise coprime positive integers with `a + b = c` and
`c > rad(abc) ^ (1 + ε)`. -/
abbrev abcConjecture : Prop :=
  ∀ ε : ℝ, 0 < ε →
    {(a, b, c) : ℕ × ℕ × ℕ | 0 < a ∧ 0 < b ∧ 0 < c ∧ ({a, b, c} : Set ℕ).Pairwise Nat.Coprime ∧
    a + b = c ∧ (radical <| a * b * c : ℝ)^(1 + ε) < c}.Finite

end ABC

open Asymptotics Filter

namespace Erdos367

theorem erdos_367.variants.higher_full_parts_even :
    ∀ r k : ℕ, 2 ≤ r → Even r → 2 ≤ k → ∀ ε : ℝ, ε < 1 / ((r : ℝ) - 1) →
      atTop.limsup (fun n ↦
        ((∏ m ∈ .Ico n (n + k), B r m : ℕ) / (n : ℝ) ^ (1 + ε) |>.toEReal)) = ⊤ := by
  sorry

theorem erdos_367.variants.higher_full_parts_abc_two (habc : ABC.abcConjecture) :
    ∀ r : ℕ, 2 ≤ r → ∀ ε : ℝ, 1 / ((r : ℝ) - 1) < ε →
      Tendsto (fun n ↦ ((∏ m ∈ .Ico n (n + 2), B r m : ℕ) : ℝ) / (n : ℝ) ^ (1 + ε))
        atTop (nhds 0) := by
  sorry

theorem erdos_367.variants.five_full_lower :
    ∀ k : ℕ, 2 ≤ k → ∀ ε : ℝ, 0 < ε →
      ∃ᶠ n : ℕ in atTop,
        (n : ℝ) ^ ((5 : ℝ) / 4 - ε) ≤ ((∏ m ∈ .Ico n (n + k), B 5 m : ℕ) : ℝ) := by
  sorry

theorem erdos_367.variants.three_full_lower :
    ∀ k : ℕ, 2 ≤ k → ∀ ε : ℝ, 0 < ε →
      ∃ᶠ n : ℕ in atTop,
        (n : ℝ) ^ ((3 : ℝ) / 2 - ε) ≤ ((∏ m ∈ .Ico n (n + k), B 3 m : ℕ) : ℝ) := by
  sorry

theorem erdos_367.variants.odd_full_lower :
    ∀ r k : ℕ, 5 ≤ r → Odd r → 2 ≤ k → ∀ ε : ℝ, 0 < ε →
      ∃ᶠ n : ℕ in atTop,
        (n : ℝ) ^ (1 + ((r : ℝ) ^ 2 + 1) / ((r : ℝ) * ((r : ℝ) ^ 2 - r + 1)) - ε) ≤
          ((∏ m ∈ .Ico n (n + k), B r m : ℕ) : ℝ) := by
  sorry

end Erdos367
