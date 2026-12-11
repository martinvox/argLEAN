# What the evidence establishes

## Historical coverage

The [manifest](../data/MANIFEST.json) pins six raw files. The 1994 source is [InfoLEG, Ley 24.430](https://servicios.infoleg.gob.ar/infolegInternet/anexos/0-4999/804/norma.htm). The [official publication](https://www.argentina.gob.ar/normativa/nacional/ley-24430-804/texto) distinguishes the date of the convention from enactment of the publication law. Dates below are model checkpoints, not certified effective dates.

| Date | Entries | Edits from previous state | Input or construction |
| --- | ---: | ---: | --- |
| 1853-05-01 | 108 | — | Wikisource revision 1455120 |
| 1860-09-25 | 111 | 100 | Wikisource revision 1455117 |
| 1866-09-12 | 111 | 2 | Apply the two deletions in revision 1455132 to 1860. Preserve the surrounding 1860 wording. |
| 1898-03-15 | 111 | 2 | Substitute Arts. 37 and 87 from 1957. The [1898 reform](https://www.saij.gob.ar/docs-f/ediciones/libros/Constituciones_argentinas.pdf#page=198) identifies these articles. The exact transcription remains a reconstruction. |
| 1949-03-11 | 110 | 117 | Wikisource revision 1322275, including six distinct transitional clauses |
| 1956-04-27 | 111 | 117 | Reuse 1898 to represent the [proclamation](https://www3.hcdn.gob.ar/dependencias/secparl/dgral_info_parlamentaria/dip/estudios-investigaciones/series-estudios-investigaciones/estudios_investigaciones_elecciones_07_v1.pdf#page=62). Its qualifications and legal effects are outside the model. |
| 1957-10-24 | 112 | 110 | Wikisource revision 1554896 |
| 1994-08-22 | 148 | 148 | InfoLEG, normalized by provision |

Same-number comparisons track a slot. For example, Art. 36 describes Congress in 1957 and addresses constitutional continuity in 1994. A change in a slot may reflect renumbering, orthography, wiki markup or formatting. No claim of continuous coverage is made for periods between checkpoints, including the 1972 statute. Pre-1994 transcriptions need independent collation against primary editions.

## Trust boundaries

1. Python checks every raw file's size and SHA-256, decodes the sources, removes markup, separates provisions, drops section headings and signatures, and collapses whitespace. Some historical list markers remain. CI regenerates JSON and Lean and rejects drift. A matching hash establishes file identity against the manifest. It cannot establish transcription accuracy.
2. The generator uses one common-prefix/suffix splice per changed slot, aligned to UTF-8 boundaries, or a creation or omission. The Lean `law!` elaborator encodes string literals as base-256 numbers. Python parsing and the elaborator are outside the kernel proof.
3. For every history, `_ok` checks chronological replay to the final text and `_accounted` reconstructs its bytes from recorded ranges. `_snapshots` compares the replay at each of eight dates with literals taken from the normalized states independently of the splice calculation. A successful absence is `some none`, distinct from a failed replay. An erroneous source can still yield internally consistent proofs.
4. [Mutation.lean](../ArgLean/Mutation.lean) delays each edit by one day, one edit at a time. All 596 altered histories still pass both final checks. All 596 differ at a checkpoint. This test covers that specific mutation only.
5. [Audit.lean](../Audit.lean) checks each transitive axiom dependency for theorems in the ArgLean namespace against `propext`, `Quot.sound` and `Classical.choice`. The two approved `implemented_by` hooks help locate quotes and run the bill linter. Each successful `cite` emits a theorem checked at its byte offset.
6. [Site agreement](../tools/agree.mjs) compares the embedded data with a Lean runtime export for all eight dates. It also compares the browser calculation with 250 Lean evaluations near 40%, 45% and a ten-point lead. This is a runtime test.

## Reading the findings

| Subject | Checked in [Findings.lean](../ArgLean/Findings.lean) | Limits |
| --- | --- | --- |
| State of siege | Quotes from Arts. 23, 61, 75(29), 99(16). Arbitrarily many positive periods can exceed any fixed total. | No theorem authorizes repeated renewals. |
| Amendment threshold | Art. 30 lacks three specific strings. Arts. 75(22) and 86 supply explicit contrasts. Two or more absences strictly reduce a two-thirds threshold. With 71 or 72 members, both round to 48. | The arithmetic does not choose a legal interpretation or equate treaty hierarchy with constitutional amendment. |
| Emergency decrees | Arts. 99(3), 100(13) and 82 cover referrals, immediate consideration and express action. | The two-rejection model is an explicit assumption. Compare [Ley 26.122, original Arts. 22–25](https://www.argentina.gob.ar/normativa/nacional/ley-26122-118261/texto). Other routes to repeal, courts and practice are outside the model. |
| Transitional provisions | All 17 headings checked at offset zero, plus selected dates. | The former equality 13 + 1 + 3 = 17 established no expiry classification. A missed deadline cannot be inferred from its wording alone. |
| Historical changes | The numbered 14 bis is absent before the 1957 checkpoint. Art. 37 contains labor rights in 1949. Both 1866 deletions have before/after citations. | The proof does not decide the legal validity of a regime change. |
| Presidential election | The model tests a strict 45% threshold or an inclusive 40% floor with a strict ten-point lead. Theorems cover the two boundaries for arbitrary counts. | Inputs represent the leading and second tickets and the positive total of valid affirmative votes. These are model assumptions. |

## Comparison with chiLEAN

The [chiLEAN revision reviewed](https://github.com/maria-rcks/chiLEAN/tree/5199d14b962422229d26ba665be090b2738b2b94) reports 78 dated BCN versions, browser agreement tests and five types of mutation. Its README distinguishes verified quotations from legal readings. Argentina has a smaller, mixed-source corpus. This implementation adds checks of every intermediate state, a targeted date mutation and a browser comparison for the features actually present. It does not reproduce chiLEAN’s complete browser bill simulator or its broader mutation suite.
