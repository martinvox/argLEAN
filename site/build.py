#!/usr/bin/env python3
"""Build the offline reader directly from the same states as the Lean generator."""
import base64
import html
import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))
from parse_corpus import RAW, infoleg_paragraphs, timeline

DIST = ROOT / "site/dist"
DIST.mkdir(parents=True, exist_ok=True)
snapshots = {str(y): state for y, state in timeline().items()}
YEARS = list(snapshots)
manifest = json.loads((ROOT / "data/MANIFEST.json").read_text(encoding="utf-8"))
election_js = (ROOT / "site/election.mjs").read_text(encoding="utf-8")
edits = 0
for earlier, later in zip(YEARS, YEARS[1:]):
    a, b = (snapshots[y]["provisions"] for y in (earlier, later))
    edits += sum(a.get(k) != b.get(k) for k in a.keys() | b.keys())


lean = (ROOT / "ArgLean/Findings.lean").read_text(encoding="utf-8")
proof = lean[lean.index("def firstRound"):lean.index("theorem exactly_40")].rsplit("/--", 1)[0].strip()


def finding(slug, title, kind, reference, articles, summary, year="1994"):
    line = lean[:lean.index(reference)].count("\n") + 1
    url = f"https://github.com/martinvox/argLEAN/blob/main/ArgLean/Findings.lean#L{line}"
    return dict(slug=slug, title=title, kind=kind, proof=url, articles=articles.split(),
                summary=summary, year=year)


findings = [
    finding("primera-vuelta", "¿Podés sacar el 45 % e ir a balotaje?", "math", "cite art97_strict", "a97 a98",
            "Sí. Con el 45 % exacto frente al 35 %, la ventaja es de diez puntos y hace falta más de diez. Si la segunda fórmula baja del 35 %, la primera gana. Con el 40 % exacto, la segunda debe quedar por debajo del 30 %."),
    finding("derechos-laborales", "¿Había derechos laborales antes del artículo 14 bis?", "text", "theorem a14_bis_before_1957", "a37 dt1949_6",
            "Sí. En 1949, el artículo 37 ya reconocía el derecho a trabajar. La numeración «14 bis» aparece por primera vez en la versión de 1957. Para representar la restauración de 1956 usamos la reconstrucción de 1898.", "1949"),
    finding("mayorias", "¿Dos tercios de los presentes o del total?", "math", "cite art30_dos_terceras", "a30 a75 a86",
            "Con 37 de 72 integrantes presentes, contar a los presentes exige 25 votos. Contar al total exige 48. El artículo 30 dice «sus miembros», el 75 inciso 22 especifica la totalidad de cada Cámara y el 86 menciona a los presentes. La prueba verifica ambos cálculos. La interpretación del artículo 30 sigue abierta."),
    finding("dnu", "¿Qué pasa si ninguna Cámara trata un DNU?", "model", "cite art99_prohibicion_legislativa", "a99 a100 a82",
            "Si suponemos que para derogar un decreto de necesidad y urgencia hacen falta dos rechazos expresos, el silencio de ambas Cámaras lo deja en pie en este modelo. Ese supuesto excede el texto constitucional. El artículo 82 excluye la sanción tácita. El jefe de Gabinete y la Comisión Bicameral tienen diez días cada uno para sus respectivos envíos. Las Cámaras deben tratarlo de inmediato."),
    finding("estado-de-sitio", "¿Tiene un límite el estado de sitio?", "model", "cite art23_estado_de_sitio", "a23 a61 a75 a99",
            "Ante un ataque exterior, el artículo 99 inciso 16 exige un plazo limitado y el acuerdo del Senado. Para la conmoción interior, el artículo 75 inciso 29 usa otra fórmula. Si se pudieran repetir períodos sin límite, la duración acumulada podría superar cualquier plazo fijo. La prueba deja abierta la cuestión de si esas renovaciones están permitidas."),
    finding("coparticipacion", "¿Qué plazo fijó la Constitución para la coparticipación?", "text", "cite dt6_coparticipacion_1996", "t6 t9 t10 t11 t16",
            "La sexta disposición transitoria fijó como plazo el fin de 1996 para establecer el régimen y reglamentar el organismo fiscal federal. Lean verifica esa fecha y los 17 encabezados, incluido «Undécimo.». Para saber qué obligaciones se cumplieron o siguen vigentes se necesitan otras fuentes."),
    finding("exportaciones", "¿Qué cambió en 1866 para los derechos de exportación?", "text", "cite art4_before_1866", "a4 a67",
            "En 1860, tanto el artículo 4 como el inciso 1 del artículo 67 fijaban un límite con las palabras «hasta 1866». La reconstrucción de la reforma de 1866 elimina ese límite en ambos lugares.", "1866"),
]

# Preserve the official paragraph boundaries in the reader. The text itself is
# stored once, in precisely the same normalized form as the Lean checkpoints.
paragraphs = infoleg_paragraphs((RAW / "infoleg_1994.htm").read_text(encoding="cp1252"))
if {k: " ".join(v) for k, v in paragraphs.items()} != snapshots["1994"]["provisions"]:
    raise ValueError("Regenerate the 1994 corpus before building the site")
payload = {
    "paragraphLengths": {k: list(map(len, v)) for k, v in paragraphs.items() if len(v) > 1},
    "years": YEARS,
    "edits": edits,
    "snapshots": {
        y: {
            "year": s["year"],
            "date": s["date"],
            "count": len(s["provisions"]),
            "provisions": s["provisions"],
        }
        for y, s in snapshots.items()
    },
    "manifest": manifest,
    "findings": findings,
}

# Escape </script> safely for inline JSON
json_blob = json.dumps(payload, ensure_ascii=False).replace("</", "<\\/")

site = ROOT / "site"


def read(name):
    return (site / name).read_text(encoding="utf-8")


def font(name):
    return base64.b64encode((site / "fonts" / f"{name}.woff2").read_bytes()).decode("ascii")


page = read("index.html")
for key, value in {
    "VERSIONS": str(len(YEARS)),
    "EDITS": str(edits),
    "HISTORIES": str(len(set().union(*(s["provisions"] for s in snapshots.values())))),
    "SPAN": str(int(YEARS[-1]) - int(YEARS[0])),
    "PROOF": html.escape(proof),
    "STYLE": read("style.css"),
    "CINZEL": font("cinzel"),
    "INTER": font("inter"),
    "LICENSES": read("fonts/cinzel-LICENSE.txt") + "\n" + read("fonts/inter-LICENSE.txt"),
    "SUN": read("sun.svg"),
    "ELECTION": election_js,
    "READER": read("reader.js"),
    "DATA": json_blob,
}.items():
    page = page.replace("{{" + key + "}}", value)

out_file = DIST / "index.html"
out_file.write_text(page, encoding="utf-8")
print(f"Built {out_file} ({out_file.stat().st_size:,} bytes) across {len(snapshots)} snapshots.")
