# Erdős Problem 367: exponents for products of r-full parts

[Erdős Problem 367](https://www.erdosproblems.com/367) asks how large the product of the r-full
parts `B_r(m)` of `k` consecutive integers `m` can be. This project proves in Lean 4 with Mathlib
that for every `k ≥ 2` there are infinitely many `n` with `∏_{n ≤ m < n+k} B_r(m) ≥ n^(θ - ε)` for

- `θ = r/(r-1)` for every even `r`,
- `θ = 3/2` for `r = 3` and `θ = 5/4` for `r = 5`,
- `θ = 1 + (r² + 1)/(r(r² - r + 1))` for every odd `r ≥ 5`,

For `r = 2` this is the classical Pell construction. Under the abc conjecture no exponent above
`r/(r-1)` occurs for `k = 2` (de Weger and van de Woestijne; formalized in a separate entry), so the
bounds for even `r`, `r = 3` and `r = 5` are sharp under abc. The odd-`r` bound for `r ≥ 7` is
strictly below `r/(r-1)`. The
main question of Problem 367 (`r = 2`) stays open.

## Files

- `Challenge.lean`: the definition and statements (imports only Mathlib). This is the file to read.
- `Solution.lean`: the same statements, proved.
- `Erdos367/`: the proof development.
- `comparator.json`, `formalization.yaml`: Palomar metadata.

The definitions and statements are copied from
[formal-conjectures](https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/ErdosProblems/367.lean).

## Building

```bash
lake exe cache get
lake build
```

Apache 2.0, see `LICENSE`.
