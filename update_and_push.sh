#!/data/data/com.termux/files/usr/bin/bash
set -e

APP_DIR="$HOME/thanaweya-plus"
mkdir -p "$APP_DIR/www" "$APP_DIR/.github/workflows"

cat << 'HTML' > "$APP_DIR/www/index.html"
<!DOCTYPE html>
<html lang="ar" dir="rtl">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Thanaweya Plus</title>
  <style>
    :root {
      --bg: #070709;
      --card: #121216;
      --card-2: #191920;
      --gold: #f5b935;
      --gold-2: #d69616;
      --text: #f8fafc;
      --muted: #a1a1aa;
      --border: rgba(245, 185, 53, 0.22);
      --danger-bg: rgba(127, 29, 29, 0.45);
      --danger-tx: #fecaca;
      --ok-bg: rgba(20, 83, 45, 0.45);
      --ok-tx: #bbf7d0;
    }
    * { box-sizing: border-box; }
    body {
      margin: 0;
      padding: 16px;
      font-family: system-ui, -apple-system, sans-serif;
      background: radial-gradient(circle at top, #1b1507 0%, var(--bg) 52%);
      color: var(--text);
    }
    .wrap { max-width: 680px; margin: 0 auto; }
    .card {
      background: linear-gradient(180deg, var(--card) 0%, var(--card-2) 100%);
      border: 1px solid var(--border);
      border-radius: 18px;
      padding: 18px;
      margin-bottom: 14px;
      box-shadow: 0 12px 30px rgba(0, 0, 0, 0.45);
    }
    .badge {
      display: inline-block;
      background: rgba(245, 185, 53, 0.14);
      color: var(--gold);
      border: 1px solid var(--border);
      padding: 4px 12px;
      border-radius: 999px;
      font-size: 12px;
      font-weight: 700;
      margin-bottom: 8px;
    }
    h1 { margin: 0 0 6px; font-size: 26px; color: var(--gold); }
    h2 { margin: 0 0 10px; font-size: 19px; color: var(--gold); }
    .muted { color: var(--muted); font-size: 13.5px; line-height: 1.6; }
    a { color: var(--gold); text-decoration: none; font-weight: 700; }
    a:hover { text-decoration: underline; }
    .grid-3 { display: grid; grid-template-columns: repeat(3, 1fr); gap: 10px; margin-top: 8px; }
    label { display: block; font-size: 12.5px; color: var(--muted); margin-bottom: 4px; }
    input {
      width: 100%;
      padding: 11px 12px;
      border-radius: 12px;
      border: 1px solid #2b2b36;
      background: #0b0b0e;
      color: var(--text);
      font-size: 15px;
    }
    input:focus { outline: 1px solid var(--gold); border-color: var(--gold); }
    .row { display: flex; gap: 8px; flex-wrap: wrap; margin-top: 10px; }
    button {
      border: 0;
      border-radius: 12px;
      padding: 11px 15px;
      font-weight: 800;
      cursor: pointer;
      font-size: 14px;
    }
    .btn-gold { background: linear-gradient(135deg, var(--gold), var(--gold-2)); color: #09090b; }
    .btn-dark { background: #22222c; color: var(--text); border: 1px solid #353545; }
    .btn-danger { background: #3b1318; color: #fecaca; border: 1px solid #7f1d1d; }
    .timer-box {
      margin-top: 14px;
      background: #0b0b0e;
      border: 1px dashed var(--border);
      border-radius: 14px;
      padding: 14px;
      text-align: center;
    }
    .timer { font-size: 24px; font-weight: 900; color: var(--gold); letter-spacing: 1px; direction: ltr; }
    .task {
      display: flex;
      align-items: center;
      justify-content: space-between;
      gap: 10px;
      padding: 10px 0;
      border-bottom: 1px solid rgba(255,255,255,0.07);
    }
    .task:last-child { border-bottom: 0; }
    .pill {
      padding: 4px 11px;
      border-radius: 999px;
      font-size: 12px;
      font-weight: 800;
    }
    .locked { background: var(--danger-bg); color: var(--danger-tx); }
    .unlocked { background: var(--ok-bg); color: var(--ok-tx); }
  </style>
</head>
<body>
  <div class="wrap">
    <div class="card">
      <div class="badge">BLACK &amp; GOLD EDITION</div>
      <h1>Thanaweya Plus</h1>
      <div class="muted">المطور: <strong>𝑬𝒏𝒈. 𝑰𝒃𝒓𝒂𝒉𝒊𝒎 𝑴𝒐𝒉𝒂𝒎𝒎𝒆𝒅</strong></div>
      <div style="margin-top:6px;">
        <a href="https://vm.tiktok.com/ZS95W5buYmGAF-pkZ6n/" target="_blank" rel="noopener">صفحة المطور على TikTok ↗</a>
      </div>
      <p class="muted" style="margin-top:10px;">
        انتظروني في بداية شهر 1 الجاي هعمل ليكو تطبيق للمذاكرة هتقدرو تلموا المتراكم بعد لما تحملوا التطبيق حياتكو هتتغير 180 درجة.
      </p>
    </div>

    <div class="card">
      <h2>🏕️ معسكر المذاكرة (حتى 100 سنة)</h2>
      <div class="grid-3">
        <div>
          <label for="years">سنوات (0 - 100)</label>
          <input id="years" type="number" min="0" max="100" value="0" />
        </div>
        <div>
          <label for="days">أيام</label>
          <input id="days" type="number" min="0" max="36500" value="0" />
        </div>
        <div>
          <label for="hours">ساعات</label>
          <input id="hours" type="number" min="0" max="876000" value="2" />
        </div>
      </div>
      <div class="row">
        <button class="btn-gold" onclick="startCamp()">بدء المعسكر</button>
        <button class="btn-dark" onclick="pauseCamp()">إيقاف مؤقت</button>
        <button class="btn-dark" onclick="resumeCamp()">استئناف</button>
        <button class="btn-danger" onclick="resetCamp()">إيقاف وتصفير</button>
      </div>
      <div class="timer-box">
        <div id="campStatus" class="muted" style="margin-bottom:4px;">متوقف</div>
        <div id="timer" class="timer">00y 000d 00:00:00</div>
      </div>
    </div>

    <div class="card">
      <h2>📋 المهام اليومية</h2>
      <div class="row" style="margin-top:0;">
        <input id="taskInput" style="flex:1; min-width:200px;" placeholder="مثال: حفظ كلمات يونيت 1 / درس نحو / كيمياء" />
        <button class="btn-gold" onclick="addTask()">إضافة مهمة</button>
      </div>
      <div id="tasks" style="margin-top:10px;"></div>
    </div>

    <div class="card">
      <h2>📵 حالة قفل التطبيقات</h2>
      <div class="muted">تُفتح تلقائياً بعد إنهاء كل المهام المطلوبة (على أندرويد تحتاج صلاحية UsageStats/Accessibility للقفل الفعلي).</div>
      <div id="apps" style="margin-top:10px;"></div>
    </div>
  </div>

  <script>
    const APPS = ["فيسبوك", "تيك توك", "إنستا", "تليجرام"];
    const MAX_SECONDS = 100 * 365 * 24 * 3600;
    let tasks = JSON.parse(localStorage.getItem("tp_tasks_v2") || '[{"title":"حفظ كلمات يونيت 1","done":false},{"title":"مذاكرة الدرس الأول في النحو","done":false},{"title":"مذاكرة درس كيمياء","done":false}]');
    let camp = JSON.parse(localStorage.getItem("tp_camp_v2") || '{"remaining":0,"running":false,"endAt":0}');
    let ticker = null;

    function saveTasks() { localStorage.setItem("tp_tasks_v2", JSON.stringify(tasks)); renderTasks(); }
    function saveCamp() { localStorage.setItem("tp_camp_v2", JSON.stringify(camp)); }

    function addTask() {
      const el = document.getElementById("taskInput");
      const title = el.value.trim();
      if (!title) return;
      tasks.push({ title, done: false });
      el.value = "";
      saveTasks();
    }
    function toggleTask(i) { tasks[i].done = !tasks[i].done; saveTasks(); }
    function deleteTask(i) { tasks.splice(i, 1); saveTasks(); }

    function getRemainingSeconds() {
      if (!camp.running) return Math.max(0, camp.remaining || 0);
      return Math.max(0, Math.floor((camp.endAt - Date.now()) / 1000));
    }

    function formatDuration(sec) {
      const secPerYear = 365 * 24 * 3600;
      const y = Math.floor(sec / secPerYear);
      const remAfterY = sec % secPerYear;
      const d = Math.floor(remAfterY / 86400);
      const h = Math.floor((remAfterY % 86400) / 3600);
      const m = Math.floor((remAfterY % 3600) / 60);
      const s = remAfterY % 60;
      return `${String(y).padStart(2,"0")}y ${String(d).padStart(3,"0")}d ${String(h).padStart(2,"0")}:${String(m).padStart(2,"0")}:${String(s).padStart(2,"0")}`;
    }

    function startCamp() {
      const y = Math.max(0, Math.min(100, Number(document.getElementById("years").value || 0)));
      const d = Math.max(0, Number(document.getElementById("days").value || 0));
      const h = Math.max(0, Number(document.getElementById("hours").value || 0));
      const total = Math.min(MAX_SECONDS, (y * 365 * 24 * 3600) + (d * 86400) + (h * 3600));
      if (total <= 0) return;
      camp = { remaining: total, running: true, endAt: Date.now() + total * 1000 };
      saveCamp();
      renderCamp();
    }

    function pauseCamp() {
      const rem = getRemainingSeconds();
      camp = { remaining: rem, running: false, endAt: 0 };
      saveCamp();
      renderCamp();
    }

    function resumeCamp() {
      const rem = getRemainingSeconds();
      if (rem <= 0) return;
      camp = { remaining: rem, running: true, endAt: Date.now() + rem * 1000 };
      saveCamp();
      renderCamp();
    }

    function resetCamp() {
      camp = { remaining: 0, running: false, endAt: 0 };
      saveCamp();
      renderCamp();
    }

    function renderCamp() {
      const rem = getRemainingSeconds();
      if (camp.running && rem <= 0) {
        camp = { remaining: 0, running: false, endAt: 0 };
        saveCamp();
      }
      document.getElementById("timer").textContent = formatDuration(rem);
      document.getElementById("campStatus").textContent = camp.running ? "المعسكر شغال الآن" : (rem > 0 ? "متوقف مؤقتاً" : "متوقف");
    }

    function renderTasks() {
      const allDone = tasks.length > 0 && tasks.every(t => t.done);
      document.getElementById("tasks").innerHTML = tasks.map((t, i) => `
        <div class="task">
          <span>${t.done ? "✔️" : "⬜"} ${t.title}</span>
          <div class="row" style="margin:0;">
            <button class="btn-gold" onclick="toggleTask(${i})">${t.done ? "إلغاء" : "تم"}</button>
            <button class="btn-danger" onclick="deleteTask(${i})">حذف</button>
          </div>
        </div>
      `).join("");
      document.getElementById("apps").innerHTML = APPS.map(a => `
        <div class="task">
          <span>${a}</span>
          <span class="pill ${allDone ? "unlocked" : "locked"}">${allDone ? "مفتوح" : "مقفل"}</span>
        </div>
      `).join("");
    }

    renderTasks();
    renderCamp();
    ticker = setInterval(renderCamp, 1000);
  </script>
</body>
</html>
HTML

cat << 'YML' > "$APP_DIR/.github/workflows/build-apk.yml"
name: Build Thanaweya Plus APK
on:
  push:
    branches: [ "main" ]
  workflow_dispatch:

jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-node@v4
        with:
          node-version: "20"
      - uses: actions/setup-java@v4
        with:
          distribution: "temurin"
          java-version: "17"
      - uses: android-actions/setup-android@v3
      - name: Install Capacitor
        run: npm init -y && npm install @capacitor/core @capacitor/cli @capacitor/android
      - name: Init & Add Android
        run: |
          npx cap init "Thanaweya Plus" "com.ibrahim.thanaweyaplus" --web-dir www
          npx cap add android
          npx cap copy android
      - name: Build Debug APK
        run: cd android && ./gradlew assembleDebug
      - uses: actions/upload-artifact@v4
        with:
          name: Thanaweya-Plus-APK
          path: android/app/build/outputs/apk/debug/app-debug.apk
YML

cd "$APP_DIR"
if [ ! -d .git ]; then
  git init -b main
  git config user.name "Saif"
  git config user.email "saif@example.com"
fi

if ! git remote get-url origin >/dev/null 2>&1; then
  read -r -p "اكتب رابط الريبو على GitHub (مثال https://github.com/USER/thanaweya-plus.git): " REPO_URL
  git remote add origin "$REPO_URL"
fi

git add .
git commit -m "Update Thanaweya Plus theme, 100y camp controls, and APK workflow" || true
git push -u origin main

CLEAN_URL=$(git remote get-url origin | sed 's/\.git$//')
echo "Repo: $CLEAN_URL"
echo "Actions: $CLEAN_URL/actions"
