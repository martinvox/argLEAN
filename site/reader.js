const el = id => document.getElementById(id);
const create = (tag, text = "") => {
  const node = document.createElement(tag);
  node.textContent = text;
  return node;
};
const years = DATA.years;
const versions = DATA.snapshots;
const fold = s => s.normalize("NFD").replace(/[\u0300-\u036f]/g, "").toLowerCase();
const label = key => {
  if (key === "preambulo") return "Preámbulo";
  if (key.startsWith("dt1949_")) return "Transitoria " + key.split("_")[1] + "ª de 1949";
  if (key.startsWith("t")) return "Transitoria " + key.slice(1) + "ª";
  return "Artículo " + key.slice(1).replace("_", " ");
};
const source = year => {
  if (year === "1994") return "InfoLEG · Ley 24.430";
  if (year === "1956") return "Restauración simulada del texto de 1898";
  if (["1866", "1898"].includes(year)) return "Texto reconstruido";
  return "Transcripción de Wikisource";
};

function show(section) {
  for (const tab of document.querySelectorAll(".tab")) {
    const active = section === tab.dataset.tab;
    tab.classList.toggle("active", active);
    tab.setAttribute("aria-pressed", String(active));
    el("tab-" + tab.dataset.tab).hidden = !active;
  }
  if (document.querySelector("nav").getBoundingClientRect().top <= 0) {
    window.scrollTo(0, document.querySelector("header").offsetHeight);
  }
}
for (const tab of document.querySelectorAll(".tab")) tab.onclick = () => show(tab.dataset.tab);

const year = el("browse-year"), search = el("browse-q"), quick = el("quick");
const left = el("cmp-a"), right = el("cmp-b"), provision = el("cmp-prov");
for (const y of years) {
  for (const [select, initial] of [[year,"1994"],[left,"1956"],[right,"1957"]]) {
    const suffix = y === "1956" ? " · restauración" : ["1866","1898"].includes(y) ? " · reconstrucción" : "";
    select.add(new Option(y + suffix, y, false, y === initial));
  }
}
for (const key of new Set([...Object.keys(versions["1994"].provisions), ...Object.keys(versions["1949"].provisions)])) {
  provision.add(new Option(label(key), key, false, key === "a14_bis"));
}

function readable(y, key, text) {
  const lengths = y === "1994" && DATA.paragraphLengths[key];
  if (!lengths || !text) return text;
  let pos = 0;
  return lengths.map(n => {
    const line = text.slice(pos, pos + n);
    pos += n + 1;
    return line;
  }).join("\n\n");
}

function compare() {
  for (const [side, y] of [["a", left.value], ["b", right.value]]) {
    el("cmp-title-" + side).textContent = y + " · " + label(provision.value);
    el("cmp-text-" + side).textContent = readable(y, provision.value, versions[y].provisions[provision.value]) ||
      "Esta disposición no figura en la versión seleccionada.";
  }
}
left.onchange = right.onchange = provision.onchange = compare;
compare();

function selectKey(key) {
  document.querySelector("#toc .current")?.classList.remove("current");
  el("link-" + key)?.classList.add("current");
  quick.value = key;
}
function go(key) {
  selectKey(key);
  el("text-" + key)?.scrollIntoView({block:"start"});
}
quick.onchange = () => go(quick.value);

function highlight(node, text, q) {
  if (!q) { node.textContent = text; return; }
  const clean = fold(text).replaceAll("\n", " ");
  let start = 0, at;
  while ((at = clean.indexOf(q, start)) !== -1) {
    node.append(text.slice(start, at), create("mark", text.slice(at, at + q.length)));
    start = at + q.length;
  }
  node.append(text.slice(start));
}

