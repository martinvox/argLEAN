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

function shareLinks(container, title, hash) {
  const url = new URL(hash, location.protocol === "file:" ? "https://martinvox.github.io/argLEAN/" : location.href);
  const copy = create("button", "Copiar enlace");
  copy.setAttribute("aria-live", "polite");
  copy.onclick = async () => {
    try {
      await navigator.clipboard.writeText(url.href);
      copy.textContent = "Enlace copiado";
      setTimeout(() => copy.textContent = "Copiar enlace", 2000);
    } catch {
      window.prompt("Copiá este enlace", url.href);
    }
  };
  const x = create("a", "Compartir en X ↗");
  x.href = "https://x.com/intent/post?" + new URLSearchParams({text: title + " · argLEAN", url: url.href});
  x.target = "_blank";
  x.rel = "noopener";
  container.replaceChildren(copy, x);
}

const year = el("browse-year"), search = el("browse-q"), quick = el("quick");
const left = el("cmp-a"), right = el("cmp-b"), provision = el("cmp-prov");
for (const y of years) {
  for (const [select, initial] of [[year,"1994"],[left,"1956"],[right,"1957"]]) {
    const suffix = y === "1956" ? " · restauración" : ["1866","1898"].includes(y) ? " · reconstrucción" : "";
    select.add(new Option(y + suffix, y, false, y === initial));
  }
}
const keys = new Set([...Object.keys(versions["1994"].provisions), ...Object.keys(versions["1949"].provisions)]);
for (const key of keys) {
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
  const hash = "#comparar/" + [left.value, right.value, provision.value].join("/");
  history.replaceState(null, "", hash);
  shareLinks(el("share-comparison"), label(provision.value) + " · " + left.value + " y " + right.value, hash);
}
left.onchange = right.onchange = provision.onchange = compare;

