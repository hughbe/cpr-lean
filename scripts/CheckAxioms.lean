/-
Checks that every declaration in the `CPR` namespace depends only on Lean's
three standard axioms (`propext`, `Classical.choice`, `Quot.sound`).

This catches `sorry` (`sorryAx`), `native_decide` (`Lean.ofReduceBool`) and any
added `axiom`. Run after `lake build`:

    lake env lean scripts/CheckAxioms.lean

It exits with an error, listing the offending declarations, if any are found.
-/
import Lean
import CPR

open Lean Elab Command

elab "#check_cpr_axioms" : command => do
  let env ← getEnv
  let allowed : List Name := [``propext, ``Classical.choice, ``Quot.sound]
  let mut bad : Array (Name × Name) := #[]
  let mut checked : Nat := 0
  for (nm, _) in env.constants.toList do
    if (`CPR).isPrefixOf nm && !nm.isInternal then
      checked := checked + 1
      for ax in ← liftCoreM (collectAxioms nm) do
        unless allowed.contains ax do
          bad := bad.push (nm, ax)
  if checked == 0 then
    throwError "no CPR declarations found: is the library built?"
  unless bad.isEmpty do
    let lines := bad.toList.take 50 |>.map fun (d, a) => m!"\n  {d} uses {a}"
    throwError m!"{bad.size} non-standard axiom use(s) in CPR:{MessageData.joinSep lines ""}"
  logInfo m!"OK: {checked} CPR declarations use only propext, Classical.choice and Quot.sound."

#check_cpr_axioms
