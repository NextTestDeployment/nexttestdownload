# 11. Built-In Performance & API Load Testing

NextTest includes a built-in **browser-session performance & API load-testing engine** (`Tools → ⚡ Performance & Load Testing Studio…`) that replaces large custom scripts with 6 reusable actions — no JMeter or k6 required.

---

## Key Capabilities

- **Desktop-Only Interactive Click & Continue**: Opens your app, waits for manual login if needed, then shows a floating overlay labeled with the browser window (e.g., `Chrome #1 — Click menus & actions`), live API count, and per-HTTP-method breakdown. Execution **waits until you click `Done, continue the test`** (automatically skipped in non-desktop/CI runs).
- **Optional API Review & Request Data Override (`reviewApisAndData`, default `false`)**: Strictly opt-in and off by default. When unchecked, zero extra screens are shown. When checked on Desktop, after clicking **`Done, continue the test`**, NextTest opens **`Review Captured APIs & Optional Request Data`** where you can uncheck endpoints to skip, attach **CSV / Excel (`.xlsx`/`.xls`) / JSON** files to replace payload fields or query params per API (with `round-robin`, `random`, or `stop` row strategy and `full` vs `split` parallel distribution), preview Row 1, and continue. Auth headers remain untouched and masked.
- **All HTTP Methods & `2xx` Statuses**: Captures and replays `GET`, `POST`, `PUT`, `PATCH`, `DELETE`, `HEAD`, and `OPTIONS` (including `201 Created`, `204 No Content`). Captured headers and request bodies stay strictly inside browser JS memory and are never written to CSV or logs.
  > **Warning:** Replaying `POST`/`PUT`/`PATCH`/`DELETE` sends real requests to the target server. Uncheck **Support ALL HTTP methods** (or narrow `apiAllowRegex` to `^(GET|HEAD) /.*$`) for read-only load tests.
- **Parallel Multi-Browser & Same-Browser Multi-Instance Runs**: Launch multiple independent browser windows concurrently — including multiple windows of the **same browser** (e.g., `Chrome: 5` → `Chrome #1`…`Chrome #5`, or mixed Chrome/Edge/Firefox). Each window gets a fresh isolated session, separate login, separate taskbar tab title (`[Chrome #1] Sign in here`), and isolated report folder (`chrome-1/latest/`…`chrome-5/latest/`).
- **Export Suites in All 3 Formats**: Click **`📤 Export Suite ▾`** in the Studio to save as **JSON (`.json`)**, **Excel (`.xlsx`)**, **Cucumber Feature (`.feature`)**, or **All Three** at once.
- **Complete Reports (Individual + Clubbed Business Summary)**: Keeps all existing reports untouched and adds a unified **Clubbed Business Performance Summary** with a prioritized **Where to Focus First** action plan.

---

## Built-In Actions in This Group

| Action | Aliases | Value / Parameters | Purpose |
| :--- | :--- | :--- | :--- |
| `PerfInit` | `PerfStart`, `PerfStartSession`, `PerfInitSession` | Optional `waitForLogin=true\|false;loginWaitSeconds=300` | Rotates previous reports (`latest` → `older_1` → `older_2`), injects the `window.__ntPerf` XHR/fetch recorder, and optionally waits for manual sign-in. |
| `PerfRecordScreens` | `PerfRecord`, `PerfRecordApis` | Optional overrides | Navigates configured screens (`homeScreen`, `reportScreen`, `screens` — accepts `/path`, full URL, or `#/hash` routes) and logs replayable API calls. |
| `PerfMeasureScreens` | `PerfScreens`, `PerfScreenLoad` | Optional overrides | Opens each configured screen `screenRepeats` times, times until the last API finishes, and saves `screen-load-*.csv`. Skips cleanly if no screens are configured. |
| `PerfInteractiveCapture` | `PerfClickCapture`, `PerfClickAround` | Optional overrides | **Desktop only.** Shows the floating overlay with live count & method breakdown and waits until the user clicks **`Done, continue the test`**. Saves `clicked-apis-*.csv` and promotes matching `2xx` APIs to the load test. |
| `PerfRunLoad` | `PerfLoad`, `PerfLoadTest` | `caseName=<id>;title=<label>;only=<regex>;mixed=true\|false;allow=<regex>` | Replays matching recorded `2xx` APIs concurrently using `virtualUsers`, `iterations`, `thinkTimeMs`, `rampUpMs`, `maxRequestsPerSecond`, `p95LimitMs`, and `errorPercentLimit`. Saves `*-summary.csv` and `*-requests.csv`. |
| `PerfGenerateReport` | `PerfGenerateReports`, `PerfReport`, `PerfReports` | `type=all\|technical\|business\|api\|clubbed` | Generates the technical SLA HTML report, business summary HTML, API timing HTML/CSV, and clubbed business focus HTML/CSV. |

---

## Reports Generated

All existing reports are preserved, and the clubbed report is added alongside them:

