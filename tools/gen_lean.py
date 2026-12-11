#!/usr/bin/env python3
"""Generate ArgLean/Const/*.lean and ArgLean/Const.lean from data/parsed/*.json.

Replays every provision of the Constitución de la Nación Argentina across:
  1853 -> 1860 -> [1866] -> [1898] -> 1949 -> 1956 (repeal restoring pre-1949) -> 1957 -> 1994
and emits byte-exact kernel proofs (`ok` and `accounted`) for every provision.
"""

from __future__ import annotations

import json
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
PARSED_DIR = ROOT / "data" / "parsed"
CONST_DIR = ROOT / "ArgLean" / "Const"


def lean_str(s: str) -> str:
    out = []
    for ch in s:
        if ch == "\\":
            out.append("\\\\")
        elif ch == '"':
            out.append('\\"')
        elif ch == "\n":
            out.append("\\n")
        elif ch == "\r":
            out.append("\\r")
        elif ch == "\t":
            out.append("\\t")
        elif ord(ch) < 32:
            out.append(f"\\x{ord(ch):02x}")
        else:
            out.append(ch)
    return '"' + "".join(out) + '"'


def utf8_splice_diff(old_s: str, new_s: str) -> tuple[int, str, str]:
    """Compute a single UTF-8-aligned byte splice (pos, old_mid, new_mid)."""
    ob = old_s.encode("utf-8")
    nb = new_s.encode("utf-8")
    min_len = min(len(ob), len(nb))

    p = 0
    while p < min_len and ob[p] == nb[p]:
        p += 1
    while p > 0 and p < len(ob) and (ob[p] & 0xC0) == 0x80:
        p -= 1
    while p > 0 and p < len(nb) and (nb[p] & 0xC0) == 0x80:
        p -= 1

    max_s = min(len(ob) - p, len(nb) - p)
    s = 0
    while s < max_s and ob[len(ob) - 1 - s] == nb[len(nb) - 1 - s]:
        s += 1
    while s > 0 and (ob[len(ob) - s] & 0xC0) == 0x80:
        s -= 1
    while s > 0 and (nb[len(nb) - s] & 0xC0) == 0x80:
        s -= 1

    old_mid = ob[p : len(ob) - s].decode("utf-8")
    new_mid = nb[p : len(nb) - s].decode("utf-8")
    return p, old_mid, new_mid


def art_id_str(key: str) -> str:
    if key == "preambulo":
        return "Preámbulo"
    if key == "a14_bis":
        return "14 bis"
    if key.startswith("a"):
        return key[1:]
    if key.startswith("t"):
        return "DT " + key[1:]
    return key


def art_title(key: str) -> str:
    if key == "preambulo":
        return "Preámbulo"
    if key == "a14_bis":
        return "Artículo 14 bis"
    if key.startswith("a"):
        return f"Artículo {key[1:]}"
    if key.startswith("t"):
        return f"Disposición Transitoria {key[1:]}ª"
    return key


def chapter_info(key: str) -> tuple[str, str]:
    """Return (module_name, chapter_label) for a provision key."""
    if key == "preambulo" or key == "a14_bis":
        return ("PrimeraParteCapI", "Primera Parte, Capítulo I: Declaraciones, Derechos y Garantías")
    if key.startswith("t"):
        return ("Transitorias", "Disposiciones Transitorias")
    if key.startswith("a"):
        n = int(key[1:])
        if n <= 35:
            return ("PrimeraParteCapI", "Primera Parte, Capítulo I: Declaraciones, Derechos y Garantías")
        if n <= 43:
            return ("PrimeraParteCapII", "Primera Parte, Capítulo II: Nuevos Derechos y Garantías")
        if n <= 86:
            return ("SegundaParteLegislativo", "Segunda Parte, Título I, Sección I: Poder Legislativo")
        if n <= 107:
            return ("SegundaParteEjecutivo", "Segunda Parte, Título I, Sección II: Poder Ejecutivo")
        return ("SegundaParteJudicial", "Segunda Parte, Título I, Sección III-IV y Título II: Poder Judicial y Gobiernos de Provincia")
    return ("PrimeraParteCapI", "")


def sort_key(key: str) -> tuple[int, int, str]:
    if key == "preambulo":
        return (0, 0, "")
    if key == "a14_bis":
        return (1, 14, "bis")
    if key.startswith("a"):
        return (1, int(key[1:]), "")
    if key.startswith("t"):
        return (2, int(key[1:]), "")
    return (3, 0, key)


MODULES = [
    ("PrimeraParteCapI", "primeraParteCapI"),
    ("PrimeraParteCapII", "primeraParteCapII"),
    ("SegundaParteLegislativo", "segundaParteLegislativo"),
    ("SegundaParteEjecutivo", "segundaParteEjecutivo"),
    ("SegundaParteJudicial", "segundaParteJudicial"),
    ("Transitorias", "transitorias"),
]


