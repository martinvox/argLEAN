# Constitutional Invariants, Dead Law & Governance Specification (`argLEAN`)

This document catalogs the priority formal-verification targets for the Constitución Nacional de la República Argentina (1994 consolidated text, InfoLEG Ley 24.430, SHA-256 `b9d72e39fce3248bb5d098db54e98dc46be738b7464ab2752c02908f0a577fd8`), with exact substrings verified against `data/parsed/1994.json` so they can be dropped directly into Lean 4 `cite` proofs and `ArgLean/Cases/*.lean` models.

> **Scope & disclaimer:** This models the *constitutional text*, not Corte Suprema de Justicia de la Nación (CSJN) jurisprudence or statutory practice (e.g., Ley 26.122 on DNUs). It is not an official edition and not legal advice.

---

## 1. Provenance & Integrity Rules

1. **Two-tier provenance in `data/MANIFEST.json`:**
   - `"tier": "official"` — `1994_infoleg` (`servicios.infoleg.gob.ar`, Ley 24.430, raw encoding `iso-8859-1` decoded deterministically to UTF-8).
   - `"tier": "secondary_wikisource"` — pre-1994 historical snapshots (`1853`, `1860`, `1866`, `1898`, `1949`, `1957`) sourced from `es.wikisource.org` until cross-checked against primary Congreso / BCN Argentina transcripts.
2. **No silent drift:** Every raw file's SHA-256 is checked by `tools/verify_manifest.py` before `lake build`.
3. **Supply chain & attribution:**
   - Preserve Apache 2.0 `LICENSE` and `NOTICE` attributing `chiLEAN` and `Leanvidhan`.
   - Pin all GitHub Actions in `.github/workflows/ci.yml` by full commit SHA and verify `elan` installer checksums rather than piping `master` into `sh`.

---

## 2. Priority Formal Cases (`ArgLean/Cases/`)

### Case 1: Unbounded *Estado de Sitio* (`EstadoDeSitioLoop.lean`)
- **Provisions:** `a23`, `a75` (inc. 29), `a99` (inc. 16).
- **Exact quotes in `1994.json`:**
  - `a99`: `"Declara en estado de sitio uno o varios puntos de la Nación, en caso de ataque exterior y por un término limitado, con acuerdo del Senado."`
  - `a75`: `"Declarar en estado de sitio uno o varios puntos de la Nación en caso de conmoción interior, y aprobar o suspender el estado de sitio declarado, durante su receso, por el Poder Ejecutivo."`
  - `a23`: `"quedando suspensas allí las garantías constitucionales."`
