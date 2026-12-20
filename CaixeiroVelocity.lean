/-!
# CaixeiroVelocity.lean — Solutions #1 and #2, captured exactly (pure core)

Exact capture, in plain Lean 4 (no external libraries — zero extra axioms),
of the two solutions of the paper "The Phantom Equation in the Traveling
Salesman Problem and the P versus NP Question" (revised and expanded
version), on top of the golden form `(a, b) = a·Φ + b` over `Int`, with
`Φ² = Φ + 1` built into the multiplication.

- **Solution #2 — the equality of the terms**: the golden damping
  `Φⁿ = Fₙ·Φ + Fₙ₋₁` — here a *general theorem*, `∀ n`, by induction — and
  the paper's promotion instances `Σ_{k=1..n} Φᵏ = (F_(n+2)−1)·Φ + (F_(n+1)−1)`
  for n = 5, 10, 20 (including the correction note: 143·Φ + 88 is n = 10;
  for n = 20 the closing is 17710·Φ + 10945).

- **Solution #1 — the calculation speed**: the binomial collapse battery
  `Σ_{k=0..n} C(n,k)·Φᵏ = Φ²ⁿ` for n = 1..6 — the exponential combinatorial
  mass of routes closing in the two-number golden linear form (n = 3
  explicit: `1 + 3Φ + 3Φ² + Φ³ = 8Φ + 5`); the exact operational counts
  `rotas = (n−1)!/2`, `força bruta = n!`, `Held-Karp = n²·2ⁿ` for
  n = 5, 10, 20, 50, 100; the square's route count `(4−1)!/2 = 3`; the
  exact discriminant pair `Δ = 8² − 4·(2+Φ) = 56 − 4Φ`; the interstitial
  identities `Φ⁻¹ = Φ − 1`, `Φ⁻¹ + Φ⁻² = 1`, `Φ² + Φ⁻² = 3` (the N = 3
  recalibration), and the exact partial sum `Σ_{n=2..61} Φ⁻ⁿ = 1 − Φ⁻⁶⁰`
  (the registered float `0.999999999999243` is exactly `1 − Φ⁻⁶⁰` rounded).

Statutes, kept visible:
- everything below is **verified** (theorems and `decide` batteries,
  zero `sorry`, only the standard axioms — the audit shows the footprint);
- the real-number layer of Solution #1 — the golden quadratic closing
  `x* = (8+√Δ)/(2(2+Φ))` with the sentence `S(x*) = 8` (FECHA EXATAMENTE),
  the refusal `S(x_sub) = 4+4·√2 ≠ 8` (RECUSADO), the conservation
  `|z|² = 1/(2+Φ)` in the complex regime, and the route lengths
  `8` against `4+4·√2` — lives in the paper's test suite
  `verificar_caixeiro.py`, re-executed fresh: every value reproduces the
  transcribed Appendix C exactly (digit by digit). The Newton speed study
  (5 iterations against the 1-step algebraic jump) is that suite's
  **registered** float layer; the exact shadow of its target — the golden
  quadratic and its discriminant — is captured here as the theorem
  `delta_pair` below.
-/

namespace GhostTSP

/-! ## The golden form over Int: `(a, b)` represents `a·Φ + b`, `Φ² = Φ + 1` -/

/-- Golden multiplication: `(aΦ+b)(cΦ+d) = (ac+ad+bc)·Φ + (ac+bd)`. -/
def gpMul : Int × Int → Int × Int → Int × Int
  | (a, b), (c, d) => (a * c + a * d + b * c, a * c + b * d)

/-- Golden addition (componentwise). -/
def gpAdd : Int × Int → Int × Int → Int × Int
  | (a, b), (c, d) => (a + c, b + d)

/-- Scalar multiplication by an integer. -/
def gpScale (s : Int) : Int × Int → Int × Int
  | (a, b) => (s * a, s * b)

/-- Golden powers: `gpPow n = Φⁿ` in the golden form. -/
def gpPow : Nat → Int × Int
  | 0 => (0, 1)
  | n + 1 => gpMul (gpPow n) (1, 0)

/-- Fibonacci over Int: `F₀ = 0, F₁ = 1, Fₙ₊₂ = Fₙ₊₁ + Fₙ`. -/
def fibZ : Nat → Int
  | 0 => 0
  | 1 => 1
  | n + 2 => fibZ (n + 1) + fibZ n

