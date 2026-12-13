import Main
import Lean.Util.CollectAxioms

open Lean in
run_cmd do
  let allowed := #[``propext, ``Classical.choice, ``Quot.sound]
  for decl in #[``certificate_identity, ``phi_matrix_bridge, ``theorem_1_2_quantitative_stability_for_DH5,
      ``theorem_1_1_dittert_conjecture_dimension_five] do
    let axioms ← Lean.collectAxioms decl
    for ax in axioms do
      unless allowed.contains ax do
        throwError "Unexpected axiom {ax} in {decl}"
