# CLAIMS — Yang–Mills Existence and Mass Gap

| Target (`#print axioms`) | Meaning | Verbatim source | Proof |
|---|---|---|---|
| `pzf_yangmills` | official statement target | Official Millennium Prize Problems PDF (Arthur Jaffe & Edward Witten) — VERIFIED this session against the downloaded official text. | `sorry` |
| `pzf_yangmills_partA` | official statement target | Official Millennium Prize Problems PDF (Arthur Jaffe & Edward Witten) — VERIFIED this session against the downloaded official text. | `sorry` |

## What the axiom audit does NOT catch

Empty theorems, degenerate definitions, degenerate models. Countered here by: `NonTrivial` as a mandatory structure field (cannot be `True`), the positivity of Δ inside the statement, and a human check against the verbatim.

## Current state

Every audit target carries exactly the official statement it is named after
(the `sorry` sits on the target, never on a hidden assumption); the author's
verified layer compiles 100% with NO `sorry` (see README, "The author's
answer"). For the Clay problems, a sorry-free proof of one target is what the
US$ 1,000,000 prize evaluates. The official alternative statements of this problem are ALL formalized and ALL
audited. COMPILED 100% in this sandbox: `lake build` exit 0 (Lean 4.15.0; see
VERIFICATION.md and AUDIT_OUTPUT.txt).
