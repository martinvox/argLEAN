#!/usr/bin/env python3
"""Parse raw Argentine Constitution snapshots into canonical per-provision JSON."""
import json, os, re, hashlib
from bs4 import BeautifulSoup

ROOT = "/workspace/argLEAN"
RAW = os.path.join(ROOT, "data", "raw")
OUT = os.path.join(ROOT, "data", "parsed")
os.makedirs(OUT, exist_ok=True)

def norm(s: str) -> str:
    s = s.replace("\u00a0", " ").replace("\r\n", "\n").replace("\r", "\n")
    s = re.sub(r"[ \t]+", " ", s)
    s = re.sub(r"\n{2,}", "\n", s)
    return s.strip()

def strip_wiki(s: str) -> str:
    s = re.sub(r"<!--.*?-->", "", s, flags=re.S)
    s = re.sub(r"<ref[^>]*>.*?</ref>", "", s, flags=re.S)
    s = re.sub(r"<[^>]+>", "", s)
    s = re.sub(r"\[\[[^|\]]+\|([^\]]+)\]\]", r"\1", s)
    s = re.sub(r"\[\[([^\]]+)\]\]", r"\1", s)
    s = re.sub(r"\{\{[^{}]*\}\}", "", s)
    s = s.replace("'''", "").replace("''", "")
    return norm(s)

def parse_1994():
    raw = open(os.path.join(RAW, "infoleg_1994.htm"), "rb").read()
    html = raw.decode("iso-8859-1", errors="replace")
    soup = BeautifulSoup(html, "html.parser")
    for tag in soup(["script", "style"]):
        tag.decompose()
    text = norm(soup.get_text("\n"))
    # Slice from PREAMBULO to end of Decimoséptima
    start = text.find("PREAMBULO")
    if start == -1:
        start = text.find("PREÁMBULO")
    body = text[start:]
    # Trim trailing Ley 24.430 signatures after Decimoséptima if present
    end_marker = body.find("DADA EN LA SALA DE SESIONES")
    if end_marker != -1:
        body = body[:end_marker].strip()

    # Split Preámbulo, Articles, Disposiciones Transitorias
    dt_idx = body.find("DISPOSICIONES TRANSITORIAS")
    main_part = body[:dt_idx].strip()
    dt_part = body[dt_idx:].strip()

    # Preámbulo is up to PRIMERA PARTE
    p1_idx = main_part.find("PRIMERA PARTE")
    preambulo = norm(re.sub(r"^PRE[AÁ]MBULO\s*", "", main_part[:p1_idx]))

    # Articles: match Artículo N[º°]?\s*.- or Artículo N bis.-
    art_pat = re.compile(r"(?m)^Artículo\s+(\d+(?:\s+bis)?)\s*[º°]?\s*\n?\s*(?:\.-|-|\.)\s*")
    matches = list(art_pat.finditer(main_part))
    provisions = {"preambulo": preambulo}
    for i, m in enumerate(matches):
        aid = m.group(1).replace(" ", "_").lower()
        seg_start = m.start()
        seg_end = matches[i + 1].start() if i + 1 < len(matches) else len(main_part)
        seg = main_part[seg_start:seg_end].strip()
        # Strip trailing section headings belonging to next article
        seg = re.sub(r"\n(?:SEGUNDA PARTE|PRIMERA PARTE|TITULO|TÍTULO|SECCION|SECCIÓN|CAPITULO|CAPÍTULO|Capítulo|Del |De la |De las |De los |Declaraciones|Nuevos derechos).*$", "", seg, flags=re.S).strip()
        # Normalize article header linebreaks
        seg = re.sub(r"\s*\n\s*", " ", seg)
        seg = re.sub(r"Artículo\s+(\d+(?:\s+bis)?)\s*[º°]?\s*\.-", r"Artículo \1.-", seg, count=1)
        provisions[f"a{aid}"] = norm(seg)

    # Disposiciones Transitorias
    dt_names = [
        "Primera", "Segunda", "Tercera", "Cuarta", "Quinta", "Sexta", "Séptima",
        "Octava", "Novena", "Décima", "Undécimo", "Duodécima", "Decimotercera",
        "Decimocuarta", "Decimoquinta", "Decimosexta", "Decimoséptima"
    ]
    dt_pat = re.compile(r"(?m)^(" + "|".join(dt_names) + r")\s*\.\s*")
    dt_matches = list(dt_pat.finditer(dt_part))
    for i, m in enumerate(dt_matches):
        seg_start = m.start()
        seg_end = dt_matches[i + 1].start() if i + 1 < len(dt_matches) else len(dt_part)
        seg = re.sub(r"\s*\n\s*", " ", dt_part[seg_start:seg_end].strip())
        provisions[f"t{i+1}"] = norm(seg)

    return {
        "year": 1994,
        "date": "1994-08-22",
        "source_sha256": hashlib.sha256(raw).hexdigest(),
        "provision_count": len(provisions),
        "provisions": provisions,
    }

