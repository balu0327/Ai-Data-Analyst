const $ = (s) => document.querySelector(s);
const esc = (s) => String(s ?? "").replace(/[&<>"]/g, (c) => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;" }[c]));
const fmt = (v) => typeof v === "number"
  ? (Number.isInteger(v) ? v.toLocaleString("en-IN") : v.toLocaleString("en-IN", { maximumFractionDigits: 2 }))
  : v === null ? "" : String(v);
const pretty = (c) => c.replace(/_/g, " ");
const plural = (n, w) => `${n.toLocaleString("en-IN")} ${w}${n === 1 ? "" : "s"}`;

let current = null;   // dataset meta
let history = [];     // last questions + SQL, for follow-ups
let busy = false;

async function api(path, opts) {
  const r = await fetch(path, opts);
  const body = await r.json().catch(() => ({}));
  if (!r.ok) throw new Error(body.detail || `Error ${r.status}`);
  return body;
}

// ---------- status ----------
async function loadStatus() {
  const el = $("#model"), text = el.querySelector("span");
  try {
    const s = await api("/api/status");
    el.className = "status " + (s.ok ? "ok" : "bad");
    text.textContent = s.ok ? "Local model ready" : "Model not running · start-model.ps1";
    el.title = s.ok ? s.model : "";
  } catch { el.className = "status bad"; text.textContent = "App server not reachable"; }
}

// ---------- datasets ----------
async function loadDatasets(selectId) {
  const list = await api("/api/datasets");
  const ul = $("#datasets");
  ul.innerHTML = list.length ? "" : '<li class="ds-empty">Nothing yet. Add a file above.</li>';
  for (const d of list) {
    const rows = d.tables.reduce((a, t) => a + t.rows, 0);
    const li = document.createElement("li");
    li.innerHTML = `<button type="button" data-id="${d.id}"><span class="ds-name">${esc(d.name)}</span>
      <span class="ds-meta">${plural(d.tables.length, "table")} · ${plural(rows, "row")}</span></button>`;
    li.firstElementChild.onclick = () => openDataset(d.id);
    ul.append(li);
  }
  const want = selectId || localStorage.getItem("ada-ds");
  if (want && list.some((d) => d.id === want)) openDataset(want);
  else if (!list.length) showWelcome();
}

function showWelcome() {
  current = null;
  $("#empty").hidden = false;
  $("#workspace").hidden = true;
}

async function openDataset(id) {
  current = await api(`/api/datasets/${id}`);
  localStorage.setItem("ada-ds", id);
  history = [];
  document.querySelectorAll("#datasets button").forEach((b) => b.setAttribute("aria-current", b.dataset.id === id));
  $("#empty").hidden = true;
  $("#workspace").hidden = false;
  $("#dsname").textContent = current.name;
  const rows = current.tables.reduce((a, t) => a + t.rows, 0);
  $("#dsmeta").textContent = `${plural(current.tables.length, "table")} · ${plural(rows, "row")} · read-only`;
  $("#dstables").innerHTML = current.tables.map((t) => `<span>${esc(t.table)} · ${t.rows.toLocaleString("en-IN")}</span>`).join("");
  $("#schema").textContent = current.schema;
  toggleSchema(false);
  $("#thread").innerHTML = "";
  $("#starter").hidden = false;
  renderSuggestions();
  $("#q").focus();
}

function toggleSchema(open = $("#schemaPanel").hidden) {
  $("#schemaPanel").hidden = !open;
  $("#schemaBtn").setAttribute("aria-expanded", open);
}
$("#schemaBtn").onclick = () => toggleSchema();

$("#removeBtn").onclick = async () => {
  if (!current || !confirm(`Remove "${current.name}" from this PC? The original files are not touched.`)) return;
  await api(`/api/datasets/${current.id}`, { method: "DELETE" });
  localStorage.removeItem("ada-ds");
  showWelcome();
  loadDatasets();
};

