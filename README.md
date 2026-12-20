# pzf_yangmills — Yang–Mills and the Mass Gap

Lean 4.14.0 core package (no Mathlib) of the Ghost Equation Series — the
problem package **yang-mills** (Article 6 of 9). Part of the
phi-zero-formal test base: every theorem here is proved inside Lean 4 core
with no `sorry`, no custom axiom, no `native_decide`.

**English.** the two states of the normalized master line (closed load 3+Φ = open energy 2+Φ², exact in Z[Φ]), the gap of the closing cost (no state below 2, the minimum at x = 1, the excess (x−1)²), the measured proton (0.958% quarks / 99.042% closed force, E₀ re-executed exactly), the coupling march (nf = 3 → 27; the gap 1710/247 = 6.92), the ceiling c ⊕ v = c with fixed points ±c, the torsion rotation and the stabilizer (2Φ−1)² = 5.

**Português.** os dois estados da linha mestra normalizada (carga fechada 3+Φ = energia aberta 2+Φ², exato em Z[Φ]), o gap do custo de fechamento (nenhum estado abaixo de 2, o mínimo em x = 1, o excesso (x−1)²), o próton medido (0,958% quarks / 99,042% força fechada, E₀ re-executado exatamente), a marcha do acoplamento (nf = 3 → 27; o gap 1710/247 = 6,92), o teto c ⊕ v = c com pontos fixos ±c, a torção e o estabilizador (2Φ−1)² = 5.

## Modules (4)

- `GhostRing`
- `PhiZero`
- `CaixeiroVelocity`
- `YangMills`

## What this package claims (full table in CLAIMS.md)

| File | Claim | Statute |
|---|---|---|
| `YangMills.lean` | `two_states` — closed load = open energy, exact in Z[Φ] | verified |
| `YangMills.lean` | the gap: x² + 1 ≥ 2x, equality iff x = 1, excess (x−1)² | verified |
| `YangMills.lean` | the proton split 0.958% / 99.042% and E₀ = 1.5033×10⁻¹⁰ J | verified (scaled) |
| `YangMills.lean` | the coupling march structure: nf = 3 → 27; ∆/Λ = 6.92 | verified (bounds) |
| `YangMills.lean` | the ceiling: c ⊕ v = c; fixed points exactly ±c | verified |
| `YangMills.lean` | the torsion: the rational rotation preserves the norm | verified |
| `YangMills.lean` | the stabilizer: S(2) = Φ, S(3) = √5, (2Φ−1)² = 5 | verified |
| `YangMills.lean` | the equalization 'algebraic gap = Yang–Mills mass gap' | author's structural reading |
| `YangMills.lean` | the formal Clay problem (existence + the spectral gap on R⁴) | open in the statute |
| `YangMills.lean` | αs at the four scales, the bridge ratio, the waterfall multiplier | registered (float) |

## Test it

```bash
./run_verify.sh
```

Seven checks, one verdict, exit 0 only if everything passes — release
integrity (MANIFEST.sha256, tamper-evident), fresh build with **no
"declaration uses sorry/admit" warning**, source guard, axiom audit
(31 axiom-free / 21 standard-only), the 0 compiled
batteries diffed byte-for-byte, the harnesses re-checking 22
axiom footprints, and a sha256 before/after proving the test does not
alter the package. Logs: `PHI_SAVE_DIR=<dir> ./run_verify.sh`.
Test only in a fresh folder containing exactly this zip's files.

Statute: the verified/declared/registered reading of every item is in
CLAIMS.md; the classical problem stays open in the statute — this package
delivers the executable face of the author's registered theory.
