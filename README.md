# argLEAN

**[Leer en español](README.es.md)**

A [Lean 4](https://lean-lang.org/) formalization of the **Constitución de la Nación Argentina**, replaying every constitutional reform from **1853 to 1994** byte-for-byte inside Lean's kernel.

Inspired by and adapted from [`maria-rcks/chiLEAN`](https://github.com/maria-rcks/chiLEAN) (`LeanCarta`) and `Leanvidhan`.

> **Disclaimer:** `argLEAN` models the *constitutional text*, not Corte Suprema de Justicia de la Nación (CSJN) jurisprudence or statutory practice. It is not an official edition and does not constitute legal advice.

---

## What is verified by Lean's kernel

- **Zero Mathlib, zero `sorry`, zero `native_decide`, zero custom axioms.** Every headline theorem is audited in [`Audit.lean`](Audit.lean) and depends only on Lean's standard axioms (`propext`, `Quot.sound`, or none at all).
- **Full 1853–1994 historical replay (`ArgLean/Const/`):**
  - **7 historical snapshots:** `1853` → `1860` → `1866` → `1898` → `1949` → `1956` *(de facto repeal restoring the pre-1949 text)* → `1957` → `1994` *(InfoLEG Ley 24.430)*.
  - **148 provisions:** `Preámbulo`, `Art. 1`–`Art. 129`, `Art. 14 bis`, and `Disposiciones Transitorias 1ª`–`17ª`.
  - **582 edits** across 6 generated modules, proved byte-for-byte via `decide +kernel` (`all_ok` and `all_accounted`).
- **SHA-256 corpus integrity:** Every raw source file in `data/raw/` is pinned in [`data/MANIFEST.json`](data/MANIFEST.json) with its SHA-256 hash, byte count, encoding, and provenance tier (`official` for 1994 InfoLEG Ley 24.430; `secondary_wikisource` for pre-1994 historical snapshots) and checked by [`tools/verify_manifest.py`](tools/verify_manifest.py).

## Kernel-checked findings (`ArgLean/Findings.lean`)

Every constitutional quote in [`ArgLean/Findings.lean`](ArgLean/Findings.lean) is checked verbatim against the replayed text at compile time via the `cite` command (see [`docs/INVARIANTS.md`](docs/INVARIANTS.md) for the full specification):

1. **Unbounded *Estado de Sitio* (`Art. 23`, `Art. 75 inc. 29`, `Art. 99 inc. 16`):** *Ataque exterior* says `"por un término limitado"` with no cap on renewals, and *conmoción interior* (`Art. 75 inc. 29`) omits even `"término limitado"`. `estado_de_sitio_unbounded` proves total duration exceeds any finite bound `B`.
2. **Art. 30 quorum ambiguity vs. Art. 75 inc. 22:** `Art. 30` requires two-thirds of `"sus miembros"` without specifying total vs. present members, whereas `Art. 75 inc. 22` explicitly specifies `"la totalidad de los miembros de cada Cámara"` (and lets Congress grant constitutional hierarchy to human rights treaties without a *Convención*). Concrete gaps proved in Lean: **48 vs. 25** votes in the Senate (72 seats, quorum 37) and **172 vs. 86** in Deputies (257 seats, quorum 129).
3. **DNU silent persistence (`Art. 99 inc. 3`):** Prohibits executive legislation *"bajo pena de nulidad absoluta e insanable"*, then carves out *Decretos de Necesidad y Urgencia* with 10-day committee deadlines and no constitutional sunset if Congress never votes (`dnu_survives_silence`, `dnu_survives_single_rejection`).
4. **Dead & unfulfilled 1994 *Disposiciones Transitorias* (`t1`–`t17`):** Proves the exact `13 + 1 + 3 = 17` split — 13 expired 1994–2001 transition clauses (including `t9`, written for the 1994 incumbent without naming him), 1 unfulfilled constitutional deadline (`t6`, federal *coparticipación* law due before the end of 1996), and 3 ongoing clauses (`t1`, `t2`, `t7`). Also catches the masculine `"Undécimo."` typo in the official InfoLEG 1994 text of `t11` (the other 16 are feminine).
5. **Continuity & the 1949–1956–1957 branch (`Art. 14 bis`, `Art. 36`):** Proves `Art. 14 bis` was absent in 1853 and 1949 (`a14_bis_absent_1853`, `a14_bis_absent_1949`) and entered the Constitution in **1957**, alongside `Art. 36`'s 1994 anti-rupture clause.

## Repository layout

```text
argLEAN/
├── ArgLean/
│   ├── Kernel/        # Base-256 text, AST, timeline replay, verbatim `cite`, search
│   ├── Lang/          # Bill/amendment DSL, lint, test, statute helpers
│   ├── Const/         # 6 generated modules (148 provisions, 582 edits)
│   ├── Const.lean     # `all_ok` and `all_accounted` kernel proofs
│   └── Findings.lean  # Kernel-checked quotes & formal theorems
├── Audit.lean         # `#print axioms` verification of headline theorems
├── data/
│   ├── MANIFEST.json  # SHA-256 hashes, encodings & provenance tiers
│   ├── raw/           # Raw source snapshots (InfoLEG + Wikisource)
│   └── parsed/        # Normalized JSON snapshots (1853–1994)
├── docs/INVARIANTS.md # Formal verification & provenance specification
├── tools/
│   ├── verify_manifest.py
│   ├── parse_corpus.py
│   ├── gen_lean.py
│   └── audit.sh
└── .github/workflows/ci.yml
```

## Quick start

Requires Python 3 and [`elan`](https://github.com/leanprover/elan) (which automatically installs Lean `v4.36.0` from [`lean-toolchain`](lean-toolchain)).

```bash
# 1. Verify raw corpus SHA-256 hashes
python3 tools/verify_manifest.py

# 2. (Optional) Regenerate ArgLean/Const/*.lean from data/parsed/*.json
python3 tools/gen_lean.py

# 3. Build and kernel-verify every provision and theorem
lake build

# 4. Run the mechanical audit (zero sorry/native_decide/custom axioms + Audit.lean)
bash tools/audit.sh
```

## License & attribution

Licensed under the **Apache License 2.0** — see [`LICENSE`](LICENSE) and [`NOTICE`](NOTICE).
The `Kernel/` and `Lang/` architecture is adapted from [`chiLEAN`](https://github.com/maria-rcks/chiLEAN) (`LeanCarta`) and `Leanvidhan`.