function renderSuggestions() {
  const t = current.tables[0];
  const ideas = [`How many rows are in ${t.table}?`];
  // a text column with a short list of values makes a sensible "count by" question
  const lines = current.schema.split("\n");
  const start = lines.findIndex((l) => l.startsWith(`TABLE ${t.table} `));
  const grp = lines.slice(start + 1).find((l) => / TEXT, values \[/.test(l) || l.startsWith("TABLE"));
  if (grp && !grp.startsWith("TABLE")) ideas.push(`Count of ${t.table} by ${pretty(grp.trim().slice(2).split(":")[0])}`);
  if (lines.some((l) => l.includes("DATE as text"))) ideas.push(`How many ${t.table} per month?`);
  $("#suggest").innerHTML = "";
  for (const s of ideas) {
    const b = document.createElement("button");
    b.type = "button"; b.textContent = s;
    b.onclick = () => ask(s);
    $("#suggest").append(b);
  }
}

// ---------- upload ----------
async function upload(files) {
  if (!files.length) return;
  const fd = new FormData();
  for (const f of files) fd.append("files", f);
  const msg = $("#upmsg");
  msg.className = "note"; msg.textContent = `Reading ${plural(files.length, "file")}…`;
  try {
    const meta = await api("/api/datasets", { method: "POST", body: fd });
    msg.textContent = `Added ${plural(meta.tables.length, "table")}.`;
    await loadDatasets(meta.id);
  } catch (e) { msg.className = "note err"; msg.textContent = e.message; }
  $("#files").value = "";
}
$("#files").onchange = (e) => upload([...e.target.files]);
const drop = $("#drop");
drop.ondragover = (e) => { e.preventDefault(); drop.classList.add("over"); };
drop.ondragleave = () => drop.classList.remove("over");
drop.ondrop = (e) => { e.preventDefault(); drop.classList.remove("over"); upload([...e.dataTransfer.files]); };

// ---------- ask ----------
$("#askForm").onsubmit = (e) => { e.preventDefault(); ask($("#q").value); };

async function ask(text) {
  const question = text.trim();
  if (!question || !current || busy) return;
  busy = true;
  $("#q").value = "";
  $("#askBtn").disabled = true;
  $("#starter").hidden = true;
  const card = document.createElement("article");
  card.className = "entry";
  card.innerHTML = `<div class="asked">${esc(question)}</div><div class="working">Writing and running a query…</div>`;
  $("#thread").append(card);
  card.scrollIntoView({ behavior: "smooth", block: "end" });
  try {
    const r = await api("/api/ask", {
      method: "POST", headers: { "Content-Type": "application/json" },
      body: JSON.stringify({ dataset: current.id, question, history }),
    });
    renderAnswer(card, r);
    if (!r.error) history = [...history, { question, sql: r.sql }].slice(-2);
  } catch (err) {
    card.querySelector(".working").outerHTML = `<div class="fail">${esc(err.message)}</div>`;
  }
  busy = false;
  $("#askBtn").disabled = false;
  $("#q").focus();
}

function renderAnswer(card, r) {
  let html = `<div class="asked">${esc(r.question)}</div>`;
  const panels = [];
  if (r.error) {
    html += `<div class="fail">Could not answer: ${esc(r.error)}</div>`;
  } else {
    if (r.chart?.type === "number") {
      html += `<div class="hero"><b>${fmt(r.chart.value)}</b><span>${esc(pretty(r.chart.label))}</span></div>`;
    }
    html += `<p class="answer">${esc(r.answer)}</p>`;
    if (r.chart && r.chart.type !== "number") html += `<div class="chart">${drawChart(r.chart)}</div>`;
    if (r.rows.length && !(r.rows.length === 1 && r.columns.length === 1)) {
      const num = r.columns.map((_, i) => r.rows.every((row) => typeof row[i] === "number" || row[i] === null));
      panels.push(["table", `Table · ${r.rows.length}${r.truncated ? "+" : ""} rows`, `<div class="tbl"><table>
        <tr>${r.columns.map((c, i) => `<th class="${num[i] ? "n" : ""}">${esc(pretty(c))}</th>`).join("")}</tr>
        ${r.rows.slice(0, 300).map((row) => `<tr>${row.map((v, i) => `<td class="${num[i] ? "n" : ""}">${esc(fmt(v))}</td>`).join("")}</tr>`).join("")}
      </table></div>`, !r.chart]);
    }
  }
  if (r.sql) panels.push(["sql", "SQL", `<pre>${esc(r.sql)}</pre>`, false]);
  const fixes = r.attempts > 1 ? ` · <b>fixed ${r.attempts - 1} error${r.attempts > 2 ? "s" : ""}</b>` : "";
  html += `<div class="receipt">${panels.map(([k, label, , open]) =>
    `<button type="button" class="quiet" data-panel="${k}" aria-expanded="${open}">${label}</button>`).join("")}
    <span class="stamp">read-only · ${r.seconds}s${fixes} · on this PC</span></div>`;
  html += panels.map(([k, , body, open]) => `<div class="panel" data-for="${k}" ${open ? "" : "hidden"}>${body}</div>`).join("");
  card.innerHTML = html;
  card.querySelectorAll("[data-panel]").forEach((b) => b.onclick = () => {
    const open = b.getAttribute("aria-expanded") !== "true";
    b.setAttribute("aria-expanded", open);
    card.querySelector(`.panel[data-for="${b.dataset.panel}"]`).hidden = !open;
  });
}

// ---------- voice: record in the browser, transcribe with local Whisper ----------
const mic = $("#micBtn"), hint = $("#hint"), HINT = hint.innerHTML, MAX_SECONDS = 30;
let recorder = null, recTimer = null;

function setHint(text, cls = "") { hint.className = "hint " + cls; if (text === null) hint.innerHTML = HINT; else hint.textContent = text; }

async function startRecording() {
  if (!navigator.mediaDevices?.getUserMedia) { setHint("This browser can't use the microphone here.", "err"); return; }
  let stream;
  try { stream = await navigator.mediaDevices.getUserMedia({ audio: true }); }
  catch { setHint("Microphone blocked. Allow it in the browser's site settings and try again.", "err"); return; }
  const chunks = [];
  recorder = new MediaRecorder(stream);
  recorder.ondataavailable = (e) => e.data.size && chunks.push(e.data);
  recorder.onstop = async () => {
    stream.getTracks().forEach((t) => t.stop());
    clearInterval(recTimer);
    const cancelled = recorder.cancelled;
    recorder = null;
    mic.classList.remove("rec");
    mic.setAttribute("aria-label", "Ask by voice");
    if (cancelled || !chunks.length) { setHint(null); return; }
    await transcribe(new Blob(chunks, { type: chunks[0].type || "audio/webm" }));
  };
  recorder.start();
  mic.classList.add("rec");
  mic.setAttribute("aria-label", "Stop recording");
  const t0 = Date.now();
  const tick = () => {
    const s = Math.floor((Date.now() - t0) / 1000);
    setHint(`Listening… 0:${String(s).padStart(2, "0")} · click the mic to stop, Esc to cancel`, "rec");
    if (s >= MAX_SECONDS) stopRecording();
  };
  tick();
  recTimer = setInterval(tick, 250);
}

function stopRecording(cancel = false) {
  if (!recorder) return;
  recorder.cancelled = cancel;
  recorder.stop();
}

async function transcribe(blob) {
  mic.classList.add("busy");
  mic.disabled = true;
  setHint("Turning speech into text on this PC…");
  try {
    const fd = new FormData();
    fd.append("audio", blob, "question.webm");
    fd.append("dataset", current.id);
    const r = await api("/api/transcribe", { method: "POST", body: fd });
    if (!r.text) { setHint("Didn't catch that. Try again a little closer to the mic.", "err"); return; }
    setHint(null);
    ask(r.text);
  } catch (e) {
    setHint(e.message, "err");
  } finally {
    mic.classList.remove("busy");
    mic.disabled = false;
  }
}

mic.onclick = () => (recorder ? stopRecording() : startRecording());
document.addEventListener("keydown", (e) => {
  if (e.key === "Escape" && recorder) stopRecording(true);
  if (e.ctrlKey && e.key.toLowerCase() === "m" && current && !$("#workspace").hidden) { e.preventDefault(); mic.click(); }
});

// ---------- charts (plain SVG) ----------
const COLORS = ["var(--ledger)", "var(--ochre)", "var(--slate)"];
function niceMax(v) {
  if (v <= 0) return 1;
  const p = 10 ** Math.floor(Math.log10(v));
  return [1, 1.2, 1.6, 2, 2.4, 3, 4, 5, 6, 8, 10].map((m) => m * p).find((m) => m >= v);
}
function short(v) {
  const a = Math.abs(v);
  if (a >= 1e7) return (v / 1e7).toFixed(1).replace(/\.0$/, "") + " Cr";
  if (a >= 1e5) return (v / 1e5).toFixed(1).replace(/\.0$/, "") + " L";
  if (a >= 1e3) return (v / 1e3).toFixed(1).replace(/\.0$/, "") + "k";
  return fmt(v);
}
function drawChart(c) {
  const n = c.points.length, series = c.y.length;
  const values = c.points.flatMap((p) => p.slice(1)).filter((v) => typeof v === "number");
  const min = Math.min(0, ...values), max = niceMax(Math.max(...values, 0));
  const fit = Math.max(320, ($("#thread").clientWidth || 700) - 76);  // card width minus padding
  const W = Math.max(fit, c.type === "bar" ? n * (series * 16 + 18) + 70 : n * 14 + 70);
  const H = 260, L = 52, R = 8, T = 8, B = 64;
  const y = (v) => T + (H - T - B) * (1 - (v - min) / (max - min || 1));
  let s = series === 1 ? `<div class="caption">${esc(pretty(c.y[0]))} by ${esc(pretty(c.x))}</div>` : "";
  s += `<svg width="${W}" height="${H}" role="img" aria-label="${esc(c.y.map(pretty).join(", "))} by ${esc(pretty(c.x))}">`;
  for (let i = 0; i <= 4; i++) {
    const v = min + ((max - min) * i) / 4;
    s += `<line class="${i === 0 && min === 0 ? "axis" : "grid"}" x1="${L}" x2="${W - R}" y1="${y(v)}" y2="${y(v)}"/><text x="${L - 8}" y="${y(v) + 4}" text-anchor="end">${short(v)}</text>`;
  }
  const band = (W - L - R) / n;
  const labelEvery = Math.ceil(n / Math.floor((W - L - R) / 28));
  c.points.forEach((p, i) => {
    const cx = L + band * i + band / 2;
    if (i % labelEvery === 0) {
      const lab = String(p[0] ?? "").slice(0, 16);
      s += `<text transform="translate(${cx},${H - B + 14}) rotate(-35)" text-anchor="end">${esc(lab)}</text>`;
    }
    if (c.type === "bar") {
      const bw = Math.min(28, (band - 8) / series);
      p.slice(1).forEach((v, k) => {
        if (typeof v !== "number") return;
        const x = cx - (bw * series) / 2 + k * bw;
        s += `<rect x="${x}" y="${Math.min(y(v), y(0))}" width="${bw - 2}" height="${Math.abs(y(0) - y(v))}" fill="${COLORS[k]}" rx="2"><title>${esc(p[0])}: ${fmt(v)}</title></rect>`;
      });
    }
  });
  if (c.type === "line") {
    c.y.forEach((_, k) => {
      const pts = c.points.map((p, i) => typeof p[k + 1] === "number" ? `${L + band * i + band / 2},${y(p[k + 1])}` : null).filter(Boolean);
      s += `<polyline fill="none" stroke="${COLORS[k]}" stroke-width="2" stroke-linejoin="round" points="${pts.join(" ")}"/>`;
      c.points.forEach((p, i) => {
        if (typeof p[k + 1] === "number") s += `<circle cx="${L + band * i + band / 2}" cy="${y(p[k + 1])}" r="2.5" fill="${COLORS[k]}"><title>${esc(p[0])}: ${fmt(p[k + 1])}</title></circle>`;
      });
    });
  }
  s += `</svg>`;
  if (series > 1) s += `<div class="legend">${c.y.map((name, k) => `<span><i style="background:${COLORS[k]}"></i>${esc(pretty(name))}</span>`).join("")}</div>`;
  return s;
}

loadStatus();
loadDatasets();
setInterval(loadStatus, 15000);
