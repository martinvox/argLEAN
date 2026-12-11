import { execFileSync } from "node:child_process";
import { readFileSync } from "node:fs";
import assert from "node:assert/strict";
import { firstRound } from "../site/election.mjs";

const html = readFileSync("site/dist/index.html", "utf8");
assert.ok(html.includes(readFileSync("site/election.mjs", "utf8")));
const data = JSON.parse(html.match(/^const DATA = (.*);$/m)[1]);
const lines = execFileSync("lake", ["env", "lean", "--run", "tools/Export.lean"],
  { encoding: "utf8", maxBuffer: 4 * 1024 * 1024 }).trim().split("\n").map(line => JSON.parse(line));
const id = key => key === "preambulo" ? "Preámbulo" : key.startsWith("dt1949_") ?
  "DT 1949 " + key.split("_")[1] : key.startsWith("t") ? "DT " + key.slice(1) : key.slice(1).replace("_", " ");
assert.equal(data.years.length, 8);
for (const year of data.years) {
  const {day, rows} = lines.shift();
  const snap = data.snapshots[year];
  assert.equal(day, Number(snap.date.replaceAll("-", "")));
  assert.equal(String(day).slice(0, 4), year);
  assert.equal(rows.length, snap.count);
  assert.equal(new Set(rows.map(([k]) => k)).size, rows.length);
  assert.deepEqual(Object.fromEntries(rows),
    Object.fromEntries(Object.entries(snap.provisions).map(([k,v]) => [id(k),v])));
}
assert.equal(lines.shift(), data.edits);
assert.equal(lines.length, 250);
for (const [a,b,n,result] of lines) assert.equal(firstRound(a,b,n), result, [a,b,n].join("/"));
assert.equal(firstRound(5000,5001,10000), null);
assert.equal(firstRound(0,0,0), null);
console.log("Site matches all eight Lean states, edit count and 250 election examples.");
