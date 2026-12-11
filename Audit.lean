import ArgLean

/-!
Audit the transitive dependencies of every theorem in the ArgLean namespace,
including generated checkpoint proofs and theorems emitted by `cite`.
-/
open Lean in
run_cmd do
  let env ← getEnv
  let allowed := [``propext, ``Classical.choice, ``Quot.sound]
  let mut count : Nat := 0
  for (name, info) in env.constants do
    if (`ArgLean).isPrefixOf name && info.isTheorem then
      count := count + 1
      for ax in ← collectAxioms name do
        unless allowed.contains ax do
          throwError "{name} depends on unexpected axiom {ax}"
  if count == 0 then throwError "No theorems found"
  logInfo m!"Audited {count} theorems. Only Lean standard axioms allowed."

-- The linter must use the same identifier as the generated article.
#guard ArgLean.namedArticles "artículos 14 bis y 15" == #[ArgLean.a14_bis.id, ArgLean.a15.id]
