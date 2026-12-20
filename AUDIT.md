# AUDIT — pzf_yangmills (fresh build, this folder, Lean 4.14.0 core)

- modules built: 4 — Build completed successfully
- axiom audit: **31 declarations axiom-free / 21 standard-only**
  (`[propext, Classical.choice, Quot.sound]`) — zero `sorryAx`
- compiled batteries: 0 (diffed byte-for-byte by run_verify.sh)
- harness footprints: 14 axiom-free / 8 standard-only
  (22 re-checked declarations across 3 clusters)
- release integrity: MANIFEST.sha256 over all theory/test files
- source guard: no `sorry`, no `admit`, no own `axiom`, no `native_decide`

## Verbatim axiom listing (the fresh build log)

```
info: ././././PhiZero.lean:117:0: 'torre_congela' does not depend on any axioms
info: ././././PhiZero.lean:118:0: 'medir_um_e_medir_todos' does not depend on any axioms
info: ././././PhiZero.lean:119:0: 'modo_iguala_decider_e_verificador' does not depend on any axioms
info: ././././PhiZero.lean:120:0: 'damping' depends on axioms: [propext, Quot.sound]
info: ././././CaixeiroVelocity.lean:204:0: 'GhostTSP.amortecimento' depends on axioms: [propext]
info: ././././CaixeiroVelocity.lean:205:0: 'GhostTSP.damping_bateria' does not depend on any axioms
info: ././././CaixeiroVelocity.lean:206:0: 'GhostTSP.promocao_bateria' does not depend on any axioms
info: ././././CaixeiroVelocity.lean:207:0: 'GhostTSP.colapso_bateria' does not depend on any axioms
info: ././././CaixeiroVelocity.lean:208:0: 'GhostTSP.colapso_3' does not depend on any axioms
info: ././././CaixeiroVelocity.lean:209:0: 'GhostTSP.delta_pair' does not depend on any axioms
info: ././././CaixeiroVelocity.lean:210:0: 'GhostTSP.intersticial_bateria' does not depend on any axioms
info: ././././CaixeiroVelocity.lean:211:0: 'GhostTSP.soma61' does not depend on any axioms
info: ././././CaixeiroVelocity.lean:212:0: 'GhostTSP.rotas_quadrado' does not depend on any axioms
info: ././././CaixeiroVelocity.lean:213:0: 'GhostTSP.counts_5' does not depend on any axioms
info: ././././CaixeiroVelocity.lean:214:0: 'GhostTSP.counts_10' does not depend on any axioms
info: ././././CaixeiroVelocity.lean:215:0: 'GhostTSP.counts_20' does not depend on any axioms
info: ././././CaixeiroVelocity.lean:216:0: 'GhostTSP.counts_50' does not depend on any axioms
info: ././././CaixeiroVelocity.lean:217:0: 'GhostTSP.counts_100' does not depend on any axioms
info: ././././GhostRing.lean:435:0: 'ghost_open' depends on axioms: [propext, Classical.choice, Quot.sound]
info: ././././GhostRing.lean:436:0: 'sq_eq_five_mul_self' depends on axioms: [propext, Quot.sound]
info: ././././GhostRing.lean:437:0: 'mul_eq_zero' depends on axioms: [propext]
info: ././././GhostRing.lean:438:0: 'phi_pow' depends on axioms: [propext, Quot.sound]
info: ././././GhostRing.lean:439:0: 'golden_damping_pair' depends on axioms: [propext, Quot.sound]
info: ././././GhostRing.lean:440:0: 'twelve_products' does not depend on any axioms
info: ././././GhostRing.lean:441:0: 'quad_factor' depends on axioms: [propext, Classical.choice, Quot.sound]
info: ././././GhostRing.lean:442:0: 'quad_roots' depends on axioms: [propext, Quot.sound]
info: ././././GhostRing.lean:443:0: 'unique_positive' depends on axioms: [propext]
info: ././././YangMills.lean:268:0: 'two_states' does not depend on any axioms
info: ././././YangMills.lean:269:0: 'closing_denominator' does not depend on any axioms
info: ././././YangMills.lean:270:0: 'delta_pair' does not depend on any axioms
info: ././././YangMills.lean:271:0: 'nstar_sq' does not depend on any axioms
info: ././././YangMills.lean:272:0: 'gap_ge' depends on axioms: [propext, Quot.sound]
info: ././././YangMills.lean:273:0: 'gap_eq_iff' depends on axioms: [propext, Quot.sound]
info: ././././YangMills.lean:274:0: 'gap_excess' depends on axioms: [propext, Quot.sound]
info: ././././YangMills.lean:275:0: 'gap_excess_battery' does not depend on any axioms
info: ././././YangMills.lean:276:0: 'proton_battery' does not depend on any axioms
info: ././././YangMills.lean:277:0: 'proton_energy' does not depend on any axioms
info: ././././YangMills.lean:278:0: 'coupling_battery' does not depend on any axioms
info: ././././YangMills.lean:279:0: 'vphase_pair' does not depend on any axioms
info: ././././YangMills.lean:280:0: 'sq_add' depends on axioms: [propext, Quot.sound]
info: ././././YangMills.lean:281:0: 'sq_sub' depends on axioms: [propext, Quot.sound]
info: ././././YangMills.lean:282:0: 'sq_diff' depends on axioms: [propext, Quot.sound]
info: ././././YangMills.lean:283:0: 'sub_flow' depends on axioms: [propext, Quot.sound]
info: ././././YangMills.lean:284:0: 'fixed_points' depends on axioms: [propext, Quot.sound]
info: ././././YangMills.lean:285:0: 'ceiling_absorb' depends on axioms: [propext, Quot.sound]
info: ././././YangMills.lean:286:0: 'ceiling_approach' depends on axioms: [propext, Quot.sound]
info: ././././YangMills.lean:287:0: 'ceiling_battery' does not depend on any axioms
info: ././././YangMills.lean:288:0: 'rot_norm' depends on axioms: [propext, Quot.sound]
info: ././././YangMills.lean:289:0: 'rot_battery' does not depend on any axioms
info: ././././YangMills.lean:290:0: 'stabilizer_battery' does not depend on any axioms
info: ././././YangMills.lean:291:0: 'counterweight' does not depend on any axioms
info: ././././YangMills.lean:292:0: 'YangMills_faithful' does not depend on any axioms
```

## Compiled batteries (registered results)


