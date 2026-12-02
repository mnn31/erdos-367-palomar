# Erdős Problem 367: exponents for products of r-full parts

[Erdős Problem 367](https://www.erdosproblems.com/367) asks how large the product of the r-full
parts `B_r(m)` of `k` consecutive integers `m` can be. This project proves in Lean 4 with Mathlib
that for every `k ≥ 2` there are infinitely many `n` with `∏_{n ≤ m < n+k} B_r(m) ≥ n^(θ - ε)` for

- `θ = r/(r-1)` for every even `r`,
- `θ = 3/2` for `r = 3` and `θ = 5/4` for `r = 5`,
- `θ = 1 + (r² + 1)/(r(r² - r + 1))` for every odd `r ≥ 5`,

and, assuming the abc conjecture, that no exponent above `r/(r-1)` occurs for `k = 2`. So under abc
the exponent for `k = 2` is exactly `r/(r-1)` for `r = 3`, `r = 5` and every even `r`. The main
question of Problem 367 (`r = 2`) stays open.

## Files

- `Challenge.lean`: the definitions and statements (imports only Mathlib). This is the file to read.
- `Solution.lean`: the same statements, proved.
- `Erdos367/`: the proof development.
- `comparator.json`, `formalization.yaml`: Palomar metadata.

The definitions and statements are copied from
[formal-conjectures](https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/ErdosProblems/367.lean),
with the abc conjecture written out as the Prop `ABC.abcConjecture`.

Proofs and Lean formalization assisted with Claude (Anthropic).

## Building

```bash
lake exe cache get
lake build
```

Apache 2.0, see `LICENSE`.
