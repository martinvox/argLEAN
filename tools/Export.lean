import ArgLean

open ArgLean Lean

/-- Runtime cross-check data for the standalone site. Kernel proofs live in ArgLean. -/
def main : IO Unit := do
  let days := [commencement, reform1860, reform1866, reform1898, reform1949,
               repeal1956, reform1957, edition]
  for day in days do
    let rows := constitution.filterMap fun a => (a.on day).map fun t => (a.id, t.words)
    IO.println <| (Json.mkObj [("day", toJson day), ("rows", toJson rows)]).compress
  IO.println <| (toJson (constitution.map (·.edits.length)).sum).compress
  for total in [99, 100, 101, 10000, 10001] do
    for pct in [40, 45] do
      for i in [0:5] do
        let a := total * pct / 100 + i - 2
        for j in [0:5] do
          let b := a - total / 10 + j - 2
          IO.println <| (Json.arr #[toJson a, toJson b, toJson total, toJson (Findings.firstRound a b total)]).compress
