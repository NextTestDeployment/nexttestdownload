# NextTest Changelog

All notable changes to the NextTest test automation platform are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

---

## [1.4.0] - 2026-12-30

### Added
- **Searchable Predefined Actions Dropdown in Excel Export**:
  - Exported `.xlsx` workbooks now include an alphabetically sorted `Actions` catalog sheet and an Excel dropdown `DataValidation` on `Steps.Action` allowing users to search/pick predefined actions or enter custom actions freely.
- **Configurable Failure Log Files**:
  - Added `FailureLogManager` writing timestamped `failure-*.log` files for failing test steps, fatal engine errors, recorder startup failures, parallel CLI errors, and uncaught exceptions (with sensitive password masking).
  - Keeps only the last `N` failure logs (default: `10`, range `1–1000`) in a configurable folder (default: `~/.nexttest/logs`), editable in both `nexttest.properties` (`failure.logs.dir`, `failure.logs.max`) and `File → Test Settings → General`.
- **Browser & Engine Selection in Multi-Suite Builder & Batch Studio**:
  - Added **Browser** and **Engine** selectors on the **Merge into Single Unified Suite** tab and an **Engine** selector (`Suite Default`, `Selenium`, `Playwright`) on the **Master Batch Runner** tab.
- **Persistent Auto-Selection for Downloaded AI Engine & Model**:
  - Downloading the Local LLM engine (`llama-4.2.0.jar`) or model (`.gguf`) now persists paths in `~/.nexttest/ai-config.properties`, sets `local` as the default provider, and auto-selects the downloaded model across restarts.

### Fixed
- **Duplicate Action Capture & Unwanted Clicks in Browser Recorder**:
  - Removed the redundant `mousedown` listener, compared primary locators instead of combined fallback chains, restricted checkboxes and `<select>` elements to `change`, deduplicated rapid repeats and navigation URLs, reset in-page recorder state on fresh starts, and prevented duplicate fallback locators in the Recording table.
  - Filtered out unwanted clicks on empty decorative elements with no `innerText`/`textContent` and not an image/accessible icon control.
- **Browser Tab Reuse Across Sequential Test Suites**:
  - When a browser is already open, suites without an open browser command (including `openUrl`) now continue in the current tab, while suites with an open browser command (`openBrowser*`, `openChrome*`, `openEdge*`, `openFirefox*`, etc.) open a new tab.

---

## [1.2.0] - 2026-12-28

### Added
- **Built-In Browser Performance & API Load Testing Studio**:
  - New **Performance & Load Testing Studio** dialog accessible from **`Tools`**, **`Workbenches ▾`**, and **`Home → More Tools ▾`** with JSON profile save/load and suite export.
  - 6 built-in reusable actions wired across both **Selenium** and **Playwright** engines: `PerfInit`, `PerfRecordScreens`, `PerfMeasureScreens`, `PerfInteractiveCapture`, `PerfRunLoad`, and `PerfGenerateReport`.
  - **Desktop-only interactive click & continue**: Shows a floating overlay labeled with the browser instance name, live API call count, and per-HTTP-method breakdown; waits strictly until the user clicks **"Done, continue the test"** (automatically skipped in non-desktop/CI runs).
  - **All HTTP methods & `2xx` statuses**: Supports `GET`, `POST`, `PUT`, `PATCH`, `DELETE`, `HEAD`, and `OPTIONS` (with an optional read-only toggle) while keeping headers and request bodies strictly inside browser JS memory.
  - **Parallel multi-browser & same-browser multi-instance runs**: Launch multiple independent browser windows concurrently (e.g., `Chrome: 5` → `Chrome #1`–`Chrome #5`, or mixed Chrome/Edge/Firefox), each with its own fresh session, independent login, overlay, and isolated report folder, plus a combined `multi-browser-summary-*.html` comparison report.
  - **Clubbed Full Business Summary Report**: Generates `clubbed-business-summary-*.html` and Excel-ready `clubbed-api-summary-*.csv` combining all sessions with prioritized **"Where to Focus First"** guidance (`CRITICAL` / `HIGH` / `MEDIUM` / `OK`), while keeping all existing technical, business summary, and API timing reports untouched.

---

## [1.1.0] - 2026-12-27

