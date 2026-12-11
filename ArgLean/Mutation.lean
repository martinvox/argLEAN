import ArgLean.Const

/-!
Delay each edit by one day in isolation. An endpoint-only proof accepts these
mutants, even for a provision introduced in 1949 and removed again in 1956.
The eight dated checkpoints should distinguish every one from its original.
-/
namespace ArgLean.Mutation

def delay (a : Article) (i : Nat) : Article :=
  { a with edits := a.edits.modify i (fun e => { e with day := e.day + 1 }) }

def detected (a : Article) : Bool :=
  (List.range a.edits.length).all fun i =>
    let changed := delay a i
    changed.ok && changed.accounted && decide (a.snapshots ≠ changed.snapshots)

theorem mutation_count : (constitution.map (·.edits.length)).sum = 596 := by
  decide +kernel

set_option maxHeartbeats 4000000 in
theorem all_delays_detected : constitution.all detected = true := by
  decide +kernel

end ArgLean.Mutation
