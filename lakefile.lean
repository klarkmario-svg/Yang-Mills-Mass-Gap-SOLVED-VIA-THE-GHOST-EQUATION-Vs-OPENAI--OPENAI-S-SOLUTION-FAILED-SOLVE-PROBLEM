import Lake
open Lake DSL

package «pzf_yangmills» where
  leanOptions := #[]

@[default_target]
lean_lib «PZF» where
  roots := #[`GhostRing, `PhiZero, `CaixeiroVelocity, `YangMills]
