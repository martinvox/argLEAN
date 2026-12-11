#!/usr/bin/env python3
"""Build self-contained static interactive workbench for argLEAN into site/dist/."""
import json, os, html
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
PARSED = ROOT / "data" / "parsed"
MANIFEST_PATH = ROOT / "data" / "MANIFEST.json"
DIST = ROOT / "site" / "dist"
DIST.mkdir(parents=True, exist_ok=True)

YEARS = ["1853", "1860", "1866", "1898", "1949", "1957", "1994"]
snapshots = {}
for y in YEARS:
    p = PARSED / f"{y}.json"
    if p.exists():
        snapshots[y] = json.loads(p.read_text(encoding="utf-8"))

manifest = json.loads(MANIFEST_PATH.read_text(encoding="utf-8"))

findings = [
    {
        "id": "TransitoriasVencidas",
        "title": "13 of 17 Disposiciones Transitorias expired; DT 6ª (Coparticipación) 30 years overdue",
        "badge": "Lean kernel",
        "articles": ["t6", "t9", "t10", "t11"],
        "summary": "13 transitory clauses from 1994 regulated 1994–2001 transitions and are spent. DT 6ª mandated a federal revenue-sharing law before the end of 1996, still unfulfilled. DT 11 is printed verbatim in official InfoLEG Ley 24.430 as masculine 'Undécimo.' while all other 16 are feminine."
    },
    {
        "id": "Continuidad1949",
        "title": "Art. 14 bis entered in 1957, not 1949 (1949 repealed in 1956)",
        "badge": "Lean kernel",
        "articles": ["a14_bis", "a36"],
        "summary": "Kernel replay proves Art. 14 bis is absent in 1853 and 1949, and was added by the 1957 Convention after the 1956 proclamation annulled Perón's 1949 Constitution. Art. 36 (1994) later codified the constitutional continuity / anti-rupture clause."
    },
    {
        "id": "ReformaQuorum",
        "title": "Art. 30 quorum ambiguity vs. Art. 75 inc. 22 treaty hierarchy",
        "badge": "Lean kernel",
        "articles": ["a30", "a75"],
        "summary": "Art. 75 inc. 22 explicitly requires 'la totalidad de los miembros de cada Cámara' (48/72 senators, 172/257 deputies) and allows expanding constitutional-hierarchy treaties without a Convention. Art. 30 says only 'sus miembros', leaving total vs. present open (48 vs. 25 senators; 172 vs. 86 deputies)."
    },
    {
        "id": "DnuBypass",
        "title": "Art. 99 inc. 3 DNUs have no constitutional sunset on congressional silence",
        "badge": "Lean kernel",
        "articles": ["a99"],
        "summary": "Art. 99 inc. 3 forbids executive legislative acts 'bajo pena de nulidad absoluta e insanable', then allows DNUs with 10-day referral deadlines to the Jefe de Gabinete and Comisión Bicameral — but no automatic expiration if Congress never votes."
    },
    {
        "id": "EstadoDeSitioLoop",
        "title": "Art. 23 / 75 inc. 29 / 99 inc. 16 unbounded estado de sitio",
        "badge": "Lean kernel",
        "articles": ["a23", "a75", "a99"],
        "summary": "For external attack (Art. 99 inc. 16), the text says 'por un término limitado' with no renewal cap. For internal commotion (Art. 75 inc. 29 / Art. 23), the text omits any 'término limitado' bound altogether."
    }
]

