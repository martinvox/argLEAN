#!/usr/bin/env python3
"""Build the offline reader directly from the same states as the Lean generator."""
import base64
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


def finding(title, badge, articles, summary, year="1994"):
    return dict(title=title, badge=badge, articles=articles.split(), summary=summary, year=year)


findings = [
    finding("¿Alcanza el 45 % para ganar en primera vuelta?", "Texto y cálculo", "a97 a98",
            "Con exactamente el 45 % de los votos afirmativos válidos, la segunda fórmula tiene que quedar por debajo del 35 %. Si la primera obtiene el 40 %, la segunda debe quedar por debajo del 30 %. En ambos casos, diez puntos de diferencia no alcanzan."),
    finding("Los derechos laborales antes del artículo 14 bis", "Historia", "a37 dt1949_6",
            "En 1949, el artículo 37 ya reconocía derechos del trabajador. La numeración «14 bis» aparece por primera vez en la versión de 1957. La de 1956 reproduce la reconstrucción de 1898.", "1949"),
    finding("Dos cambios en los derechos de exportación", "Historia", "a4 a67",
            "En 1860, tanto el artículo 4 como el inciso 1 del artículo 67 fijaban un límite con las palabras «hasta 1866». La reforma de 1866 eliminó ese límite en ambos lugares.", "1866"),
    finding("¿Dos tercios de qué grupo?", "Texto y cálculo", "a30 a75 a86",
            "El artículo 30 dice «sus miembros». El 75, inciso 22, habla de la totalidad de los miembros de cada Cámara y el 86 especifica los presentes. Con 37 de 72 integrantes presentes, los umbrales serían 25 y 48 votos. El cálculo no resuelve la interpretación del artículo 30."),
    finding("Dos plazos de diez días para los DNU", "Modelo con supuestos", "a99 a100 a82",
            "El jefe de Gabinete tiene diez días para enviar el decreto a la Comisión Bicameral. La Comisión tiene otros diez para elevar su despacho. Las Cámaras deben tratarlo de inmediato. El artículo 82 excluye la sanción tácita. El modelo supone que hacen falta dos rechazos expresos para derogar el decreto. Ese supuesto excede el texto constitucional."),
    finding("¿Cuánto dura el estado de sitio?", "Modelo con supuestos", "a23 a61 a75 a99",
            "Ante un ataque exterior, el artículo 99, inciso 16, exige un plazo limitado y el acuerdo del Senado. Para la conmoción interior, el artículo 75, inciso 29, usa otra fórmula. El cálculo de duración supone que los períodos pueden repetirse sin límite. La prueba no establece que esas renovaciones estén permitidas."),
    finding("El plazo de 1996 y los títulos de las disposiciones", "Texto", "t6 t9 t10 t11 t16",
            "La sexta disposición transitoria fijó un plazo para el régimen de coparticipación. La undécima comienza con «Undécimo.». Lean comprueba los 17 encabezados. Determinar qué obligaciones se cumplieron o siguen vigentes requiere otras fuentes."),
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