function selectKey(key) {
  document.querySelector("#toc .current")?.classList.remove("current");
  el("link-" + key)?.classList.add("current");
  quick.value = key;
}
function go(key) {
  selectKey(key);
  history.replaceState(null, "", "#constitucion/" + year.value + "/" + key);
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
      const index = Math.max(1, years.indexOf(y));
      location.hash = "comparar/" + [years[index - 1], years[index], key].join("/");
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
year.onchange = search.oninput = () => {
  history.replaceState(null, "", "#constitucion/" + year.value);
  browse();
};

let size = 108;
function resize(delta) {
  size = Math.min(148, Math.max(88, size + delta));
  document.documentElement.style.setProperty("--read", (size / 100) + "rem");
  el("smaller").disabled = size === 88;
  el("larger").disabled = size === 148;
}
el("smaller").onclick = () => resize(-10);
el("larger").onclick = () => resize(10);

const evidence = {math:"Demostración matemática", text:"Verificación textual", model:"Modelo con supuestos"};
const election = "primera-vuelta";
const fields = ["leader","second","total"].map(el);
const voteShare = create("div");
const voteTitle = DATA.findings.find(f => f.slug === election).title;
for (const f of DATA.findings) {
  const hash = "#hallazgos/" + f.slug;
  const badge = create("small", evidence[f.kind]);
  badge.className = "badge " + f.kind;
  const item = create("li");
  const question = create("a");
  question.href = hash;
  question.append(create("span", f.title), badge.cloneNode(true));
  item.append(question);
  el("questions").append(item);

  const article = create("article");
  article.id = "finding-" + f.slug;
  const title = create("h3", f.title);
  title.append(badge);
  article.append(title, create("p", f.summary));
  for (const key of f.articles) {
    const link = create("a", f.year + " · " + label(key));
    link.className = "jump";
    link.href = "#constitucion/" + f.year + "/" + key;
    article.append(link);
  }
  const actions = create("div");
  const proof = create("a", "Ver código en Lean ↗");
  proof.href = f.proof;
  proof.target = "_blank";
  proof.rel = "noopener";
  const share = f.slug === election ? voteShare : create("div");
  actions.className = share.className = "actions";
  if (f.slug === election) {
    article.append(el("calculator"));
    el("proof-source").href = f.proof;
  } else {
    shareLinks(share, f.title, hash);
  }
  actions.append(proof, share);
  article.append(actions);
  el("findings").append(article);
}

const electionHash = "#hallazgos/" + election;
function calculate() {
  const values = fields.map(f => f.value.trim());
  const result = values.every(v => /^[0-9]{1,16}$/.test(v)) ? firstRound(...values) : null;
  el("result").textContent = result === null
    ? "Ingresá cantidades enteras compatibles con el total, de mayor a menor."
    : result ? "La primera fórmula alcanza el umbral para ganar en primera vuelta."
             : "La primera fórmula no alcanza el umbral para ganar en primera vuelta.";
  const hash = result === null || fields.every(f => f.value === f.defaultValue)
    ? electionHash : electionHash + "/" + values.join("/");
  voteShare.hidden = result === null;
  shareLinks(voteShare, voteTitle, hash);
  if (location.hash.split("/")[1] === election) history.replaceState(null, "", hash);
}
fields.forEach(f => f.oninput = calculate);

const percentage = n => (n / 100).toFixed(2).replace(".", ",") + " %";
const outcome = (a, b) => firstRound(a, b, 10000) ? "Primera vuelta" : "Balotaje";
function demo(a) {
  el("demo-leader").textContent = percentage(a);
  el("demo-result").textContent = outcome(a, 3500);
  el("demo-link").href = a === 4500 ? electionHash : electionHash + "/4501/3500/10000";
  el("demo-vote").textContent = a === 4500 ? "Sumar un voto" : "Restar un voto";
  el("demo-vote").onclick = () => demo(a === 4500 ? 4501 : 4500);
}
demo(4500);
for (const [a, b] of [[4500,3500],[4501,3500],[4500,3499],[4000,3000]]) {
  const row = el("examples").insertRow();
  row.insertCell().textContent = percentage(a);
  row.insertCell().textContent = percentage(b);
  const link = create("a", outcome(a, b) + " →");
  link.href = electionHash + "/" + [a,b,10000].join("/");
  row.insertCell().append(link);
}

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

function navigate() {
  const [route, a, b, c, d] = location.hash.slice(1).split("/");
  const tabs = Array.from(document.querySelectorAll(".tab"));
  const section = tabs.some(t => t.hash === "#" + route) ? route : "inicio";
  for (const tab of tabs) {
    const active = tab.hash === "#" + section;
    tab.setAttribute("aria-current", active ? "page" : "false");
    el("tab-" + tab.hash.slice(1)).hidden = !active;
  }
  const target = el("tab-" + section);
  if (section === "hallazgos") {
    const selected = el("finding-" + a);
    el("all-findings").hidden = !!selected;
    el("back-findings").hidden = !selected;
    for (const article of el("findings").children) article.hidden = selected && article !== selected;
    const values = [b, c, d];
    const preset = a === election && values.every(v => /^[0-9]{1,16}$/.test(v));
    fields.forEach((field, i) => field.value = preset ? values[i] : field.defaultValue);
    calculate();
  } else if (section === "comparar") {
    left.value = years.includes(a) ? a : "1956";
    right.value = years.includes(b) ? b : "1957";
    provision.value = keys.has(c) ? c : "a14_bis";
    compare();
  } else if (section === "constitucion") {
    year.value = years.includes(a) ? a : "1994";
    search.value = "";
    browse();
  }
  const article = section === "constitucion" && el("text-" + b);
  const focus = article || target;
  focus.tabIndex = -1;
  focus.focus({preventScroll:true});
  window.scrollTo(0, section === "inicio" ? 0 : document.querySelector("header").offsetHeight);
  if (article) {
    go(b);
    toc.scrollTop = el("link-" + b).offsetTop - toc.offsetTop;
  }
}
window.addEventListener("hashchange", navigate);
navigate();

// Keep the index aligned while reading long provisions.
let scheduled = false;
window.addEventListener("scroll", () => {
  if (scheduled || el("tab-constitucion").hidden) return;
  scheduled = true;
  requestAnimationFrame(() => {
    scheduled = false;
    if (el("tab-constitucion").hidden) return;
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
