# argLEAN

[English](README.md) · [Fuentes, supuestos y pruebas](docs/INVARIANTS.md)

**La Constitución de la Nación Argentina, de 1853 a 1994, en Lean 4.** Explorá ocho momentos de la historia constitucional, buscá una frase o compará cómo cambió un artículo. La edición de 1994 contiene 148 disposiciones, incluido el Preámbulo, los 129 artículos numerados, el 14 bis y las 17 disposiciones transitorias.

El proyecto adapta el trabajo de [chiLEAN](https://github.com/maria-rcks/chiLEAN) y [Leanvidhan](https://github.com/Kuberwastaken/leanvidhan). Es una edición de investigación sin carácter oficial. No constituye asesoramiento jurídico.

## Qué encontramos

- **Derechos laborales.** El número 14 bis aparece por primera vez en la versión de 1957. El artículo 37 de 1949 ya reconocía el derecho a trabajar.
- **Primera vuelta.** Con el 45 % exacto de los votos afirmativos válidos, la segunda fórmula debe quedar por debajo del 35 %. Con el 40 % exacto, debe quedar por debajo del 30 %. Probá el cálculo en la sección Hallazgos. [Artículos 97 y 98](https://www.argentina.gob.ar/normativa/nacional/ley-24430-804/texto).
- **Derechos de exportación.** El límite de 1866 figuraba en dos lugares. La reconstrucción incorpora las supresiones de los artículos 4 y 67, inciso 1.
- **Mayorías.** El artículo 30 usa «sus miembros», el 75 inciso 22 especifica la totalidad de cada Cámara y el 86 habla de los presentes. El cálculo ilustra la diferencia entre denominadores. No decide cuál corresponde aplicar.
- **Disposiciones transitorias.** Lean comprueba los 17 encabezados de 1994, incluido «Undécimo.», y el plazo de 1996 de la sexta. El texto por sí solo no permite determinar el cumplimiento posterior ni la vigencia de cada disposición.
- **Estado de sitio y DNU.** Las conclusiones dependen de supuestos sobre la repetición de períodos y el rechazo por ambas Cámaras. El artículo 82 excluye la sanción tácita.

## Qué comprueba Lean

Hay siete archivos de texto normalizado y ocho estados al incluir la restauración de 1956. Las versiones de 1866 y 1898 son reconstrucciones. El estado de 1956 reutiliza la de 1898. El corpus es selectivo y no cubre todas las modificaciones históricas.

El kernel verifica **154 historiales** en las ocho fechas, incluidas las ausencias. Seis corresponden a disposiciones transitorias exclusivas de 1949. Los **596 cambios** incluyen diferencias de redacción, formato, ortografía y numeración. Cada comparación se hace sobre bytes UTF-8 de textos normalizados. Python verifica por separado las huellas de los seis archivos fuente.

[Prueba de mutación](ArgLean/Mutation.lean) · [Hallazgos en Lean](ArgLean/Findings.lean) · [Auditoría de axiomas](Audit.lean)

## Cómo usarlo

Con Python 3.9 o posterior, ejecutá `python3 site/build.py` y abrí `site/dist/index.html`. El lector funciona sin conexión.

Para reproducir las pruebas completas, instalá [elan](https://github.com/leanprover/elan) y Node.js 18 o posterior. El proyecto fija Lean en la versión 4.36.0. Desde la raíz del repositorio ejecutá lo siguiente.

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

El último comando contrasta las ocho versiones del sitio con Lean y prueba 250 casos electorales. La compilación no usa Mathlib, `sorry`, `native_decide` ni axiomas propios.

Código y pruebas bajo [Apache 2.0](LICENSE). Atribuciones y tipografías en [NOTICE](NOTICE).