const list = el("browse-list"), toc = el("toc");
function browse() {
  const y = year.value, snap = versions[y];
  const q = fold(search.value.trim());
  const number = q.match(/^(?:art(?:iculo|\.)?\s*)?(\d+)(?:\s*(bis))?$/);
  const exact = number && number[1].length <= 3 ? "a" + number[1] + (number[2] ? "_bis" : "") : null;
  list.replaceChildren();
  toc.replaceChildren();
  quick.replaceChildren();
  el("edition").textContent = y + " · " + source(y);
  for (const [key, text] of Object.entries(snap.provisions)) {
    if (exact ? key !== exact : q && !fold(label(key) + " " + text).includes(q)) continue;
    const link = create("button", label(key));
    link.id = "link-" + key;
    link.onclick = () => go(key);
    toc.append(link);
    quick.add(new Option(label(key), key));
    const card = create("article");
    card.id = "text-" + key;
    const title = create("h3", label(key));
    const button = create("button", "Comparar ⇄");
    button.setAttribute("aria-label", "Comparar " + label(key));
    button.onclick = () => {
      left.value = years[Math.max(0, years.indexOf(y) - 1)];
      right.value = y === years[0] ? years[1] : y;
      provision.value = key;
      compare();
      show("compare");
    };
    title.append(button);
    const paragraph = create("p");
    highlight(paragraph, readable(y, key, text), exact ? "" : q);
    card.append(title, paragraph);
    list.append(card);
  }
  const count = quick.length;
  el("browse-count").textContent = q ? count + " de " + snap.count + " disposiciones" : snap.count + " disposiciones";
  quick.disabled = !count;
  if (!count) list.append(create("p", "No encontramos coincidencias. Probá con otra palabra o cambiá de año."));
  if (count) selectKey(quick.value);
  toc.scrollTop = 0;
  if (document.querySelector("nav").getBoundingClientRect().top <= 0) {
    window.scrollTo(0, document.querySelector("header").offsetHeight);
  }
}
year.onchange = search.oninput = browse;
browse();

let size = 108;
function resize(delta) {
  size = Math.min(148, Math.max(88, size + delta));
  document.documentElement.style.setProperty("--read", (size / 100) + "rem");
  el("smaller").disabled = size === 88;
  el("larger").disabled = size === 148;
}
el("smaller").onclick = () => resize(-10);
el("larger").onclick = () => resize(10);

for (const [i, f] of DATA.findings.entries()) {
  const article = create("article");
  const title = create("h3", f.title);
  title.append(create("small", f.badge));
  article.append(title, create("p", f.summary));
  for (const key of f.articles) {
    const button = create("button", f.year + " · " + label(key));
    button.dataset.jump = key;
    button.className = "jump";
    button.onclick = () => {
      year.value = f.year;
      search.value = "";
      browse();
      show("browse");
      go(key);
      const link = el("link-" + key);
      toc.scrollTop = link.offsetTop - toc.offsetTop;
    };
    article.append(button);
  }
  if (i === 0) article.append(el("calculator"));
  el("findings").append(article);
}
const fields = ["leader","second","total"].map(el);
function calculate() {
  const values = fields.map(f => f.value.trim());
  const result = values.every(v => /^[0-9]+$/.test(v)) ? firstRound(...values) : null;
  el("result").textContent = result === null
    ? "Ingresá cantidades enteras compatibles con el total, de mayor a menor."
    : result ? "La primera fórmula alcanza el umbral para ganar en primera vuelta."
             : "La primera fórmula no alcanza el umbral para ganar en primera vuelta.";
}
fields.forEach(f => f.oninput = calculate);
calculate();

el("stats").textContent = "El proyecto registra " + years.length + " versiones y " + DATA.edits +
  " cambios de texto. Estos incluyen diferencias de ortografía, formato y numeración. No equivalen a reformas legislativas.";
for (const [name, entry] of Object.entries(DATA.manifest)) {
  const row = create("details");
  const origin = entry.tier === "official" ? "InfoLEG · Ley 24.430" : "Wikisource";
  row.append(create("summary", name.split("_")[0] + " · " + origin));
  const link = create("a", "Consultar fuente ↗");
  link.href = entry.revid ? "https://es.wikisource.org/w/index.php?oldid=" + entry.revid : entry.source;
  link.target = "_blank";
  link.rel = "noopener";
  row.append(link, create("p", entry.bytes.toLocaleString("es-AR") + " bytes · " + entry.encoding),
    create("code", "SHA-256 · " + entry.sha256));
  el("sources").append(row);
}

// Keep the index aligned while reading long provisions.
let scheduled = false;
window.addEventListener("scroll", () => {
  if (scheduled || el("tab-browse").hidden) return;
  scheduled = true;
  requestAnimationFrame(() => {
    scheduled = false;
    if (el("tab-browse").hidden) return;
    const active = Array.from(list.children).find(node => node.getBoundingClientRect().bottom > 100);
    if (!active?.id) return;
    const key = active.id.slice(5);
    if (key === quick.value) return;
    selectKey(key);
    const link = el("link-" + key);
    const top = link.offsetTop - toc.offsetTop;
    if (top < toc.scrollTop || top + link.offsetHeight > toc.scrollTop + toc.clientHeight) {
      toc.scrollTop = top - toc.clientHeight / 2;
    }
  });
}, {passive:true});