- **Formal property to prove:** Even for *ataque exterior*, `"por un término limitado"` sets no cap on consecutive renewals; for *conmoción interior* (`a75` inc. 29), the text does not even include a `"término limitado"` clause. An unbounded sequence of valid declarations/renewals exists for any $N \in \mathbb{N}$ (direct counterpart to `chiLEAN`'s `EmergencyLoop.lean`).

### Case 2: Art. 30 Amendment Quorum Ambiguity vs. Art. 75 inc. 22 (`ReformaQuorum.lean`)
- **Provisions:** `a30` vs. `a75` (inc. 22).
- **Exact quotes in `1994.json`:**
  - `a30`: `"La necesidad de reforma debe ser declarada por el Congreso con el voto de dos terceras partes, al menos, de sus miembros; pero no se efectuará sino por una Convención convocada al efecto."`
  - `a75`: `"requerirán del voto de las dos terceras partes de la totalidad de los miembros de cada Cámara para gozar de la jerarquía constitucional."`
- **Formal properties to prove:**
  1. **Quorum ambiguity:** Unlike `a75` inc. 22 (which explicitly specifies `"la totalidad de los miembros de cada Cámara"`), `a30` omits both `"totalidad"` and `"de cada Cámara"`, admitting two distinct formal quorum thresholds (2/3 of total vs. 2/3 of present) that diverge whenever attendance $< 100\%$.
  2. **Constitutional-block expansion without a Convention:** Under `a75` inc. 22, Congress alone (by 2/3 of total members of each chamber) can elevate new human rights treaties to `"jerarquía constitucional"` without convening the *Convención* required by `a30`.

### Case 3: DNU Silent Persistence Loophole (`DnuBypass.lean`)
- **Provisions:** `a99` (inc. 3), `a76`.
- **Exact quotes in `1994.json`:**
  - `a99`: `"El Poder Ejecutivo no podrá en ningún caso bajo pena de nulidad absoluta e insanable, emitir disposiciones de carácter legislativo."`
  - `a99`: `"podrá dictar decretos por razones de necesidad y urgencia"`
  - `a99`: `"Esta comisión elevará su despacho en un plazo de diez días al plenario de cada Cámara para su expreso tratamiento, el que de inmediato considerarán las Cámaras."`
- **Formal property to prove:** The text sets a 10-day deadline for the Jefe de Gabinete and a 10-day deadline for the Comisión Bicameral, **but sets no deadline and no automatic expiration (sunset)** if either chamber fails to vote, nor specifies whether one-chamber rejection suffices — leaving legislative persistence via congressional inaction consistent with the text.

### Case 4: Dead & Unfulfilled 1994 *Disposiciones Transitorias* (`TransitoriasVencidas.lean`)
- **Provisions:** `t1` through `t17` (17 transitory provisions).
- **Key exact quotes in `1994.json`:**
  - `t6` (**unfulfilled 1996 mandate**): `"Un régimen de coparticipación conforme lo dispuesto en el inc. 2 del Artículo 75 y la reglamentación del organismo fiscal federal, serán establecidos antes de la finalización del año 1996"`
  - `t3` (18 months from Aug 1994): `"dentro de los dieciocho meses de esta sanción."`
  - `t5` (2001 Senate election): `"antes del diez de diciembre del dos mil uno"` *(verify exact string: `"anteriores al diez de diciembre del dos mil uno"`)*
  - `t8` (5-year sunset, 1999): `"caducará a los cinco años de la vigencia de esta disposición"`
  - `t10` (1995–1999 presidential term): `"el 8 de julio de 1995 se extinguirá el 10 de diciembre de 1999."`
  - `t11` (5-year window + gender typo in official InfoLEG text): `"Undécimo."` (masculine, while `t1`–`t10` and `t12`–`t17` are feminine) and `"a los cinco años de la sanción de esta reforma constitucional."`
  - `t12` (8 July 1995): `"entrarán en vigencia el 8 de julio de 1995."`
  - `t13` (360 days from 1994): `"A partir de los trescientos sesenta días de la vigencia de esta reforma"`
  - `t16` (24 August 1994 oath): `"el día 24 de agosto de 1994"`
- **Formal property to prove:** Quantify the exact share of `t1`–`t17` that are expired one-off transition clauses (`t3`, `t4`, `t5`, `t8`, `t9`, `t10`, `t11`, `t12`, `t13`, `t14`, `t15`, `t16`, `t17`) vs. unfulfilled constitutional deadlines (`t6`) vs. permanent/ongoing clauses (`t1` Malvinas, `t2` affirmative action floor, `t7` CABA while capital).

### Case 5: Continuity & The 1949–1956–1957 Branch (`Continuidad1949.lean`)
- **Provisions:** `a36` (1994) + historical replay across `1853 → 1860 → 1866 → 1898 → 1949 → 1956 (proclama) → 1957 → 1994`.
- **Exact quotes in `1994.json`:**
  - `a36`: `"Esta Constitución mantendrá su imperio aun cuando se interrumpiere su observancia por actos de fuerza contra el orden institucional y el sistema democrático. Estos actos serán insanablemente nulos."`
- **Formal property to prove:** Machine-check that `a14bis` enters the text in **1957** (not 1949), that the 1949 Constitution was annulled by the 1956 de facto *proclama* and superseded by the 1957 restoration, and that `a36` (added in 1994) retroactively encodes an anti-rupture invariant that did not exist in the 1853–1957 text.