### Added
- **Recent File Runs (Last N Suites)**:
  - Tracks recently executed test suite files (newest first, deduplicated, with status icon, browser, pass/total ratio, and timestamp) in `~/.nexttest/recent-files.json`.
  - Accessible directly under **`File → Load Test Suite ▸`** (with `Browse Test Suite…` at the top and `Clear Recent Runs` at the bottom) and via the compact **`🕒 Recent ▾`** header dropdown.
  - Added user-editable **`nexttest.properties`** (published alongside the app and bundled as a classpath fallback) with `recent.runs.max=10` so users can configure how many recent files to keep (e.g., 10, 15, 20; allowed range 1–100).
- **Desktop Skip Case Button**:
  - Added a desktop-only **Skip Case** button and `Ctrl+Shift+F5` shortcut to skip the currently running test case and continue with the next case.
- **Global OCR Settings & Grouped Command Guides**:
  - Added global OCR settings, `SetOcrSettings` action, scenario 23, and grouped markdown guides covering all 221 actions.

---

## [1.0.2] - 2026-11-28

### Added
- **Browser Window Reuse & New Tab Execution**:
  - Added option to execute new test scripts/suites in a new tab within an already running browser window instead of relaunching or closing the existing browser.
  - **Active Working Tab Isolation ("Work As Is")**: When `openBrowser___` (e.g. `openbrowser`, `openbrowserChrome`, `openbrowserEdge`, `openbrowserFirefox`, `openchrome`, `openfirefox`, `openedge`, `openurl`, `open`) is encountered in a test suite while a browser session is already active:
    - Automatically opens a new tab (`WindowType.TAB` / `newPage()`) for the suite to run in.
    - Preserves the user's initial active tab, URL, and state untouched ("works as is").
    - If the suite includes `closebrowser` / `quitbrowser` / `close` or finishes execution, only suite-created tabs are closed, focus cleanly switches back to the user's original tab, and the overall browser is prevented from quitting.
  - **Configurable Browser Reuse Modes**:
    - `NEW_TAB` (Default): Open new tab in existing browser window on new script runs or `openBrowser___` commands.
    - `SAME_WINDOW`: Continue script execution directly within the current browser window/tab.
    - `NEW_WINDOW`: Open an isolated new browser window.
  - **Settings & UI Controls**:
    - Configurable in `File ➔ Test Settings` dialog with persistent preferences (`nexttest.runner.runScriptInNewTab` and `nexttest.runner.browserReuseMode`).
    - Added quick-toggle menu item `Runner ➔ Run New Script in New Tab` and radio group under `Runner ➔ Browser Reuse Mode`.
  - **Full Dual-Engine Support**: Seamlessly supported across both Selenium WebDriver and Microsoft Playwright engines.
- **Bi-Directional Cucumber BDD (Excel ↔ JSON ↔ Cucumber .feature)**:
  - Added complete 6-way suite format conversion across Excel (`.xlsx`, `.xls`), JSON (`.json`), and Cucumber BDD (`.feature`):
    - **Cucumber ➔ Excel**: Compiles Gherkin Feature, Scenarios, and Background into a styled multi-tab Excel workbook.
    - **Cucumber ➔ JSON**: Compiles Gherkin steps into an executable NextTest JSON suite.
    - **Excel ➔ Cucumber**: Reverse-compiles Excel test cases and steps into structured Gherkin Given-When-Then features.
    - **JSON ➔ Cucumber**: Exports JSON suites into human-readable Cucumber BDD feature files.
  - **Enhanced Suite Converter Dialog (`Ctrl+Shift+X`)**:
    - Upgraded from 2-way (Excel ↔ JSON) to full 6-way tabbed converter (`Excel ➔ JSON`, `JSON ➔ Excel`, `Cucumber ➔ Excel`, `Cucumber ➔ JSON`, `Excel ➔ Cucumber`, `JSON ➔ Cucumber`).
    - Integrated with auto-loading into NextTest workspace and live conversion summaries.
  - **Cucumber BDD Studio Enhancements**:
    - Added 1-click **Export to JSON**, **Export to Excel**, and **Import from Excel / JSON** directly in the BDD Feature Editor toolbar.
  - **Native .feature Loading**:
    - `TestSuiteLoader` natively supports `.feature` files; users can open and execute Cucumber BDD features directly in GUI and CI/CD.
  - **Headless CLI `--convert` Command**:
    - CLI command `java -jar nexttest-desktop.jar --convert <source> <target>` converts any format to any format headlessly in CI/CD pipelines.

