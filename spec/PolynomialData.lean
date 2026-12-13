import Mathlib.Data.Real.Basic
import Lean.Elab.Term

open Lean Elab Term

syntax "polynomialData%[" term,* "]" str : term

private partial def balancedApply (op : Expr) (items : Array Expr) : Expr := Id.run do
  if items.size == 1 then return items[0]!
  let middle := items.size / 2
  return op.beta #[(balancedApply op items[:middle].toArray),
    (balancedApply op items[middle:].toArray)]

elab_rules : term
  | `(polynomialData%[$xs,*] $data:str) => do
    let real ← elabType (← `(ℝ))
    let vars ← xs.getElems.mapM (fun x => elabTerm x (some real))
    let cast ← elabTerm (← `(fun n : Nat => (n : ℝ))) none
    let neg ← elabTerm (← `(fun x : ℝ => -x)) none
    let add ← elabTerm (← `(fun x y : ℝ => x + y)) none
    let mul ← elabTerm (← `(fun x y : ℝ => x * y)) none
    let div ← elabTerm (← `(fun x y : ℝ => x / y)) none
    let pow ← elabTerm (← `(fun (x : ℝ) (k : Nat) => x ^ k)) none
    let fields := data.getString.splitOn "|"
    unless fields.length == 2 do throwError "Malformed polynomial data"
    let some denominator := fields[0]!.toNat? | throwError "Invalid denominator"
    if denominator == 0 then throwError "Zero denominator"
    let mut terms := #[]
    for entry in fields[1]!.splitOn ";" do
      let pieces := entry.splitOn ","
      let some coefficient := pieces[0]!.toInt? | throwError "Invalid coefficient"
      let mut factors := #[cast.beta #[mkNatLit coefficient.natAbs]]
      for factor in pieces.drop 1 do
        let powers := factor.splitOn ":"
        unless powers.length == 2 do throwError "Invalid monomial factor"
        let some index := powers[0]!.toNat? | throwError "Invalid variable index"
        let some exponent := powers[1]!.toNat? | throwError "Invalid exponent"
        unless index < vars.size do throwError "Variable index out of bounds"
        factors := factors.push (if exponent == 1 then vars[index]!
          else pow.beta #[vars[index]!, mkNatLit exponent])
      let term := balancedApply mul factors
      terms := terms.push (if coefficient < 0 then neg.beta #[term] else term)
    if terms.isEmpty then throwError "Empty polynomial data"
    return div.beta #[(balancedApply add terms), (cast.beta #[mkNatLit denominator])]