/-- Factorial (core definition): `fact 0 = 1`, `fact (n+1) = (n+1)·fact n`. -/
def fact : Nat → Nat
  | 0 => 1
  | n + 1 => (n + 1) * fact n

/-- **Golden damping — the general theorem** (Solução #2):
`Φⁿ⁺¹ = Fₙ₊₁·Φ + Fₙ` for every `n`. -/
theorem amortecimento : ∀ n : Nat, gpPow (n + 1) = (fibZ (n + 1), fibZ n) := by
  intro n
  induction n with
  | zero => decide
  | succ m ih =>
    rw [gpPow, ih]
    show (fibZ (m + 1) * 1 + fibZ (m + 1) * 0 + fibZ m * 1,
          fibZ (m + 1) * 1 + fibZ m * 0)
        = (fibZ (m + 1) + fibZ m, fibZ (m + 1))
    simp

/-- Sum of the golden powers `Σ_{k=1..n} Φᵏ` in the golden form. -/
def gpSum1 (n : Nat) : Int × Int :=
  (List.range n).foldl (fun acc k => gpAdd acc (gpPow (k + 1))) (0, 0)

/-- Inverse golden powers: `gpPowInv n = Φ⁻ⁿ` in the golden form
(`Φ⁻¹ = Φ − 1`). -/
def gpPowInv : Nat → Int × Int
  | 0 => (0, 1)
  | n + 1 => gpMul (gpPowInv n) (1, -1)

/-- Sum of the inverse golden powers `Σ_{k=2..N+1} Φ⁻ᵏ` (with `Φ⁻¹ = Φ − 1`). -/
def gpSumInv (N : Nat) : Int × Int :=
  (List.range N).foldl (fun acc k => gpAdd acc (gpPowInv (k + 2))) (0, 0)

/-! ## Solution #2 — the equality of the terms -/

/-- The damping battery of the paper, n = 1..12, exactly:
`Φⁿ = Fₙ·Φ + Fₙ₋₁` (`Φ² = Φ+1`; `Φ³ = 2Φ+1`; ...; `Φ¹² = 144Φ+89`). -/
theorem damping_bateria :
    (gpPow 1 = (1, 0)) ∧ (gpPow 2 = (1, 1)) ∧ (gpPow 3 = (2, 1)) ∧
    (gpPow 4 = (3, 2)) ∧ (gpPow 5 = (5, 3)) ∧ (gpPow 6 = (8, 5)) ∧
    (gpPow 7 = (13, 8)) ∧ (gpPow 8 = (21, 13)) ∧ (gpPow 9 = (34, 21)) ∧
    (gpPow 10 = (55, 34)) ∧ (gpPow 11 = (89, 55)) ∧ (gpPow 12 = (144, 89)) := by
  decide

/-- The promotion instances (Solução #2), exactly:
`Σ_{k=1..5} Φᵏ = 12Φ+7`; `Σ_{k=1..10} Φᵏ = 143Φ+88` (the correction note);
`Σ_{k=1..20} Φᵏ = 17710Φ+10945`. -/
theorem promocao_bateria :
    (gpSum1 5 = (12, 7)) ∧ (gpSum1 10 = (143, 88)) ∧
    (gpSum1 20 = (17710, 10945)) := by
  decide

/-! ## Solution #1 — the calculation speed -/

/-- The binomial collapse battery (Solução #1), exactly, n = 1..6:
`Σ_{k=0..n} C(n,k)·Φᵏ = Φ²ⁿ` — the combinatorial mass of routes closing
in the two-number golden form. -/
theorem colapso_bateria :
    (gpAdd (0, 1) (1, 0) = gpPow 2) ∧
    (gpAdd (gpAdd (0, 1) (gpScale 2 (1, 0))) (1, 1) = gpPow 4) ∧
    (gpAdd (gpAdd (gpAdd (0, 1) (gpScale 3 (1, 0))) (gpScale 3 (1, 1))) (2, 1)
      = gpPow 6) ∧
    (gpAdd (gpAdd (gpAdd (gpAdd (0, 1) (gpScale 4 (1, 0))) (gpScale 6 (1, 1)))
      (gpScale 4 (2, 1))) (3, 2) = gpPow 8) ∧
    (gpAdd (gpAdd (gpAdd (gpAdd (gpAdd (0, 1) (gpScale 5 (1, 0)))
      (gpScale 10 (1, 1))) (gpScale 10 (2, 1))) (gpScale 5 (3, 2))) (5, 3)
      = gpPow 10) ∧
    (gpAdd (gpAdd (gpAdd (gpAdd (gpAdd (gpAdd (0, 1) (gpScale 6 (1, 0)))
      (gpScale 15 (1, 1))) (gpScale 20 (2, 1))) (gpScale 15 (3, 2)))
      (gpScale 6 (5, 3))) (8, 5) = gpPow 12) := by
  decide

/-- The n = 3 explicit collapse of the paper:
`1 + 3Φ + 3Φ² + Φ³ = 8Φ + 5 = Φ⁶`. -/
theorem colapso_3 : gpAdd (gpAdd (gpAdd (0, 1) (gpScale 3 (1, 0)))
    (gpScale 3 (1, 1))) (2, 1) = (8, 5) := by decide

/-- The exact discriminant pair of the golden quadratic of the square:
`Δ = 8² − 4·(2+Φ) = 56 − 4Φ` (positive as a real; the float layer gives
`49.527864045000420`). -/
theorem delta_pair :
    gpAdd (0, 64) (gpScale (-4) (gpAdd (0, 2) (1, 0))) = (-4, 56) := by decide

/-- The interstitial identities, exactly: `Φ⁻¹ = Φ−1`, `Φ⁻¹ + Φ⁻² = 1`,
and the N = 3 recalibration `Φ² + Φ⁻² = 3`. -/
theorem intersticial_bateria :
    (gpMul (1, 0) (1, -1) = (0, 1)) ∧
    (gpAdd (1, -1) (-1, 2) = (0, 1)) ∧
    (gpAdd (1, 1) (-1, 2) = (0, 3)) := by
  decide

/-- The exact partial sum behind the registered float `0.999999999999243`:
`Σ_{k=2..61} Φ⁻ᵏ = 1 − Φ⁻⁶⁰`. -/
theorem soma61 : gpSumInv 60 = gpAdd (0, 1) (gpScale (-1) (gpPowInv 60)) := by
  decide

/-! ## The exact operational counts (Tabela de contagens) -/

/-- The square: 3 distinct routes = `(4−1)!/2`. -/
theorem rotas_quadrado : fact 3 / 2 = 3 := by decide

/-- Exact counts for n = 5: 12 routes, 120 brute, 800 Held-Karp. -/
theorem counts_5 :
    (fact 4 / 2 = 12) ∧ (fact 5 = 120)
      ∧ (5 ^ 2 * 2 ^ 5 = 800) := by decide

/-- Exact counts for n = 10: 181440 routes, 3628800 brute, 102400 Held-Karp. -/
theorem counts_10 :
    (fact 9 / 2 = 181440) ∧ (fact 10 = 3628800)
      ∧ (10 ^ 2 * 2 ^ 10 = 102400) := by decide

/-- Exact counts for n = 20. -/
theorem counts_20 :
    (fact 19 / 2 = 60822550204416000)
      ∧ (fact 20 = 2432902008176640000)
      ∧ (20 ^ 2 * 2 ^ 20 = 419430400) := by decide

/-- Exact counts for n = 50. -/
theorem counts_50 :
    (fact 49 / 2
      = 304140932017133780436126081660647688443776415689605120000000000)
      ∧ (fact 50
      = 30414093201713378043612608166064768844377641568960512000000000000)
      ∧ (50 ^ 2 * 2 ^ 50 = 2814749767106560000) := by decide

/-- Exact counts for n = 100. -/
theorem counts_100 :
    (fact 99 / 2
      = 466631077219720763408496194281333502453579841321908107342964819476087999966149578044707319880782591431268489604136118791255926054584320000000000000000000000)
      ∧ (fact 100
      = 93326215443944152681699238856266700490715968264381621468592963895217599993229915608941463976156518286253697920827223758251185210916864000000000000000000000000)
      ∧ (100 ^ 2 * 2 ^ 100 = 12676506002282294014967032053760000) := by decide

end GhostTSP

#print axioms GhostTSP.amortecimento
#print axioms GhostTSP.damping_bateria
#print axioms GhostTSP.promocao_bateria
#print axioms GhostTSP.colapso_bateria
#print axioms GhostTSP.colapso_3
#print axioms GhostTSP.delta_pair
#print axioms GhostTSP.intersticial_bateria
#print axioms GhostTSP.soma61
#print axioms GhostTSP.rotas_quadrado
#print axioms GhostTSP.counts_5
#print axioms GhostTSP.counts_10
#print axioms GhostTSP.counts_20
#print axioms GhostTSP.counts_50
#print axioms GhostTSP.counts_100
