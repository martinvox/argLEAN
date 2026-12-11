#!/usr/bin/env python3
"""Build normalized provision texts from the pinned inputs, entirely offline."""
import hashlib
import json
import re
from html.parser import HTMLParser
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
RAW = ROOT / "data/raw"
OUT = ROOT / "data/parsed"
DATES = {
    1853: "1853-05-01", 1860: "1860-09-25", 1866: "1866-09-12",
    1898: "1898-03-15", 1949: "1949-03-11", 1956: "1956-04-27",
    1957: "1957-10-24", 1994: "1994-08-22",
}
ORDINALS = ("Primera Segunda Tercera Cuarta Quinta Sexta Séptima Octava Novena "
            "Décima Undécimo Duodécima Decimotercera Decimocuarta Decimoquinta "
            "Decimosexta Decimoséptima").split()


def flatten(text):
    return " ".join(text.split())


class Paragraphs(HTMLParser):
    """Keep inline formatting transparent, so e.g. </b>.- introduces no spaces."""
    def __init__(self):
        super().__init__()
        self.rows = []
        self.parts = None

    def handle_starttag(self, tag, attrs):
        if tag == "p":
            self.parts = []
            self.centered = dict(attrs).get("align") == "center"

    def handle_data(self, text):
        if self.parts is not None:
            self.parts.append(text)

    def handle_endtag(self, tag):
        if tag == "p" and self.parts is not None:
            text = flatten("".join(self.parts))
            if text:
                self.rows.append((self.centered, text))
            self.parts = None


def infoleg_paragraphs(html):
    parser = Paragraphs()
    parser.feed(html)
    parser.close()
    start = parser.rows.index((True, "PREÁMBULO"))
    parts = {"preambulo": []}
    key = "preambulo"
    dt = False
    for centered, line in parser.rows[start + 1:]:
        if line.startswith("DADA EN LA SALA DE SESIONES"):
            break
        if centered:
            if line == "DISPOSICIONES TRANSITORIAS":
                dt = True
            continue
        art = re.match(r"Artículo (\d+(?: bis)?)[º°]?\.-", line)
        ordinal = line.partition(".")[0]
        if art or (dt and ordinal in ORDINALS):
            key = ("a" + art[1].replace(" ", "_") if art
                   else f"t{ORDINALS.index(ordinal) + 1}")
            if key in parts:
                raise ValueError(f"Duplicate heading {key}")
            parts[key] = []
        parts[key].append(line)
    else:
        raise ValueError("Missing InfoLEG closing formula")
    return parts


def parse_1994(html):
    return {k: " ".join(lines) for k, lines in infoleg_paragraphs(html).items()}


def parse_wiki(year, text):
    text = re.sub(r"<!--.*?-->|<ref[^>]*>.*?</ref>", "", text, flags=re.S)
    # 1957 section headings include line breaks and two misspellings of Capítulo.
    text = re.sub(r"<p align=center\s*>.*?</p>", "", text, flags=re.S)
    text = re.sub(r"<[^>]+>", "", text)
    text = re.sub(r"\[\[(?:[^|\]]+\|)?([^\]]+)\]\]", r"\1", text)
    text = re.sub(r"\{\{[^{}]*\}\}", "", text).replace("'''", "").replace("''", "")
    text = re.split(r"(?m)^(?:Dada en la sala|Sala de sesiones|:::Dada en la Sala|Categoría:)", text)[0]
    body, _, dt = text.partition("=Disposiciones Transitorias=")
    body = re.sub(r"(?m)^=.*?=+\s*$", "", body)
    pat = re.compile(r"(?m)^Art(?:ículo|\.)\s*(\d+(?: bis)?)\s*[º°]?\s*[.:—-]+")
    matches = list(pat.finditer(body))
    pre = re.search(r"Nos,? los representantes del pueblo.*", flatten(body[:matches[0].start()]), re.S)
    result = {"preambulo": flatten(pre[0])}
    for i, match in enumerate(matches):
        key = "a" + match[1].replace(" ", "_")
        if key in result:
            raise ValueError(f"{year}: duplicate {key}")
        end = matches[i + 1].start() if i + 1 < len(matches) else len(body)
        result[key] = flatten(body[match.start():end])
    if dt:
        clauses = re.split(r"(?m)(?=^(?:%s):)" % "|".join(ORDINALS[:6]), dt)
        for i, clause in enumerate(clauses[1:], 1):
            if not clause.startswith(ORDINALS[i - 1] + ":"):
                raise ValueError("Unexpected 1949 transitional clause")
            result[f"dt1949_{i}"] = flatten(clause)
    return result