def main() -> int:
    CONST_DIR.mkdir(parents=True, exist_ok=True)
    for f in CONST_DIR.glob("*.lean"):
        f.unlink()

    # Load available parsed snapshots in chronological order
    raw_snaps: dict[int, dict[str, str]] = {}
    for p in sorted(PARSED_DIR.glob("*.json")):
        d = json.loads(p.read_text(encoding="utf-8"))
        raw_snaps[int(d["year"])] = d["provisions"]

    # Build timeline: (day, lean_source, label, provisions_dict)
    timeline: list[tuple[int, str, str, dict[str, str]]] = []
    if 1853 in raw_snaps:
        timeline.append((18530501, ".convencion 1853", "1853", raw_snaps[1853]))
    if 1860 in raw_snaps:
        timeline.append((18600925, ".convencion 1860", "1860", raw_snaps[1860]))
    if 1866 in raw_snaps:
        timeline.append((18660912, ".convencion 1866", "1866", raw_snaps[1866]))
    if 1898 in raw_snaps:
        timeline.append((18980315, ".convencion 1898", "1898", raw_snaps[1898]))

    # Track the latest pre-1949 constitutional state for the 1956 repeal restoration
    pre1949 = timeline[-1][3] if timeline else {}

    if 1949 in raw_snaps:
        timeline.append((19490311, ".convencion 1949", "1949", raw_snaps[1949]))
        # 1956 proclamation repealed the 1949 Constitution and restored the 1853-1898 text
        timeline.append((19560427, ".proclama 1956", "1956", pre1949))
    if 1957 in raw_snaps:
        timeline.append((19571024, ".convencion 1957", "1957", raw_snaps[1957]))
    if 1994 in raw_snaps:
        timeline.append((19940822, ".convencion 1994", "1994", raw_snaps[1994]))

    all_keys = sorted(
        {k for _, _, _, provs in timeline for k in provs.keys()},
        key=sort_key,
    )

    buckets: dict[str, list[tuple[str, str]]] = {m: [] for m, _ in MODULES}
    total_edits = 0

    for key in all_keys:
        adopted = timeline[0][3].get(key)
        cur = adopted
        edits_lean: list[str] = []

        for day, src_lean, label, provs in timeline[1:]:
            nxt = provs.get(key)
            if cur == nxt:
                continue
            if cur is None and nxt is not None:
                edits_lean.append(f"    ⟨{src_lean}, {lean_str(label)}, {day}, .create law!{lean_str(nxt)}⟩")
            elif cur is not None and nxt is None:
                edits_lean.append(f"    ⟨{src_lean}, {lean_str(label)}, {day}, .omit⟩")
            else:
                assert cur is not None and nxt is not None
                pos, old_m, new_m = utf8_splice_diff(cur, nxt)
                edits_lean.append(
                    f"    ⟨{src_lean}, {lean_str(label)}, {day}, .splice {pos} law!{lean_str(old_m)} law!{lean_str(new_m)}⟩"
                )
            cur = nxt
            total_edits += 1

        today = cur
        mod_name, chap_label = chapter_info(key)

        adopted_s = f"some law!{lean_str(adopted)}" if adopted is not None else "none"
        today_s = f"some law!{lean_str(today)}" if today is not None else "none"
        edits_s = "[]" if not edits_lean else "[\n" + ",\n".join(edits_lean) + "\n  ]"

        defn = (
            f"def {key} : Article where\n"
            f"  id := {lean_str(art_id_str(key))}\n"
            f"  title := {lean_str(art_title(key))}\n"
            f"  chapter := {lean_str(chap_label)}\n"
            f"  adopted := {adopted_s}\n"
            f"  edits := {edits_s}\n"
            f"  today := {today_s}\n\n"
            f"theorem {key}_ok : {key}.ok = true := by decide +kernel\n"
            f"theorem {key}_accounted : {key}.accounted = true := by decide +kernel\n"
        )
        buckets[mod_name].append((key, defn))

    for mod_name, list_name in MODULES:
        items = buckets[mod_name]
        lines = [
            "import ArgLean.Kernel.Syntax",
            "import ArgLean.Kernel.History",
            "",
            "namespace ArgLean",
            "",
        ]
        for _, defn in items:
            lines.append(defn)
        id_list = ", ".join(k for k, _ in items)
        lines.append(f"def {list_name} : List Article := [{id_list}]")
        lines.append("")
        lines.append("end ArgLean")
        lines.append("")
        (CONST_DIR / f"{mod_name}.lean").write_text("\n".join(lines), encoding="utf-8")

    const_lines = [
        *[f"import ArgLean.Const.{m}" for m, _ in MODULES],
        "",
        "namespace ArgLean",
        "",
        f"/-- All {len(all_keys)} provisions of the Constitución de la Nación Argentina (1853–1994). -/",
        "def constitution : List Article :=",
        "  " + " ++ ".join(ln for _, ln in MODULES),
        "",
        "/-- Every provision replays byte-for-byte from 1853 to 1994 inside Lean's kernel. -/",
        "theorem all_ok : constitution.all Article.ok = true := by",
        "  simp only [constitution, " + ", ".join(ln for _, ln in MODULES) + ", List.cons_append, List.nil_append, List.all_cons, List.all_nil, Bool.and_true,",
        "    " + ", ".join(f"{k}_ok" for k in all_keys) + "]",
        "",
        "/-- Every byte of today's 1994 text is traced back to 1853 or an exact reform edit. -/",
        "theorem all_accounted : constitution.all Article.accounted = true := by",
        "  simp only [constitution, " + ", ".join(ln for _, ln in MODULES) + ", List.cons_append, List.nil_append, List.all_cons, List.all_nil, Bool.and_true,",
        "    " + ", ".join(f"{k}_accounted" for k in all_keys) + "]",
        "",
        "end ArgLean",
        "",
    ]
    (ROOT / "ArgLean" / "Const.lean").write_text("\n".join(const_lines), encoding="utf-8")

    print(f"Generated {len(all_keys)} provisions and {total_edits} edits across {len(MODULES)} modules.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