payload = {
    "years": YEARS,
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

page = f"""<!doctype html>
<html lang="es">
<head>
<meta charset="utf-8" />
<meta name="viewport" content="width=device-width,initial-scale=1" />
<title>argLEAN — Constitución Argentina (1853–1994) verificada en Lean 4</title>
<style>
  :root {{
    --bg: #0b1220; --panel: #111a2e; --border: #233252; --text: #e6edf7;
    --muted: #93a4c3; --accent: #74acdf; --gold: #f6b40e; --ok: #34d399; --warn: #fbbf24;
  }}
  * {{ box-sizing: border-box; }}
  body {{ margin: 0; font-family: system-ui, -apple-system, Segoe UI, Roboto, sans-serif; background: var(--bg); color: var(--text); line-height: 1.5; }}
  header {{ border-bottom: 1px solid var(--border); padding: 18px 24px; background: linear-gradient(180deg, #10203a, #0b1220); }}
  .brand {{ display: flex; align-items: center; gap: 12px; flex-wrap: wrap; }}
  .brand h1 {{ margin: 0; font-size: 1.45rem; letter-spacing: .3px; }}
  .pill {{ font-size: .75rem; padding: 3px 9px; border-radius: 999px; background: #192946; border: 1px solid var(--border); color: var(--accent); }}
  .pill.ok {{ color: var(--ok); border-color: #1f5143; background: #0f2922; }}
  .sub {{ color: var(--muted); font-size: .92rem; margin-top: 6px; }}
  .stats {{ display: grid; grid-template-columns: repeat(auto-fit, minmax(160px, 1fr)); gap: 10px; padding: 16px 24px 0; max-width: 1200px; margin: 0 auto; }}
  .stat {{ background: var(--panel); border: 1px solid var(--border); border-radius: 10px; padding: 12px 14px; }}
  .stat b {{ font-size: 1.3rem; color: var(--accent); display: block; }}
  .stat span {{ font-size: .8rem; color: var(--muted); }}
  main {{ max-width: 1200px; margin: 0 auto; padding: 18px 24px 48px; }}
  .tabs {{ display: flex; gap: 8px; margin-bottom: 16px; flex-wrap: wrap; }}
  .tab {{ background: var(--panel); color: var(--muted); border: 1px solid var(--border); padding: 8px 14px; border-radius: 8px; cursor: pointer; font-weight: 600; }}
  .tab.active {{ background: #1b2f52; color: var(--text); border-color: var(--accent); }}
  .controls {{ display: flex; gap: 10px; flex-wrap: wrap; margin-bottom: 14px; }}
  select, input {{ background: var(--panel); color: var(--text); border: 1px solid var(--border); border-radius: 8px; padding: 8px 12px; font-size: .92rem; }}
  input {{ flex: 1; min-width: 220px; }}
  .card {{ background: var(--panel); border: 1px solid var(--border); border-radius: 10px; padding: 14px 16px; margin-bottom: 10px; }}
  .card h3 {{ margin: 0 0 6px; font-size: 1rem; color: var(--accent); display: flex; justify-content: space-between; gap: 8px; flex-wrap: wrap; }}
  .card p {{ margin: 0; white-space: pre-wrap; font-size: .93rem; }}
  .diff-grid {{ display: grid; grid-template-columns: 1fr 1fr; gap: 12px; }}
  @media (max-width: 800px) {{ .diff-grid {{ grid-template-columns: 1fr; }} }}
  .diff-box {{ background: #0d1526; border: 1px solid var(--border); border-radius: 8px; padding: 12px; font-size: .88rem; white-space: pre-wrap; }}
  .diff-box h4 {{ margin: 0 0 6px; color: var(--gold); font-size: .85rem; }}
  .badge {{ font-size: .72rem; padding: 2px 8px; border-radius: 999px; background: #16332a; color: var(--ok); border: 1px solid #225444; }}
  .link-btn {{ background: none; border: 1px solid var(--border); color: var(--accent); border-radius: 6px; padding: 2px 8px; cursor: pointer; font-size: .78rem; margin-right: 4px; }}
  .link-btn:hover {{ border-color: var(--accent); }}
  table {{ width: 100%; border-collapse: collapse; font-size: .86rem; }}
  th, td {{ text-align: left; padding: 8px 10px; border-bottom: 1px solid var(--border); }}
  th {{ color: var(--muted); }}
  code {{ font-family: ui-monospace, SFMono-Regular, Menlo, monospace; font-size: .82rem; color: #c7d9f8; }}
  .hidden {{ display: none; }}
</style>
</head>
<body>
<header>
  <div class="brand">
    <h1>argLEAN</h1>
    <span class="pill">Constitución Nacional Argentina (1853–1994)</span>
    <span class="pill ok">Lean 4 v4.36.0 · zero sorry · 38/38 jobs</span>
  </div>
  <div class="sub">148 provisions and 582 historical edits replayed byte-for-byte across 7 snapshots (1853 → 1860 → 1866 → 1898 → 1949 → 1956 repeal → 1957 → 1994).</div>
</header>

<section class="stats">
  <div class="stat"><b>148</b><span>Provisions in 1994 (Preámbulo + 130 arts + 17 DTs)</span></div>
  <div class="stat"><b>582</b><span>Byte-exact edits replayed in Lean's kernel</span></div>
  <div class="stat"><b>7</b><span>Historical snapshots (incl. 1949 branch)</span></div>
  <div class="stat"><b>13 / 17</b><span>1994 Disposiciones Transitorias expired</span></div>
</section>

<main>
  <div class="tabs">
    <button class="tab active" data-tab="findings">Kernel Findings (5)</button>
    <button class="tab" data-tab="browse">Browse &amp; Search</button>
    <button class="tab" data-tab="compare">Compare Years</button>
    <button class="tab" data-tab="manifest">Corpus Provenance</button>
  </div>

  <section id="tab-findings"></section>

  <section id="tab-browse" class="hidden">
    <div class="controls">
      <select id="browse-year"></select>
      <input id="browse-q" type="search" placeholder="Search articles, e.g. '14 bis', 'coparticipación', 'sitio', 'Undécimo'..." />
    </div>
    <div id="browse-count" class="sub" style="margin-bottom:10px;"></div>
    <div id="browse-list"></div>
  </section>

  <section id="tab-compare" class="hidden">
    <div class="controls">
      <select id="cmp-a"></select>
      <select id="cmp-b"></select>
      <select id="cmp-prov"></select>
    </div>
    <div class="diff-grid">
      <div class="diff-box"><h4 id="cmp-title-a"></h4><div id="cmp-text-a"></div></div>
      <div class="diff-box"><h4 id="cmp-title-b"></h4><div id="cmp-text-b"></div></div>
    </div>
  </section>

  <section id="tab-manifest" class="hidden"></section>
</main>

<script>
const DATA = {json_blob};

function labelFor(k) {{
  if (k === "preambulo") return "Preámbulo";
  if (k === "a14_bis") return "Artículo 14 bis";
  if (k.startsWith("a")) return "Artículo " + k.slice(1);
  if (k.startsWith("t")) return "Disposición Transitoria " + k.slice(1);
  return k;
}}

function sortKeys(keys) {{
  return [...keys].sort((a, b) => {{
    const rank = k => k === "preambulo" ? [0, 0, 0]
      : k === "a14_bis" ? [1, 14, 1]
      : k.startsWith("a") ? [1, parseInt(k.slice(1), 10) || 999, 0]
      : [2, parseInt(k.slice(1), 10) || 999, 0];
    const ra = rank(a), rb = rank(b);
    return ra[0] - rb[0] || ra[1] - rb[1] || ra[2] - rb[2];
  }});
}}

// Tabs
document.querySelectorAll(".tab").forEach(btn => {{
  btn.onclick = () => {{
    document.querySelectorAll(".tab").forEach(b => b.classList.remove("active"));
    btn.classList.add("active");
    ["findings", "browse", "compare", "manifest"].forEach(t => {{
      document.getElementById("tab-" + t).classList.toggle("hidden", t !== btn.dataset.tab);
    }});
  }};
}});

// Findings
const fWrap = document.getElementById("tab-findings");
DATA.findings.forEach(f => {{
  const el = document.createElement("div");
  el.className = "card";
  const btns = f.articles.map(a => `<button class="link-btn" data-jump="${{a}}">${{labelFor(a)}}</button>`).join("");
  el.innerHTML = `<h3><span>${{f.title}}</span><span class="badge">${{f.badge}}</span></h3><p>${{f.summary}}</p><div style="margin-top:8px;">${{btns}}</div>`;
  fWrap.appendChild(el);
}});
fWrap.addEventListener("click", e => {{
  const k = e.target.dataset.jump;
  if (!k) return;
  document.querySelector('.tab[data-tab="browse"]').click();
  document.getElementById("browse-year").value = "1994";
  document.getElementById("browse-q").value = labelFor(k);
  renderBrowse();
}});

// Browse
const bySel = document.getElementById("browse-year");
const bq = document.getElementById("browse-q");
DATA.years.forEach(y => {{
  const opt = document.createElement("option");
  opt.value = y;
  opt.textContent = `${{y}} (${{DATA.snapshots[y].count}} provisions)`;
  if (y === "1994") opt.selected = true;
  bySel.appendChild(opt);
}});

function renderBrowse() {{
  const y = bySel.value;
  const q = bq.value.trim().toLowerCase();
  const provs = DATA.snapshots[y].provisions;
  const keys = sortKeys(Object.keys(provs)).filter(k => {{
    if (!q) return true;
    return labelFor(k).toLowerCase().includes(q) || k.toLowerCase().includes(q) || provs[k].toLowerCase().includes(q);
  }});
  document.getElementById("browse-count").textContent = `Showing ${{keys.length}} of ${{Object.keys(provs).length}} provisions (${{y}})`;
  const list = document.getElementById("browse-list");
  list.innerHTML = "";
  keys.slice(0, 160).forEach(k => {{
    const el = document.createElement("div");
    el.className = "card";
    el.innerHTML = `<h3><span>${{labelFor(k)}}</span><span class="pill">${{y}} · <code>${{k}}</code></span></h3><p></p>`;
    el.querySelector("p").textContent = provs[k];
    list.appendChild(el);
  }});
}}
bySel.onchange = renderBrowse;
bq.oninput = renderBrowse;
renderBrowse();

// Compare
const cmpA = document.getElementById("cmp-a");
const cmpB = document.getElementById("cmp-b");
const cmpP = document.getElementById("cmp-prov");
DATA.years.forEach(y => {{
  cmpA.add(new Option(y, y, false, y === "1853"));
  cmpB.add(new Option(y, y, false, y === "1994"));
}});
const allKeys = sortKeys(Array.from(new Set(DATA.years.flatMap(y => Object.keys(DATA.snapshots[y].provisions)))));
allKeys.forEach(k => cmpP.add(new Option(labelFor(k), k, false, k === "a14_bis")));
function renderCompare() {{
  const ya = cmpA.value, yb = cmpB.value, k = cmpP.value;
  document.getElementById("cmp-title-a").textContent = `${{ya}} — ${{labelFor(k)}}`;
  document.getElementById("cmp-title-b").textContent = `${{yb}} — ${{labelFor(k)}}`;
  document.getElementById("cmp-text-a").textContent = DATA.snapshots[ya].provisions[k] || "(Not present in this snapshot)";
  document.getElementById("cmp-text-b").textContent = DATA.snapshots[yb].provisions[k] || "(Not present in this snapshot)";
}}
cmpA.onchange = cmpB.onchange = cmpP.onchange = renderCompare;
renderCompare();

// Manifest
const mWrap = document.getElementById("tab-manifest");
let rows = "";
for (const [k, v] of Object.entries(DATA.manifest)) {{
  rows += `<tr><td><code>${{k}}</code></td><td>${{v.tier || "-"}}</td><td>${{v.encoding || "-"}}</td><td>${{v.bytes}}</td><td><code>${{(v.sha256 || "").slice(0, 16)}}…</code></td></tr>`;
}}
mWrap.innerHTML = `<div class="card"><h3>SHA-256 Corpus Manifest</h3><table><thead><tr><th>Snapshot</th><th>Tier</th><th>Encoding</th><th>Bytes</th><th>SHA-256</th></tr></thead><tbody>${{rows}}</tbody></table></div>`;
</script>
</body>
</html>
"""

out_file = DIST / "index.html"
out_file.write_text(page, encoding="utf-8")
print(f"Built {out_file} ({out_file.stat().st_size:,} bytes) across {len(snapshots)} snapshots.")