def reform_1866(base, reform):
    """Apply only the two specified deletions, retaining 1860 spelling elsewhere."""
    changes = {
        "a4": (" hasta 1866 con arreglo a lo estatuido en el inciso 1° del artículo 67;", ","),
        "a67": (" hasta 1866, en cuya fecha cesarán como impuesto Nacional, no pudiendo serlo provincial", ""),
    }
    if ("hasta 1866 con arreglo á lo estatuido en el inciso 1º del artículo 67" not in reform
            or changes["a67"][0].strip().lower() not in reform.lower()):
        raise ValueError("Recheck deletion instructions in the 1866 reform")
    result = base.copy()
    for key, (old, new) in changes.items():
        if result[key].count(old) != 1:
            raise ValueError(f"Expected exactly one 1866 deletion in {key}")
        result[key] = result[key].replace(old, new)
    return result


def validate(year, provisions):
    last = {1853: 107, 1949: 103, 1994: 129}.get(year, 110)
    keys = ["preambulo"] + [f"a{i}" for i in range(1, last + 1)]
    if year >= 1957:
        keys.insert(15, "a14_bis")
    if year == 1949:
        keys.extend(f"dt1949_{i}" for i in range(1, 7))
    if year == 1994:
        keys.extend(f"t{i}" for i in range(1, 18))
    if list(provisions) != keys or not all(provisions.values()):
        raise ValueError(f"{year}: check order, content and keys {set(keys) ^ set(provisions)}")


def build():
    snapshots = {}
    for year in (1853, 1860, 1949, 1957, 1994):
        file = "infoleg_1994.htm" if year == 1994 else f"wikisource_{year}.wikitext"
        raw = (RAW / file).read_bytes()
        provisions = (parse_1994(raw.decode("cp1252")) if year == 1994
                      else parse_wiki(year, raw.decode("utf-8")))
        snapshots[year] = dict(source_sha256=hashlib.sha256(raw).hexdigest(), provisions=provisions)

    def derive(year, base, provisions, *sources):
        prev = snapshots[base]["provisions"]
        snapshots[year] = dict(derived_from=[f"{base}.json", *sources],
                               changed_articles=[k for k in provisions if provisions[k] != prev[k]],
                               provisions=provisions)

    reform = "wikisource_1866_reform.html"
    derive(1866, 1860, reform_1866(snapshots[1860]["provisions"],
                                  (RAW / reform).read_text(encoding="utf-8")), reform)
    # Reconstruction using a later witness, not an independent 1898 transcription.
    p = snapshots[1866]["provisions"].copy()
    for key in ("a37", "a87"):
        p[key] = snapshots[1957]["provisions"][key]
    derive(1898, 1866, p, "1957.json (a37, a87)")
    for year in sorted(snapshots):
        data = snapshots[year]
        validate(year, data["provisions"])
        yield dict(year=year, date=DATES[year], provision_count=len(data["provisions"]), **data)


def timeline():
    """Load all seven files, plus the explicitly modeled 1956 restoration."""
    states = {}
    for year, date in DATES.items():
        if year == 1956:
            data = dict(states[1898], year=year, date=date, derived_from=["1898.json"])
            data.pop("changed_articles")
        else:
            data = json.loads((OUT / f"{year}.json").read_text(encoding="utf-8"))
        validate(year, data["provisions"])
        if (data["year"], data["date"], data["provision_count"]) != (year, date, len(data["provisions"])):
            raise ValueError(f"Invalid metadata for {year}")
        states[year] = data
    return states


if __name__ == "__main__":
    OUT.mkdir(parents=True, exist_ok=True)
    for snapshot in build():
        name = str(snapshot["year"])
        (OUT / f"{name}.json").write_text(json.dumps(snapshot, indent=2, ensure_ascii=False), encoding="utf-8")
        print(name, snapshot["provision_count"])
