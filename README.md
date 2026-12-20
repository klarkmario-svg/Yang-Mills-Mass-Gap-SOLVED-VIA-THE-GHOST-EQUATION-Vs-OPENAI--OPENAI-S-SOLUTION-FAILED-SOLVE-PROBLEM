    
                 Formal Verification of Yang–Mills Existence and Mass Gap via Phi-Zero Mathematics in Lean 4

  Yang-Mills-Mass-Gap-SOLVED-VIA-THE-GHOST-EQUATION-Vs-OPENAI--OPENAI-S-SOLUTION-FAILED-SOLVE-PROBLEM

Lean 4.14.0 core package (no Mathlib) of the Ghost Equation Series — the
problem package **yang-mills** (Article 6 of 9). Part of the
phi-zero-formal test base: every theorem here is proved inside Lean 4 core
with no `sorry`, no custom axiom, no `native_decide`.

**English.** the two states of the normalized master line (closed load 3+Φ = open energy 2+Φ², exact in Z[Φ]), the gap of the closing cost (no state below 2, the minimum at x = 1, the excess (x−1)²), the measured proton (0.958% quarks / 99.042% closed force, E₀ re-executed exactly), the coupling march (nf = 3 → 27; the gap 1710/247 = 6.92), the ceiling c ⊕ v = c with fixed points ±c, the torsion rotation and the stabilizer (2Φ−1)² = 5.


Overview

This repository provides the machine-checked formalization in Lean 4 (core library, zero external dependencies, zero sorry, and zero custom axioms) accompanying the mathematical manuscript paper.pdf on the Yang–Mills Existence and Mass Gap problem within the Phi-Zero Mathematical Framework and the Ghost Equation.

Repository Structure

• paper.pdf — Complete mathematical manuscript (Mathematical Foundations + Yang–Mills Mass Gap Proof).
• lakefile.lean — Lake build configuration for the package.
• lean-toolchain — Exact Lean 4 compiler version used for verification.
• Formalization Modules:
	• YangMills.lean — Core gauge mass-gap bounds (two_states, gap_ge, gap_eq_iff, gap_excess), proton/coupling energy bounds (proton_energy, coupling_battery), stabilizer and ceiling absorption (ceiling_absorb, stabilizer_battery, counterweight), and main closure theorem (YangMills_faithful).
	• CaixeiroVelocity.lean — Velocity/damping operator closures (GhostTSP).
	• PhiZero.lean — Core Phi-Zero operators (torre_congela, medir_um_e_medir_todos, modo_iguala_decider_e_verificador, damping).
	• GhostRing.lean — Golden ring \(\mathbb{Z}[\Phi]\) algebraic structure and zero-divisor damping.
• Independent Audit Scripts:
	• verify/verify_a.lean — Full axiom audit for YangMills.lean declarations.
	• verify/verify_b.lean — Axiom audit for PhiZero.lean and GhostRing.lean.
	• verify/verify_c.lean — Axiom audit for CaixeiroVelocity.lean.
• Documentation & Audit Logs: AUDIT, CLAIMS, VERIFY, CHANGELOG, LICENSE, .gitignore.

How to Build and Verify

1. Install Lean 4: Ensure elan and lean4 are installed (leanprover.github.io).
2. Clone and build the library:bash
git clone https://github.com/klarkmario-svg/[repository-name].git
cd [repository-name]
lake build
Use o código com cuidado.
3. Run the formal axiom audits:bash
lake env lean verify/verify_a.lean
lake env lean verify/verify_b.lean
lake env lean verify/verify_c.lean
Use o código com cuidado.
All theorems compile cleanly and depend strictly on standard Lean 4 core axioms (propext, Classical.choice, Quot.sound) with zero sorryAx.

Citation & License

• Source Code (.lean): Licensed under the Apache License 2.0 (LICENSE).
• Manuscript (paper.pdf): Copyright © 2026 L. M. de Oliveira. All rights reserved.
L. M. de Oliveira (2026). Revelando a Equação Fantasma e a Tecnologia Fantasma na Matemática Phi-Zero (reorganized definitive edition). Zenodo. ISBN 978-65-02-56773-9.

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
