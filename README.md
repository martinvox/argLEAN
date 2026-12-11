# argLEAN

[Leer en español](README.es.md) · [Sources, assumptions and tests](docs/INVARIANTS.md)

**The Argentine Constitution in Lean 4, 1853–1994.** Explore eight selected historical states, search the Spanish text, compare provisions and try the first-round election thresholds. The 1994 edition contains 148 entries covering the Preamble, Articles 1–129, Article 14 bis and 17 transitional provisions.

Adapted from [chiLEAN](https://github.com/maria-rcks/chiLEAN) and [Leanvidhan](https://github.com/Kuberwastaken/leanvidhan). This is an unofficial research edition. It does not provide legal advice.

## What we found

- **Workers’ rights predate Article 14 bis.** The numbered provision first appears in the 1957 state. Article 37 in the 1949 transcription already recognizes the right to work.
- **The ten-point boundary matters.** At exactly 45% of valid affirmative votes, the runner-up must be below 35% to satisfy the modeled first-round rule. At exactly 40%, the runner-up must be below 30%. See [Articles 97–98](https://www.argentina.gob.ar/normativa/nacional/ley-24430-804/texto) and the calculator under *Hallazgos*.
- **Two export-duty cutoffs.** The reconstruction applies both 1866 deletions, in Articles 4 and 67(1).
- **Voting thresholds.** Article 30 refers to members, Article 75(22) specifies total membership of each chamber, and Article 86 specifies members present. Lean checks the wording and rounded thresholds. The legal reading remains open.
- **Transitional provisions.** Lean checks all 17 initial labels, including *Undécimo.*, and the 1996 deadline in DT 6. Later compliance and continuing legal effect require other evidence.
- **Emergency powers and decrees.** These models assume repeatable periods or rejection by both chambers. Article 82 excludes tacit approval. The assumptions cannot be inferred from the arithmetic.

## What the checks cover

Seven normalized files yield eight timeline states. The 1866 and 1898 texts are reconstructions. The modeled 1956 restoration reuses 1898. The project does not cover every historical change.

The kernel checks **154 histories at all eight dates**, including absences. Six histories cover transitional provisions specific to 1949. The **596 edits** include changes in spelling, formatting and numbering. Equality is over normalized UTF-8 bytes. Python separately checks the six raw input hashes.

[Kernel mutation test](ArgLean/Mutation.lean) · [Findings](ArgLean/Findings.lean) · [Axiom audit](Audit.lean)

## Run locally

With Python 3.9+, run `python3 site/build.py` and open `site/dist/index.html`. The reader works offline and uses Argentine Spanish.

For full verification install [elan](https://github.com/leanprover/elan) and Node.js 18+. The project pins Lean 4.36.0.

```bash
python3 tools/verify_manifest.py
python3 -m unittest discover -s tools
python3 tools/parse_corpus.py
python3 tools/gen_lean.py
lake build
bash tools/audit.sh
python3 site/build.py
node tools/agree.mjs
```

The last step compares every site state with Lean and tests 250 election cases. No Mathlib, `sorry`, `native_decide` or custom axioms.

Code and proofs under [Apache 2.0](LICENSE). See [NOTICE](NOTICE) for attributions and font licenses.