## [1.0.0] - 2026-11-09

### Added
- **Native AES-GCM 256-bit Password Encryption**:
  - Authenticated encryption format (`ENC:GCM:<IV>:<Ciphertext>`) with PBKDF2 key derivation and random 96-bit IVs.
  - Zero-config default master key with instant override via `File` ➔ `Test Settings` ➔ `Security & Encryption`.
  - Secure action `enterEncryptedPassword` available across Web (Selenium & Playwright), Mobile (Appium), and Desktop (WinAppDriver & Robot).
  - Dynamic `{{PASSWORD}}` resolution in step values, request headers (`Authorization: Bearer {{PASSWORD}}`), and API payloads.
  - Password Masking: All passwords automatically masked with `••••••••` in logs, test evidence panels, and HTML reports.
  - Interactive **Password Encryptor (AES-GCM)** dialog (`Tools` ➔ `Password Encryptor`) with 1-click token generation, decrypt verification, and clipboard copy.
  - Live Browser Recorder auto-captures and auto-encrypts typed passwords directly into suite datasets.
  - Dedicated `Data` sheet in exported Excel files preserving `PASSWORD` key mappings.
- **Action Catalogue Verification & Harmonization**:
  - Reconciled action catalog to single source of truth: **214 actions, prefixes, and keyword directives** (200 core test execution actions, 3 dynamic syntax prefixes, 5 Java engine extensions, and 6 integrated platform capabilities in `help-actions.json`).
  - Implemented and verified all 11 previously missing action handlers across Selenium and Playwright runners: `api-GET`, `api-POST`, `api-PUT`, `api-DELETE`, `api-PATCH`, `typeAppend`, `selectDropDownValue`, `switchToIFrame`, `switchToDefaultFrame`, `acceptAlert`, and `scrollIntoView`.
  - Indexed and fully verified 7 core actions in `help-actions.json`: `type`, `switchTab`, `takeScreenshot`, `clearAndSendKeys`, `refresh`, `mouseHover`, and `validateVisualBaseline`.
  - Added dedicated sample verification suite in JSON and Excel formats: `sample-application/scenarios/20-verified-api-and-ui-actions.json` and `.xlsx`.
  - Added complete, numbered 1-to-214 index in `RUN_GUIDE.md`.
  - Realigned AI benchmarks and grounded documentation with engineering reality in `COMMANDS.md` and `HELP.md`.
  - Added `--report-dir` and `--reports-dir` CLI parameter support in `CiCdCliRunner`.
- **Packaging, Enterprise CI/CD & Open Source**:
  - Apache License 2.0 (`LICENSE`) across all distribution packages and source repositories.
  - Production-ready CI/CD templates for GitHub Actions (`github-actions-nexttest.yml`), Jenkins (`Jenkinsfile`), and GitLab CI (`gitlab-ci.yml`).
  - Removed duplicate 288MB fat JAR payload and redundant binary chunk copies in `create-distribution.ps1`.
- **Dual Automation Engines**: Seamlessly switch between Selenium WebDriver and Microsoft Playwright at runtime or via `--engine`.
- **AI Self-Healing Locators**: Automatic recovery on DOM shifts with multi-vector heuristic scoring and 1-click permanent suite updates.
- **Live In-Browser HUD Recorder**: Zero-extension floating heads-up display with element inspector and one-click assertion builder.
- **Executive Visual Reporting Dashboard**: Self-contained, air-gapped HTML reports with SVG animated donuts and latency waterfalls.
- **Perceptual Visual Regression**: Automated pixel diffing with split comparison and threshold overrides.
- **Cloud Grid Connectors**: Native support for BrowserStack, Sauce Labs, LambdaTest, and Selenium Grid v4 clusters.
- **Database Workbench**: Multi-connection SQL workbench for MSSQL, Oracle, MySQL, Postgres, SQLite, and MongoDB.

### Fixed
- Fixed Excel and JSON round-trip row preservation in data sheets and test suites.
- Fixed stale paths (`demo/student-registration/scenarios/...` ➔ `sample-application/scenarios/...`) and broken references in `RUN_GUIDE.md` and `HELP.md`.
- Removed all legacy branding (`MindQA` ➔ `NextTest`).
- Purged retired `.NET` references and exceptions from all runtime modules and guides.
- Fixed duplicate case label in `TestRunner.java`.
