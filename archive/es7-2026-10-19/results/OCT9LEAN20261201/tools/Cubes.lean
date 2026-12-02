import Oct9.Main
/-! The cube list of the theorem (`Oct9.cubes`), printed by Lean, to compare with the ids of `data/results.jsonl`. -/
#eval Oct9.cubes.map (fun q => s!"w{q.lo}_{q.hi}_r{q.r}")