def parse_wikisource(year: int, date: str, fname: str):
    raw = open(os.path.join(RAW, fname), "rb").read()
    txt = raw.decode("utf-8")
    clean = strip_wiki(txt)
    # Match lines starting with Artículo N or Art. N
    art_pat = re.compile(r"(?m)^(?:Art(?:ículo|\.)\s*)(\d+(?:\s+bis)?)\s*[º°]?\s*[\.:—-]+\s*")
    matches = list(art_pat.finditer(clean))
    provisions = {}
    # Preámbulo
    pre_m = re.search(r"Nos,?\s+los\s+representantes\s+del\s+pueblo.*?(?=\n(?:=*\s*PRIMERA PARTE|Artículo\s+1|Art\.\s*1))", clean, flags=re.S | re.I)
    if pre_m:
        provisions["preambulo"] = norm(re.sub(r"\s*\n\s*", " ", pre_m.group(0)))

    for i, m in enumerate(matches):
        aid = m.group(1).replace(" ", "_").lower()
        seg_start = m.start()
        seg_end = matches[i + 1].start() if i + 1 < len(matches) else len(clean)
        seg = clean[seg_start:seg_end].strip()
        # Drop trailing headings/categories
        seg = re.split(r"\n(?:==|PRIMERA PARTE|SEGUNDA PARTE|TITULO|TÍTULO|SECCION|SECCIÓN|CAPITULO|CAPÍTULO|Capítulo|Disposiciones transitorias|DISPOSICIONES TRANSITORIAS|Categoría:)", seg, maxsplit=1)[0].strip()
        seg = re.sub(r"\s*\n\s*", " ", seg)
        key = f"a{aid}"
        if key not in provisions:
            provisions[key] = norm(seg)

    return {
        "year": year,
        "date": date,
        "source_sha256": hashlib.sha256(raw).hexdigest(),
        "provision_count": len(provisions),
        "provisions": provisions,
    }

snapshots = [
    ("1853", parse_wikisource(1853, "1853-05-01", "wikisource_1853.wikitext")),
    ("1860", parse_wikisource(1860, "1860-09-25", "wikisource_1860.wikitext")),
    ("1949", parse_wikisource(1949, "1949-03-11", "wikisource_1949.wikitext")),
    ("1957", parse_wikisource(1957, "1957-10-24", "wikisource_1957.wikitext")),
    ("1994", parse_1994()),
]

for name, data in snapshots:
    out_path = os.path.join(OUT, f"{name}.json")
    with open(out_path, "w") as f:
        json.dump(data, f, indent=2, ensure_ascii=False)
    arts = [k for k in data["provisions"] if k.startswith("a")]
    dts = [k for k in data["provisions"] if k.startswith("t")]
    has_pre = "preambulo" in data["provisions"]
    print(f"{name}: preambulo={has_pre}, articles={len(arts)}, transitorias={len(dts)}, total={data['provision_count']}")