| Report File | Audience | Contents |
| :--- | :--- | :--- |
| `performance-report-*.html` | QA / Engineering | Technical SLA pass/fail check (`p95LimitMs`, `screenLimitMs`, `errorPercentLimit`). |
| `business-summary-*.html` | Business / PM | Single-session plain-English verdict (`Fast` / `Good` / `Slow`), cards, and caveats. |
| `api-report-*.html` & `.csv` | Engineering | Overall API table (slowest first), per-phase breakdown, failed calls, and clicked APIs. |
| `multi-browser-summary-*.html` | QA / Leads | Side-by-side parallel session comparison with links to every individual session report. |
| **`clubbed-business-summary-*.html`** & **`clubbed-api-summary-*.csv`** | Business + Engineering | Combined summary across **all** sessions with prioritized **Where to Focus First** (`CRITICAL` / `HIGH` / `MEDIUM` / `OK`) recommendations and Excel-ready CSV. |

---

## Key Suite `data` Variables

| Key | Default | Description |
| :--- | :--- | :--- |
| `baseUrl` | *(required)* | Target application URL. |
| `environmentName` | `UAT` | Environment label shown in reports. |
| `chromeInstances` / `edgeInstances` / `firefoxInstances` | `1` / `0` / `0` | Number of independent browser windows per browser (0–20). |
| `loginWaitSeconds` | `300` | Seconds to wait for manual login (`0` skips wait). |
| `apiPathContains` | `/api/` | URL substring filter for recording (blank = all XHR/fetch calls). |
| `authPathContains` | `/api/users/auth/` | Substring excluded from replay so credentials are never replayed. |
| `enableInteractiveCapture` | `true` | Pause on Desktop for manual menu/action clicks until Continue is pressed. |
| `apiAllowRegex` | `^(GET\|POST\|PUT\|PATCH\|DELETE\|HEAD\|OPTIONS) /.*$` | Regex controlling which `2xx` recorded calls may be replayed under load. |
| `virtualUsers` / `iterations` | `5` / `4` | Concurrency and loops per virtual user per session. |
| `maxRequestsPerSecond` | `10.0` | Shared client rate limit per browser session. |
| `p95LimitMs` / `errorPercentLimit` | `3000` / `1.0` | Technical SLA thresholds. |
| `businessApiTargetMs` / `businessScreenTargetMs` | `500` / `2000` | Business grading targets. |
| `reportDir` / `keepRuns` | `nexttest-performance-reports` / `3` | Output folder (relative paths go under user home) and number of valid runs kept (`latest`, `older_1`, `older_2`). |

---

## Copy-Pasteable JSON Suite Example

```json
{
  "platform": "web",
  "engine": "SELENIUM",
  "data": {
    "baseUrl": "https://uat.example.com",
    "environmentName": "UAT",
    "loginWaitSeconds": "300",
    "virtualUsers": "5",
    "iterations": "4",
    "maxRequestsPerSecond": "10",
    "apiAllowRegex": "^(GET|POST|PUT|PATCH|DELETE|HEAD|OPTIONS) /.*$",
    "reportDir": "nexttest-performance-reports",
    "keepRuns": "3"
  },
  "testCases": [
    {
      "testCaseId": "PERF-01",
      "caseName": "Open app & initialize performance recorder",
      "isRun": true,
      "testSteps": [
        { "steps": "Open Chrome", "action": "openBrowserChrome", "locatorType": "NA", "locatorTypeValue": "NA", "isRun": true },
        { "steps": "Open target URL", "action": "enterurl", "locatorType": "NA", "locatorTypeValue": "NA", "value": "${baseUrl}", "isRun": true },
        { "steps": "Rotate reports & wait for login", "action": "PerfInit", "locatorType": "NA", "locatorTypeValue": "NA", "isRun": true }
      ]
    },
    {
      "testCaseId": "PERF-CLICK",
      "caseName": "Click menus & actions (press Done to continue)",
      "isRun": true,
      "testSteps": [
        { "steps": "Capture APIs while clicking", "action": "PerfInteractiveCapture", "locatorType": "NA", "locatorTypeValue": "NA", "isRun": true }
      ]
    },
    {
      "testCaseId": "PERF-LOAD-01",
      "caseName": "Replay all recorded APIs together",
      "isRun": true,
      "testSteps": [
        { "steps": "Run mixed load test", "action": "PerfRunLoad", "locatorType": "NA", "locatorTypeValue": "NA", "value": "caseName=mixed-load;title=Mixed load;only=.*;mixed=true", "isRun": true }
      ]
    },
    {
      "testCaseId": "PERF-REPORT",
      "caseName": "Generate all HTML & CSV reports",
      "isRun": true,
      "testSteps": [
        { "steps": "Write technical, business, API, and clubbed reports", "action": "PerfGenerateReport", "locatorType": "NA", "locatorTypeValue": "NA", "value": "type=all", "isRun": true },
        { "steps": "Close browser", "action": "closeBrowser", "locatorType": "NA", "locatorTypeValue": "NA", "isRun": true }
      ]
    }
  ]
}
```
