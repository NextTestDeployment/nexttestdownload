# 10. Platform Features & Built-In Workbenches

These 7 entries in the NextTest Action Catalog (`help-actions.json`) represent built-in studio workbenches, importers, recording tools, and reporting pipelines.

## Features in This Group

| Feature Name | How to Open / Trigger | Purpose |
|---|---|---|
| `CloudGridConnectors` | `File → Test Settings → Cloud Grid` or CLI `--grid-url`, `--grid-provider`, `--grid-user`, `--grid-key` | Dispatch Selenium WebDriver sessions to BrowserStack, Sauce Labs, LambdaTest, or Selenium Grid v4. |
| `Extract-Locators-Repository` | `Tools → Extract Locators into Repository…` (`Ctrl+Shift+O`) | Scan active suite, move inline selectors into a centralized repository (`locators.json` / inline `locators`), and replace steps with semantic aliases. |
| `Import-cURL` | `File → Import Swagger / OpenAPI / cURL…` (`Ctrl+Alt+I`) | Parse `Copy as cURL` snippets (`-X`, `-H`, `-d`, `-u`, Bearer auth) into executable NextTest API steps. |
| `Import-OpenAPI-Swagger` | `File` / `Workbenches → Import Swagger / OpenAPI / cURL…` (`Ctrl+Alt+I`) | Import OpenAPI 3.0/3.1 or Swagger 2.0 URL/JSON/YAML specs into parameterized API suites with `validateJPath` assertions. |
| `LiveTestRecorder` | `Recording → Start Recording` (`Ctrl+R`) | Inject floating in-browser HUD (`● REC`, step counter, hover spy, 1-click assertions, pause/resume) to record UI flows. |
| `PerformanceTestingStudio` | `Tools` / `Workbenches → ⚡ Performance & Load Testing Studio…` | Built-in browser-session performance & API load-testing studio with desktop interactive click-and-continue capture, all HTTP methods, same-browser parallel windows (e.g., 5× Chrome), JSON/Excel/Cucumber export, and clubbed business focus reports. |
| `VisualReportingDashboard` | Automatic after CLI/batch runs (`target/nexttest-reports/nexttest-report.html`) | Generate air-gapped interactive HTML report with donut charts, latency waterfall, status filters (`PASS`, `FAIL`, `FLAKY`, `HEALED`), and trace copy. |

---

## Usage Examples

### Example A: Cloud Grid Headless CLI Run (`CloudGridConnectors` + `VisualReportingDashboard`)
```powershell
java -jar .\nexttest-desktop.jar `
  --run .\sample-application\scenarios\01-browser-lifecycle-and-navigation.json `
  --grid-provider "Selenium Grid" `
  --grid-url "http://localhost:4444/wd/hub" `
  --headless `
  --output-dir .\target\grid-reports `
  --report-formats junit,html
```

### Example B: Convert Imported OpenAPI / cURL Suite to Excel for Team Review
```powershell
java -jar .\nexttest-desktop.jar --convert .\imported-api-suite.json .\imported-api-suite.xlsx
```
