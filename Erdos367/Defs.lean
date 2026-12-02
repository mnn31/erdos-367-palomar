module

public import Mathlib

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
