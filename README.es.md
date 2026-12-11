# argLEAN

**[Read in English](README.md)**

Una formalización en [Lean 4](https://lean-lang.org/) de la **Constitución de la Nación Argentina**, que reproduce byte por byte cada reforma constitucional desde **1853 hasta 1994** dentro del kernel de Lean.

Inspirado y adaptado de [`maria-rcks/chiLEAN`](https://github.com/maria-rcks/chiLEAN) (`LeanCarta`) y `Leanvidhan`.

> **Aviso:** `argLEAN` modela el *texto constitucional*, no la jurisprudencia de la Corte Suprema de Justicia de la Nación (CSJN) ni la práctica legal reglamentaria. No es una edición oficial ni constituye asesoramiento jurídico.

---

## Qué verifica el kernel de Lean

- **Sin Mathlib, sin `sorry`, sin `native_decide` y sin axiomas personalizados.** Cada teorema principal se audita en [`Audit.lean`](Audit.lean) y depende únicamente de los axiomas estándar de Lean (`propext`, `Quot.sound`, o ninguno).
- **Reproducción histórica completa 1853–1994 (`ArgLean/Const/`):**
  - **7 hitos históricos:** `1853` → `1860` → `1866` → `1898` → `1949` → `1956` *(proclama de facto que deroga la reforma de 1949 y restablece el texto previo)* → `1957` → `1994` *(InfoLEG Ley 24.430)*.
  - **148 disposiciones:** `Preámbulo`, `Art. 1`–`Art. 129`, `Art. 14 bis` y `Disposiciones Transitorias 1ª`–`17ª`.
  - **582 ediciones** distribuidas en 6 módulos generados, verificadas byte por byte mediante `decide +kernel` (`all_ok` y `all_accounted`).
- **Integridad del corpus por SHA-256:** Cada archivo fuente en `data/raw/` está fijado en [`data/MANIFEST.json`](data/MANIFEST.json) con su hash SHA-256, tamaño en bytes, codificación y nivel de procedencia (`official` para InfoLEG Ley 24.430 de 1994; `secondary_wikisource` para las fuentes históricas previas a 1994) y verificado por [`tools/verify_manifest.py`](tools/verify_manifest.py).

## Hallazgos verificados por el kernel (`ArgLean/Findings.lean`)

Cada cita textual en [`ArgLean/Findings.lean`](ArgLean/Findings.lean) se comprueba byte por byte contra el texto reproducido en tiempo de compilación mediante el comando `cite` (ver [`docs/INVARIANTS.md`](docs/INVARIANTS.md) para la especificación completa):

1. **Estado de sitio sin límite de renovaciones (`Art. 23`, `Art. 75 inc. 29`, `Art. 99 inc. 16`):** Para *ataque exterior* dice `"por un término limitado"` sin tope de renovaciones, y para *conmoción interior* (`Art. 75 inc. 29`) ni siquiera incluye `"término limitado"`. `estado_de_sitio_unbounded` demuestra que la duración acumulada supera cualquier cota finita `B`.
2. **Ambigüedad de quórum en el Art. 30 vs. Art. 75 inc. 22:** El `Art. 30` exige dos terceras partes de `"sus miembros"` sin aclarar si son totales o presentes, mientras que el `Art. 75 inc. 22` exige expresamente `"la totalidad de los miembros de cada Cámara"` (y permite otorgar jerarquía constitucional a nuevos tratados de derechos humanos sin convocar a una *Convención*). Brechas demostradas en Lean: **48 vs. 25** votos en el Senado (72 bancas, quórum 37) y **172 vs. 86** en Diputados (257 bancas, quórum 129).
3. **Persistencia silenciosa de los DNU (`Art. 99 inc. 3`):** Prohíbe legislar al Poder Ejecutivo *"bajo pena de nulidad absoluta e insanable"*, pero habilita los *Decretos de Necesidad y Urgencia* con plazos de 10 días para el Jefe de Gabinete y la Comisión Bicameral, sin caducidad constitucional si el Congreso nunca vota (`dnu_survives_silence`, `dnu_survives_single_rejection`).
4. **Disposiciones Transitorias de 1994 vencidas e incumplidas (`t1`–`t17`):** Demuestra la partición exacta `13 + 1 + 3 = 17` — 13 cláusulas transitorias vencidas entre 1994 y 2001 (incluida la `t9`, redactada para el presidente en ejercicio en 1994 sin nombrarlo), 1 mandato constitucional incumplido (`t6`, ley de *coparticipación* federal antes de finalizar 1996) y 3 cláusulas vigentes (`t1`, `t2`, `t7`). También detecta la errata masculina `"Undécimo."` en el texto oficial de InfoLEG 1994 para la `t11` (las otras 16 están en femenino).
5. **Continuidad y la rama 1949–1956–1957 (`Art. 14 bis`, `Art. 36`):** Demuestra que el `Art. 14 bis` no existía en 1853 ni en 1949 (`a14_bis_absent_1853`, `a14_bis_absent_1949`) y se incorporó en **1957**, junto con la cláusula de defensa del orden constitucional del `Art. 36` (1994).

## Estructura del repositorio

```text
argLEAN/
├── ArgLean/
│   ├── Kernel/        # Texto base-256, AST, línea de tiempo, `cite` literal, búsqueda
│   ├── Lang/          # DSL de reformas, lint, tests y utilidades
│   ├── Const/         # 6 módulos generados (148 disposiciones, 582 ediciones)
│   ├── Const.lean     # Pruebas de kernel `all_ok` y `all_accounted`
│   └── Findings.lean  # Citas verificadas y teoremas formales
├── Audit.lean         # Verificación `#print axioms` de los teoremas principales
├── data/
│   ├── MANIFEST.json  # Hashes SHA-256, codificaciones y niveles de procedencia
│   ├── raw/           # Fuentes crudas (InfoLEG + Wikisource)
│   └── parsed/        # Snapshots JSON normalizados (1853–1994)
├── docs/INVARIANTS.md # Especificación de invariantes y procedencia
├── tools/
│   ├── verify_manifest.py
│   ├── parse_corpus.py
│   ├── gen_lean.py
│   └── audit.sh
└── .github/workflows/ci.yml
```

## Inicio rápido

Requiere Python 3 y [`elan`](https://github.com/leanprover/elan) (que instala automáticamente Lean `v4.36.0` desde [`lean-toolchain`](lean-toolchain)).

```bash
# 1. Verificar los hashes SHA-256 del corpus crudo
python3 tools/verify_manifest.py

# 2. (Opcional) Regenerar ArgLean/Const/*.lean desde data/parsed/*.json
python3 tools/gen_lean.py

# 3. Compilar y verificar en el kernel todas las disposiciones y teoremas
lake build

# 4. Ejecutar la auditoría mecánica (cero sorry/native_decide/axiomas + Audit.lean)
bash tools/audit.sh
```

## Licencia y atribución

Licenciado bajo **Apache License 2.0** — ver [`LICENSE`](LICENSE) y [`NOTICE`](NOTICE).
La arquitectura de `Kernel/` y `Lang/` está adaptada de [`chiLEAN`](https://github.com/maria-rcks/chiLEAN) (`LeanCarta`) y `Leanvidhan`.
