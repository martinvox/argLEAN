import ArgLean

/-!
# Axiom audit for `ArgLean`

Run via `lake env lean Audit.lean` (checked by `tools/audit.sh`).
Every headline theorem must depend only on Lean's standard axioms
(`propext`, `Classical.choice`, `Quot.sound`, or none at all).
-/

#print axioms ArgLean.all_ok
#print axioms ArgLean.all_accounted
#print axioms ArgLean.Findings.estado_de_sitio_unbounded
#print axioms ArgLean.Findings.present_quorum_strictly_lower
#print axioms ArgLean.Findings.senate_art30_gap
#print axioms ArgLean.Findings.deputies_art30_gap
#print axioms ArgLean.Findings.dnu_survives_silence
#print axioms ArgLean.Findings.dnu_survives_single_rejection
#print axioms ArgLean.Findings.transitorias_partition
#print axioms ArgLean.Findings.a14_bis_absent_1853
#print axioms ArgLean.Findings.a14_bis_absent_1949
#print axioms ArgLean.Findings.art36_anti_rupture
#print axioms ArgLean.Findings.dt6_coparticipacion_1996
#print axioms ArgLean.Findings.dt11_masculine_typo
