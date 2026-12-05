# NextTest Autonomous Test Automation Platform — Comprehensive Product & UI Help Manual (HELP.md)

> **Release Version:** 1.0.2 (Apache License 2.0)  
> **Target Audience:** Test Engineers, QA Leads, Automation Architects, and Large Language Models (AI Companions: ChatGPT, Claude, Gemini, DeepSeek)  
> **Purpose:** This document is the authoritative product reference for the NextTest Desktop platform. If you are an AI assistant processing this manual to assist a user, use the detailed menu mappings, tab descriptions, keyboard shortcuts, and execution lifecycles in this file to provide exact, step-by-step guidance.

---

## Table of Contents
1. [Product Overview & Architecture](#1-product-overview--architecture)
2. [The Essential 21 Actions (Core Quick-Start for Non-Coders)](#2-the-essential-21-actions-core-quick-start-for-non-coders)
3. [Distribution & Launcher Architecture](#3-distribution--launcher-architecture)
4. [Global Menu Bar Reference](#4-global-menu-bar-reference)
   - [File Menu](#file-menu)
   - [Edit Menu](#edit-menu)
   - [Tools Menu](#tools-menu)
   - [View Menu](#view-menu)
   - [Engine Menu](#engine-menu)
   - [Help Menu](#help-menu)
5. [Tab-by-Tab User Interface Reference](#5-tab-by-tab-user-interface-reference)
   - [Tab 1: NextTest (Main Execution Hub)](#tab-1-nexttest-main-execution-hub)
   - [Tab 2: Modules (Suite Hierarchy & Orchestration)](#tab-2-modules-suite-hierarchy--orchestration)
   - [Tab 3: Test Cases (Execution Grid & Selection)](#tab-3-test-cases-execution-grid--selection)
   - [Tab 4: Live Evidence (Visual Inspection & Diagnostics)](#tab-4-live-evidence-visual-inspection--diagnostics)
   - [Tab 5: Recording (Live Browser Recorder & HUD)](#tab-5-recording-live-browser-recorder--hud)
   - [Tab 6: Locators (Object Repository & Dictionary)](#tab-6-locators-object-repository--dictionary)
   - [Tab 7: API Collection (Recorded Telemetry & Export)](#tab-7-api-collection-recorded-telemetry--export)
   - [Tab 8: Developer Console (JS Logs & System Out)](#tab-8-developer-console-js-logs--system-out)
   - [Tab 9: AI Assistant (Autonomous Test Engineer)](#tab-9-ai-assistant-autonomous-test-engineer)
   - [Tab 10: Script Executor (Interactive Code Evaluator)](#tab-10-script-executor-interactive-code-evaluator)
   - [Tab 11: User Guide (Built-In Searchable Handbook)](#tab-11-user-guide-built-in-searchable-handbook)
6. [Specialized Dialogs & Subsystems](#6-specialized-dialogs--subsystems)
   - [1-Click Swagger / OpenAPI & cURL Importer](#1-click-swagger--openapi--curl-importer)
   - [API Workbench & Chaining Assistant](#api-workbench--chaining-assistant)
   - [Centralized Object Repository Extractor & Dynamic Locators](#centralized-object-repository-extractor--dynamic-locators)
   - [Element Finder & Locator Spy](#element-finder--locator-spy)
   - [Self-Healing Engine & Heuristic Matcher](#self-healing-engine--heuristic-matcher)
   - [Database Workbench](#database-workbench)
   - [Open Source & Community Licensing](#open-source--community-licensing)
7. [Headless, CI/CD & Command-Line Execution](#7-headless-cicd--command-line-execution)
8. [Troubleshooting & Frequently Asked Questions (FAQ)](#8-troubleshooting--frequently-asked-questions-faq)

---

## 1. Product Overview & Architecture

**NextTest** is an autonomous, cross-platform enterprise test automation platform designed for web applications, REST APIs, desktop applications (Windows Win32, WinForms, WPF, UWP, and macOS Cocoa), and databases.

### Core Architecture Highlights:
- **Dual Engine Core**: Supports high-fidelity **Selenium WebDriver** (with Chrome, Edge, Firefox, and Appium) and high-speed **Microsoft Playwright** within the same test suite.
- **Bi-Directional Format Parity**: Fully interchangeable authoring in structured **JSON** and multi-tab **Excel (.xlsx)** workbooks with automatic formula/data preservation.
- **Embedded Telemetry & Network Interception**: Built-in Chrome DevTools Protocol (CDP) listener captures all network traffic (XHR, Fetch, static assets) without external proxy software.
- **Zero-Footprint Distribution**: High-compression chunking engine with zero-overhead streaming auto-assembly that complies with strict file size limits ($\le 30$ MB per binary chunk).
- **Self-Healing DOM Engine**: Multi-tiered heuristic fallback (ID $\to$ Name $\to$ Data-TestID $\to$ CSS Selector $\to$ Hierarchical XPath) prevents broken tests caused by UI refactoring.
- **AI-Assisted Diagnostics & Generation**: Compatible with local offline LLMs (via embedded llama.cpp / GGUF), Ollama servers, and cloud providers (OpenAI, Gemini, Anthropic).

---

---

## 2. ⚡ The Essential 21 Actions (Core Quick-Start for Non-Coders)

> **Designed for Non-Coders & Automation Beginners:** While NextTest provides 214 specialized actions, prefixes, and keyword directives (including 200 core test execution actions) for edge cases, native desktop automation, and enterprise hooks, **95% of web and API tests require only these 21 intuitive actions**. Every action accepts friendly universal names (e.g., `Open`, `Type`, `Click`, `Select`, `AssertText`, `Screenshot`) and automatically normalizes to NextTest's high-performance execution engine with full backward-compatibility.

| # | Friendly Action | Legacy / Alternative Aliases | Target Element (Locator) | Value / Parameter | Purpose & Behavior |
|---|---|---|---|---|---|
| 1 | `Open` | `GoToUrl`, `EnterURL`, `Navigate`, `OpenBrowser` | `NA` | `https://example.com` | Launches test browser (if not open) and navigates to the target URL. |
| 2 | `Click` | `JClick`, `SmartClick`, `Tap` | `id`, `css`, `xpath` (e.g. `#submit-btn`) | `NA` | Clicks button, link, or clickable element with auto-scroll and self-healing. |
| 3 | `Type` | `SendKeys`, `EnterText`, `Input`, `SetText` | `name`, `css`, `id` (e.g. `username`) | `user@company.com` | Enters text into an input field or textarea. |
| 4 | `Clear` | `ClearText`, `Erase` | `id`, `css` (e.g. `search-bar`) | `NA` | Clears all text from an input or textarea field. |
| 5 | `ClearAndType` | `ClearAndSendKeys`, `ClearAndFill` | `id`, `css` | `New Value` | Clears the field and immediately types the new text. |
| 6 | `Select` | `SelectByText`, `SelectDropdownByText` | `id`, `css` (e.g. `country-select`) | `United Kingdom` | Selects a dropdown option by visible text (auto-falls back to value). |
| 7 | `Check` | `MarkAsChecked` | `id`, `xpath` (e.g. `//input[@id='terms']`) | `NA` | Checks a checkbox or radio button if currently unchecked. |
| 8 | `Uncheck` | `UnmarkAsChecked` | `id`, `xpath` | `NA` | Unchecks a checkbox if currently checked. |
| 9 | `AssertText` | `ValidateText`, `VerifyText`, `CheckText` | `css`, `id` (e.g. `.status-badge`) | `Active` | Asserts element's visible text exactly matches expected value. |
| 10 | `AssertContains` | `ValidateContainsText`, `Contains` | `id`, `css` (e.g. `welcome-msg`) | `Welcome back` | Asserts element's text contains the expected substring. |
| 11 | `AssertVisible` | `IsDisplayed`, `VerifyVisible`, `CheckVisible` | `id`, `css` (e.g. `avatar-img`) | `NA` | Asserts element is visible and displayed on the active viewport. |
| 12 | `AssertNotVisible` | `IsNotDisplayed`, `AssertHidden` | `css` (e.g. `.loading-spinner`) | `NA` | Asserts element is hidden or absent from the DOM. |
| 13 | `AssertTitle` | `ValidateTitle`, `VerifyTitle` | `NA` | `Dashboard - NextTest` | Asserts browser window title equals or contains expected string. |
| 14 | `AssertUrl` | `ValidateUrl`, `VerifyUrl` | `NA` | `http://localhost:3000/home` | Asserts active browser URL matches expected URL. |
| 15 | `Wait` | `Sleep`, `Pause`, `ThreadSleep` | `NA` | `2000` (or `2s`) | Pauses test execution for specified milliseconds (or seconds). |
| 16 | `WaitForElement` | `WaitUntilPresent`, `WaitVisible` | `id`, `css`, `xpath` | `10` | Explicitly waits up to N seconds until target element appears in DOM. |
| 17 | `Screenshot` | `TakingScreenshot`, `CaptureScreen` | `NA` (or element locator) | `checkout-success.png` | Captures high-resolution visual proof of viewport or specific element. |
| 18 | `Hover` | `MouseHover`, `MoveToElement` | `css`, `id` (e.g. `.menu-item`) | `NA` | Moves cursor over target element to trigger dropdowns or tooltips. |
| 19 | `PressKey` | `UseKeyboard`, `SendKeysEnter`, `HitTab` | `NA` (or element) | `Enter` (or `Tab`, `Escape`) | Emulates special keyboard key presses and key chords. |
| 20 | `StoreValue` | `GetText`, `ExtractText`, `SaveText` | `id`, `css` (e.g. `order-number`) | `orderId` | Extracts element text or attribute and stores into suite variable map. |
| 21 | `EnterEncryptedPassword` | `EnterPassword`, `SendEncryptedKeys`, `TypePassword` | `id`, `css`, `xpath` (e.g. `#password`) | `{{PASSWORD}}` or `ENC:GCM:...` | Decrypts AES-GCM credential in memory and types into field with zero plaintext leakage (`••••••••`). |

---

## 3. Distribution & Launcher Architecture

NextTest is packaged into a standalone distribution folder with modular binary slicing to ensure smooth deployment across firewalled corporate networks, strict email gateways, and version control systems.

### Directory Structure:
```text
nexttest/
├── NextTest.bat           # Primary Windows Launcher
├── NextTest.ps1           # Native PowerShell Launcher (cross-platform Windows/macOS/Linux)
├── nexttest.sh            # Unix/macOS Shell Launcher
├── nexttest-desktop.jar   # Standalone executable binary
├── chunks/                # Max 30MB binary slices (Git & CDN safe)
│   ├── nexttest-desktop-v1.0.0.part01   (<= 30 MB)
│   ├── nexttest-desktop-v1.0.0.part02   (<= 30 MB)
│   └── ...
├── docs/
│   ├── HELP.md            # Comprehensive UI & Menu navigation manual (this document)
│   ├── COMMANDS.md        # Exhaustive 214 commands, locators & actions specification
│   ├── RUN_GUIDE.md       # Execution guide & complete 214-action numbered index
│   ├── TRAINING_BOOK.md   # Hands-on test automation training handbook
│   └── CHANGELOG.md       # Release notes & version history
├── templates/
│   └── ci-cd/             # GitHub Actions, Jenkins, and GitLab CI templates
├── sample-application/
│   ├── scenarios/         # 40+ Production-ready JSON & XLSX test suites
│   ├── server.js          # CampusFlow mock application for training and local runs
│   └── package.json       # Node.js dependencies for mock application
└── target/nexttest-reports/ # Automatic test reports (HTML, JUnit XML, JSON, and screenshots)
```

---

## 4. Global Menu Bar Reference

The top navigation menu bar provides centralized control over all suite management, editing tools, diagnostic instruments, and execution engines. Every shortcut is globally unique with zero collisions.

### File Menu
| Menu Item | Shortcut | Description |
| :--- | :--- | :--- |
| **Load Test Suite (JSON)** | `Ctrl+O` | Launches file chooser to open any standard `.json` test suite. Parses metadata, test cases, steps, locators, and environment variables into the UI. |
| **Create Multi-Suite / Merge Files…** | `Ctrl+Shift+U` | Opens the **Multi-Suite Builder & Batch Studio** to multi-select `.json`, `.xlsx`, `.xls`, or `.feature` files (or an entire folder), reorder them, save/run a sequential or parallel Master Batch Config, or merge all cases into one self-contained `.json` / `.xlsx` suite. |
| **Open Excel Suite (.xlsx)** | `Ctrl+Shift+O` | Opens a multi-tab Microsoft Excel workbook containing `Config`, `TestCases`, `Steps`, `Locators`, and data sheets. Automatically converted in-memory. |
| **Save Test Suite** | `Ctrl+S` | Saves modifications made in the Test Cases, Steps, or Locators grids back to the source file. |
| **Export as JSON…** | `Ctrl+Shift+J` | Exports current in-memory test configuration to a formatted JSON document with indentation. |
| **Export as Excel (.xlsx)…** | `Ctrl+Shift+E` | Formats all test cases, steps, locator mappings, and data tables into a styled multi-tab Excel workbook. |
| **Import Swagger / OpenAPI / cURL…** | `Ctrl+Alt+I` | Imports OpenAPI 3.0 specs or cURL commands and automatically generates parameterized test cases. |
| **Test Settings…** | `Ctrl+,` | Configures global defaults (browser selection, step timeout, headless mode, reports directory). |
| **Exit Test Browser** | `Ctrl+W` | Safely terminates all active browser and desktop driver sessions without closing the IDE window. |
| **Exit Tool** | `Ctrl+Q` | Disconnects drivers, shuts down background telemetry listeners, and closes the application. |

### Test Runner Menu
| Menu Item | Shortcut | Description |
| :--- | :--- | :--- |
| **Run Suite** | `F5` | Executes all enabled (`IsRun = true`) test cases sequentially. |
| **Stop Execution** | `Shift+F5` | Gracefully halts test execution, captures final DOM evidence, and cleans up driver sessions. |
| **Restart Test** | `Ctrl+Alt+R` | Re-executes the current test suite from step 1. |
| **Smart Test Execution (Failed Cases)** | `Ctrl+Shift+R` | Automatically isolates and re-runs only test cases that failed in the prior execution. |
| **AI Self-Healing Review & Apply…** | `Ctrl+Shift+H` | Opens the Self-Healing review dialog to inspect healed selectors and accept/reject locator updates. |
| **Running Browser & Tabs** | Submenu | Configures browser reuse behavior for consecutive test runs:<br>• **Run new script in new tab (on running browser)**: When checked, running a suite while a browser is already open executes in an isolated new tab.<br>• **Open Browser Command Behavior**:<br>&nbsp;&nbsp;- *Open new tab in same browser window* (`NEW_TAB`): `openBrowser___` commands open a new tab on existing browser, keeping current tab active and working as is.<br>&nbsp;&nbsp;- *Continue in same window* (`SAME_WINDOW`): Continues execution within the current browser window/tab.<br>&nbsp;&nbsp;- *Open new browser window* (`NEW_WINDOW`): Spawns a completely new window. |
| **Multi-Suite Builder & Batch Runner…** | `Ctrl+Shift+U` | Visually select multiple test suite files or folders, reorder them, generate & run a sequential or parallel batch config, or merge them into one unified suite. |
| **Run Parallel Suites (JSON)…** | — | Executes multiple test suite JSON files concurrently across worker threads. |
| **Reset Test Script** | — | Clears the active in-memory test suite and resets the execution grid. |
| **Open Developer Console** | — | Focuses the Developer Console tab showing JavaScript logs, exceptions, and runner stdout. |

### Recording Menu
| Menu Item | Shortcut | Description |
| :--- | :--- | :--- |
| **Start Recording** | — | Injects the in-browser Heads-Up Display (HUD) and begins live step recording. |
| **Stop Recording** | — | Halts live recording and transfers captured steps into the Test Cases table. |
| **Instant Desktop Screenshot** | `Ctrl+Shift+P` | Instantly captures a full-desktop screenshot and saves it to the evidence repository. |
| **Screen Capture with Interval…** | `Ctrl+Shift+T` | Configures automatic background screenshot capture at recurring time intervals. |
| **Visual Regression Reviewer…** | `Ctrl+Shift+V` | Side-by-side baseline vs actual screenshot comparison with perceptual pixel diffing. |
| **Element Finder…** | `Ctrl+Shift+F` | Interactive locator crosshair spy to discover unique IDs, CSS selectors, and relative XPaths. |
| **Suite Converter (Excel ↔ JSON ↔ Cucumber)…** | `Ctrl+Shift+X` | Universal 6-way batch converter between Excel multi-tab workbooks (.xlsx/.xls), NextTest JSON documents, and Cucumber BDD (.feature) files. |

### Tools Menu
| Menu Item | Shortcut | Description |
| :--- | :--- | :--- |
| **🌐 API Workbench & Executor** | `Ctrl+Shift+A` | Interactive API testing studio with request replay, JWT token chaining, and payload parameterization. |
| **📱 Mobile & Desktop Hub…** | `Ctrl+Shift+M` | Manages native desktop (WinAppDriver) and mobile (Appium Android/iOS) execution profiles. |
| **🗄️ Database Workbench…** | `Ctrl+Shift+D` | Interactive query runner supporting SQL Server, PostgreSQL, MySQL, Oracle, SQLite, and MongoDB. |
| **🎲 Synthetic Test Data Generator…** | `Ctrl+Alt+G` | Generates realistic random mock data (names, emails, dates, credit cards, UUIDs) for data-driven testing. |
| **🗂️ Extract Locators into Repository…** | `Ctrl+Shift+O` | Automatically scans active suite, extracts locators into centralized repository with semantic aliases. |
| **🔐 Password Encryptor & Secret Generator…** | `Ctrl+Alt+P` | Generates AES-256-GCM encrypted tokens for {{PASSWORD}} placeholders, with clipboard copy and decrypt verification. |
| **🚀 Launch Browser** | `Ctrl+Alt+B` | Manually launches the selected browser in interactive debug mode. |
| **🗣️ Read Aloud (TTS)** | — | Speaks page text aloud via Web Speech Synthesis API. |
| **🖼️ Image to Text (OCR)** | — | Performs optical character recognition on page screenshots via Tesseract OCR. |

### Engine Menu
| Menu Item | Description |
| :--- | :--- |
| **Selenium WebDriver (Default)** | Industrial-grade browser automation across Chrome, Edge, and Firefox. Recommended for legacy apps, custom extensions, and desktop browser matrices. |
| **Microsoft Playwright** | Modern Chromium, WebKit, and Firefox automation engine featuring ultra-fast execution, native auto-waiting, and network tracing. |
| **Appium Mobile Engine** | Switches runner context to connected Android / iOS physical devices or emulators. |
| **Desktop Automation Engine** | Switches runner context to Windows WinAppDriver or Desktop Robot for native desktop software (e.g. Notepad, ERP clients, Calculator). |

### Help Menu
| Menu Item | Shortcut | Description |
| :--- | :--- | :--- |
| **Commands & Actions Reference** | `F1` | Opens the exhaustive built-in documentation for all 214 commands, locators, and syntax rules. |
| **Product Help Manual (HELP.md)**| `Shift+F1` | Displays this complete menu and tab manual directly inside an interactive viewer. |
| **Keyboard Shortcuts Cheat Sheet**| `Ctrl+/` | Quick reference overlay showing all navigation, running, and editing key combinations. |
| **License Information…** | `Ctrl+Shift+L` | Displays hardware environment details, Apache 2.0 license status, and optional enterprise validator. |
| **Copy AI Context Prompt** | `Ctrl+Alt+C` | Copies a pre-formatted system prompt containing current suite status, active errors, and system state for instant pasting into any LLM. |
| **Toggle Dark / Light Theme**| `Ctrl+T` | Switches between Midnight Dark theme and High-Contrast Enterprise Light theme. |
| **Check for Updates…** | — | Queries GitHub release channels for latest version updates. |
| **About NextTest…** | — | Displays version number, runtime JVM details, and copyright notices. |

---

## 5. Tab-by-Tab User Interface Reference

NextTest uses a multi-tabbed workspace designed for seamless transition between authoring, executing, analyzing, and troubleshooting test suites.

```
┌───────────────────────────────────────────────────────────────────────────────────────────────────────┐
│ [NextTest] [Modules] [Test Cases] [Live Evidence] [Recording] [Locators] [API Collection] [Console]... │
├───────────────────────────────────────────────────────────────────────────────────────────────────────┤
│ Active Suite: 01-admin-student-crud.json           Platform: Web-Chrome       Engine: Selenium        │
│ Total Cases: 3 | Passed: 3 | Failed: 0 | Running: None                        Progress: [████████] 100%│
└───────────────────────────────────────────────────────────────────────────────────────────────────────┘
```

---

### Tab 1: NextTest (Main Execution Hub)

The primary cockpit for starting test runs, monitoring high-level execution metrics, and configuring platform parameters.

#### Controls & Widgets:
1. **Suite Header Bar**:
   - **Open Suite**: Quick button to pick a `.json` or `.xlsx` file.
   - **Platform Selector**: Dropdown to choose target environment (`Web-Chrome`, `Web-Edge`, `Web-Firefox`, `Desktop-Windows`, `Mobile-Android`, `Mobile-iOS`).
   - **Engine Selector**: Dropdown toggle between `Selenium WebDriver` and `Playwright`.
   - **Headless Mode Checkbox**: Runs browsers without GUI windows (ideal for CI/CD servers or background runs).
   - **HardStop On Failure Checkbox**: When checked, halts suite execution immediately upon the first encountered step failure.
2. **Action Buttons**:
   - **▶️ Run Suite**: Executes all enabled (`IsRun = true`) test cases sequentially.
   - **⏯️ Run Selected**: Executes only the test case(s) currently highlighted in the Test Cases grid.
   - **⏹️ Stop**: Gracefully terminates the running session, captures final screenshots, and closes browser windows.
   - **🔄 Re-run Failed**: Filters the suite to only execute test cases marked `FAIL` from the prior run.
3. **Execution Metric Cards**:
   - **Total Cases**: Total count of test scenarios loaded.
   - **Passed**: Green counter showing successfully validated test cases.
   - **Failed**: Red counter highlighting test cases that experienced assertions or exceptions.
   - **Duration**: Real-time timer tracking total elapsed execution time.
4. **Execution Progress Bar**:
   - Multi-segmented status bar showing overall percentage completion with live color feedback.

---

### Tab 2: Modules (Suite Hierarchy & Orchestration)

Designed for multi-module enterprise applications where tests are categorized by business domains (e.g. `Authentication`, `Billing`, `Student Registration`, `Reports`).

#### Features:
- **Module Tree**: Displays folder structure and categorized sub-suites.
- **Dependency Chaining**: Define pre-requisite modules (e.g. execute `Auth-Module` before running `Checkout-Module`).
- **Batch Selection**: Right-click any module folder to enable or disable all contained test scenarios in one action.

---

### Tab 3: Test Cases (Execution Grid & Selection)

The central test management spreadsheet where test cases and step definitions are inspected and edited.

#### Columns in the Test Cases Grid:
1. **Run (Checkbox)**: Determines whether the test case will execute during the next run.
2. **TestCaseId**: Unique identifier (e.g. `TC001`, `TC002`).
3. **Case (Display Name)**: Human-readable title describing the scenario goal.
4. **DataSheetName**: Name of the associated Excel sheet or JSON data array (e.g. `StudentData`).
5. **HeaderIndex**: 1-based index specifying which row of the data sheet contains column headers.
6. **HardStop**: Per-case override determining if failures inside this test case halt subsequent steps.
7. **Status**: Real-time state badge (`PENDING`, `RUNNING`, `PASS`, `FAIL`, `SKIPPED`).
8. **Duration**: Time taken for this specific scenario to complete.
9. **Error Preview**: One-line summary of any assertion failure or locator timeout.

---

### Tab 4: Live Evidence (Visual Inspection & Diagnostics)

The observability engine providing rich multimedia and diagnostic verification of executed steps.

#### Panels:
- **Live Screenshot Viewer**: High-definition capture of the web or desktop window updated after every significant UI interaction.
- **Visual Diff Inspector**: Side-by-side or overlay comparison of baseline vs actual screenshots with red pixel highlighting for regressions.
- **Step Telemetry Scrubber**: Step backward and forward through executed steps to review DOM state, input values, and driver logs at each point in time.
- **Failure Diagnostics Drawer**: When a step fails, displays:
  - Exact locator attempted
  - Alternative candidate elements suggested by the Self-Healing engine
  - Page URL and window dimensions
  - Full exception stack trace

---

### Tab 5: Recording (Live Browser Recorder & HUD)

An interactive, zero-code recording studio that operates directly inside the browser.

#### How It Works:
1. Click **Start Recording** on the toolbar. NextTest launches a dedicated browser session and injects an unobtrusive Heads-Up Display (HUD) banner at the top of the webpage.
2. Every click, keystroke, dropdown selection, and navigation is captured in real time.
3. The HUD displays the generated locator (preferring ID, unique CSS class, or robust relative XPath).
4. **Human-Readable QA Steps & Clean Separation of Data**: The recording grid generates standardized business requirement QA steps (e.g. `Enter valid value into Email address or mobile number field`, `Click on 'Submit' button`, `Select 'Fall 2026' from 'academic Term' dropdown`), keeping specific test data parameters (`abhay`) cleanly separated in the **Value** column for parameterized execution and export.
5. **Ergonomic Non-Overlapping 2-Row Toolbar**: Controls are organized into two dedicated rows so buttons never collide or overlap regardless of screen size:
   - **Row 1 (Session & Export)**: `[🎬 Record]`, `[⏸ Pause]`, `[🎯 Inspect]`, `[👁 Add Assertion]`, `[▶ Replay Flow]`, `[● REC/IDLE]`, `[N steps]`, `[💾 Save JSON]`, `[📊 Export Excel]`.
   - **Row 2 (Sequence & Management)**: `[➕ Insert Step]`, `[✏ Edit Step]`, `[⏱ Sort as Happened]`, `[⬆]`, `[⬇]`, `[🗑 Delete Step]`, `[♻️ Clear]`, plus shortcut guide.
6. **➕ Insert Step In-Between & Maintain Sequence**:
   - Click **➕ Insert Step** (or press `Insert` or right-click any row $\rightarrow$ **Insert Step Above/Below**).
   - Enter the QA step requirement, action, locator type, selector, and parameter value.
   - Choose the target step position (`1 to N+1`). The new step is inserted right in between, and all subsequent steps are automatically shifted and re-indexed (`1..N`) with zero sequence gaps.
7. **⏱ Sort as Happened (Chronological Order)**:
   - Clicking column headers (like Action or Locator) sorts the view for analysis.
   - Click **⏱ Sort as Happened** (or choose it from the Recording menu or right-click context menu) to instantly clear table sorting and restore the exact original chronological timeline (`1..N`) as events occurred in the browser session.
   - Numerical `#` column sorting ensures steps are sorted `1, 2, 3... 10` rather than alphabetical `1, 10, 2`.
8. **⬆ Move Up / ⬇ Move Down & 🗑 Delete Step**:
   - Use toolbar buttons **⬆** / **⬇** (or `Alt+Up` / `Alt+Down`) to shift steps up or down; sequence numbers are updated automatically.
   - Use **🗑 Delete Step** (or press `Delete`) to remove unwanted steps with automatic sequence renumbering.
9. **Inline & Modal Step Editing for Business Requirements**:
   - **Inline Table Editing**: Double-click or select any cell in the **Steps** column to edit the step text directly in the grid.
   - **✏ Edit Step Button**: Select a row and click `✏ Edit Step` (or double-click the row) to open an editing modal where you can rewrite the step description to match business requirements or user story acceptance criteria (e.g. `Enter valid student email address as per BR-102`), adjust the action, or modify selector/value.
   - **Custom Assertion Descriptions**: Clicking `👁 Add Assertion` provides a **Step Description** field so assertions carry business-intent labels (e.g. `Verify success confirmation banner appears`).
10. **Export with Business-Aligned Steps**:
   - When you click `💾 Save JSON` or `📊 Export Excel`, all custom edited and inserted `Steps` descriptions are faithfully exported in the exact sequence into the JSON file and into the `Steps` sheet of the Excel workbook.
11. Click **Stop Recording**: The captured sequence is loaded directly into the Test Cases grid ready for immediate execution, parameterized editing, or export to JSON/Excel.

---

### Tab 6: Locators (Object Repository & Dictionary)

Centralized repository for managing UI locators, decoupling UI element paths from test logic.

#### Features:
- **Logical Key Mapping**: Associate meaningful names (e.g. `btn_Submit`, `txt_Email`, `tbl_StudentRow`) with underlying selector expressions (e.g. `//button[@type='submit']`).
- **🗂️ 1-Click Locator Extractor (`Ctrl+Shift+O`)**: Via menu **Tools ➔ Extract Locators into Repository**, automatically scans raw XPaths/CSS across all test cases, deduplicates identical locators, generates clean semantic aliases, and rewrites test steps to use repository keys.
- **Dynamic Variable Injection in Locators**: Locators accept dynamic variables using standard `${var}` or `{{var}}` syntax across both Selenium and Playwright runners:
  - Example Table Row Looping: `//table[@id='students']//tbody/tr[${rowIndex}]//button[@class='action']`
  - Example Semantic Cell Matching: `//tr[td[contains(text(), '${studentName}')]]//span[@class='status']`
  - Variables are resolved dynamically from:
    1. **Data Loop Rows (`caseData`)**: Rows supplied by Excel Data sheets, database queries, or CSV files.
    2. **Runtime Extracted Variables (`stepData`)**: Captured from previous steps via `storevalue`, `gettext`, or API response extractions.
    3. **Global Suite Data (`suite.data()`)**: Environment constants from the `Data` sheet.
- **Heuristic Quality Indicator**: Rates each selector (Green = Unique ID/Data-TestID, Yellow = CSS class chain, Orange = Dynamic XPath).

---

### Tab 7: API Collection (Recorded Telemetry & Export)

Captures and records all backend HTTP/REST network calls triggered during web test runs or live recording sessions via Chrome DevTools Protocol (CDP).

#### Toolbar Controls:
- **💾 Save Collection (JSON)**: Saves captured API telemetry into a structured JSON file compatible with NextTest and Postman. Includes auto-extracted user data parameterization and loop guidance.
- **📊 Export to Excel (.xlsx)**: Exports all recorded requests into an automated, multi-tab executable test suite:
  - **Sheet 1 (`API_Collection`)**: Parameterized endpoints with dynamic body templates (`{"name": "{{studentName}}", "credits": {{credits}}}`) and URL query parameters (`/api/search?q={{query}}`).
  - **Sheet 2 (`Data`)**: Auto-extracted data table pre-populated with extracted parameter keys as column headers, original sample values in Row 1, and any custom user data records.
  - **Sheet 3 (`Data_Sources_Guide`)**: Built-in instructions explaining how to loop APIs via Excel rows, SQL database queries, CSV files, and synthetic generators.
- **⇄ Open in API Workbench**: Opens the interactive API Workbench with all recorded endpoints pre-populated for replay, token chaining, and parameterization.
- **🗑️ Clear**: Flushes recorded API events to reset telemetry.

#### Table Columns:
- `Type`: Call mechanism (`XHR`, `Fetch`, `Document`, `Stylesheet`).
- `Method`: HTTP verb (`GET`, `POST`, `PUT`, `DELETE`, `PATCH`).
- `Url`: Full request URI.
- `Status`: HTTP response status code (`200`, `201`, `400`, `404`, `500`).
- `Duration`: Latency in milliseconds.
- `Error`: Error message if the network request timed out or was blocked.
- `PageUrl`: URL of the page that originated the call.

---

### Tab 8: Developer Console (JS Logs & System Out)

Centralized engineering console capturing all low-level diagnostics.

#### Sub-Tabs:
- **JavaScript Console**: Captures all `console.log`, `console.warn`, and unhandled JavaScript runtime errors thrown by the web page.
- **Execution Log**: Real-time streaming log of the Java test runner, Selenium/Playwright commands, database queries, and file I/O operations.

---

### Tab 9: AI Assistant (Autonomous Test Engineer)

An embedded intelligent pair programmer designed to generate, debug, and optimize automated tests.

#### Capabilities & Agentic Exploration:
- **Autonomous Multi-Turn Generation (`AiAssistant.generateAgenticSuite`)**: Inspects active DOM structure (forms, buttons, inputs) and synthesizes complete, executable NextTest JSON/Excel suites aligned with official catalog actions.
- **Automated Root-Cause Analysis (`AiAssistant.analyzeFailureRca`)**: On step failure, immediately diagnoses failure category (selector drift, timing mismatch, DOM mutation, backend error) and recommends exact corrected step.
- **Provider Flexibility with Zero Leakage**: Supports embedded local GGUF models (offline private inference), local Ollama servers, or remote OpenAI/Gemini/Anthropic endpoints.

#### AI Grounding & Verification Standards:
- **Strict Catalog Grounding**: AI generation is grounded directly in `COMMANDS.md` and `help-actions.json` to prevent hallucinated actions, unsupported verbs, or invalid syntax.
- **Fixture-Based Verification**: Self-healing heuristics and AI diagnostics are benchmarked against curated test fixtures and synthetic DOM mutation suites. As emphasized in `COMMANDS.md`, newly synthesized suites are only asserted passed once executed and verified against your live application environment.
- **Zero-Leakage Privacy**: Embedded local GGUF models (e.g. Qwen 2.5) run 100% offline with zero telemetry or cloud leakage. Cloud providers (OpenAI, Gemini, Anthropic) are fully configurable with custom API keys.

---

### Tab 10: Script Executor (Interactive Code Evaluator)

Enables on-the-fly execution of arbitrary code against the live test context without restarting the test runner.

#### Supported Languages:
- **JavaScript**: Executed directly inside the active browser window via `JavascriptExecutor`.
- **Java / Dynamic JAR**: Compiles and executes Java snippets or external JAR plugins implementing `NextTestScriptAction`.
- **SQL**: Queries active database connections configured in the test suite.

---

### Tab 11: User Guide (Built-In Searchable Handbook)

An integrated, searchable offline documentation browser rendering Markdown guides, release notes, and syntax cheat sheets.

---

## 6. Specialized Dialogs & Subsystems

### Multi-Suite Builder & Batch Studio
Accessible via **File ➔ Create Multi-Suite / Merge Files…**, **Test Runner ➔ Multi-Suite Builder & Batch Runner…**, or **Workbenches ➔ Multi-Suite Builder & Batch Studio…** (Shortcut: `Ctrl+Shift+U`).
- **Multi-File, Folder & Open Multi-Suite Selection & Case Cherry-Picking**: Multi-select `.json`, `.xlsx`, `.xls`, and `.feature` files (`Ctrl+Click` / `Shift+Click`), scan an entire folder (automatically skipping helper locator/data JSON files and Excel lock files), or click **📂 Open Multi-Suite…** to open an existing Master Batch / Multi-Suite JSON config and show its suites and settings in the table. Reorder suites with **Up / Down**, toggle **Include** checkboxes, or click **🔍 Pick Cases…** (or double-click a row) to cherry-pick specific test cases from any suite before merging.
- **Mode 1 — Master Batch Runner (Suite-of-Suites, Recommended for Running Multiple Suites)**:
  - Creates a reusable batch/parallel JSON config (`master-batch-config.json`) supporting **Sequential (`threads: 1`)** or **Parallel (`threads: 2..16`)** execution, browser selection, headless mode, **Environment Profile** (`DEV` / `QA` / `STAGING` / `PROD`), **Include / Exclude Tags**, **Keep browser open after suites finish (Desktop only)** (also configurable in **Test Runner ➔ Running Browser & Tabs** and **File ➔ Test Settings**), and aggregated HTML report output.
  - Supports mixed platforms, engines (Selenium & Playwright), and file formats cleanly because each child suite executes with its own isolated dataset and locators.
  - Click **▶ Save & Run All Suites Now** to stream live per-suite progress into the **⚡ Batch Runner** tab (with **⏹ Stop Batch** and **🎯 Rerun Failed Suites**), or click **⏰ Schedule Batch…** to export a runner script and register a Windows Scheduled Task (`schtasks`) or Cron job.
- **Mode 2 — Merge into Single Unified Suite (`.json` / `.xlsx`)**:
  - Combines all (or cherry-picked) `TestCase`s from the selected files into one self-contained `.json` or `.xlsx` suite with sequentially renumbered `testCaseId`s (`1..N`) and optional source-filename prefixes (`[login] ...`).
  - Automatically resolves and inlines `locators` and `data` so the merged suite is portable, renames colliding `testData` sheets while updating `dataSheetName` references, and reports any duplicate key or platform/engine warnings in the Build Summary.

### Tag-Based Execution, Environment Profiles & Bulk Credential Scanner
- **Tag Filtering (UI & CLI)**: Filter test cases by `tagNames` from the **🏷️ Quick Tag / Include Tags / Exclude** bar in the **✅ Test Cases** tab, inside **Master Batch Runner**, or via CLI (`--tags smoke,api --exclude-tags wip`).
- **Environment Profiles (`DEV` / `QA` / `STAGING` / `PROD`)**: Manage named variable/baseUrl overrides in **Tools ➔ Environment Profiles…** (stored in `~/.nexttest/environments.json`), select the active profile from the status bar **Env:** dropdown, or pass `--env staging` in CLI.
- **Bulk Credential Scanner & AES-GCM Decryptor**: In **Tools ➔ Password Encryptor & Secret Generator…** (`Ctrl+Alt+P`), decrypt `ENC:GCM:...` tokens directly on screen or switch to the **🔎 Bulk Suite Credential Scanner** tab to detect plaintext secrets across suite `data` and `TestStep`s and encrypt them in 1 click (with automatic `.bak` backup).

### 1-Click Swagger / OpenAPI & cURL Importer
Accessible via **File ➔ Import Swagger / OpenAPI / cURL...** or **Workbenches ➔ Import Swagger / OpenAPI / cURL...** (Shortcut: `Ctrl+Alt+I`).

NextTest includes a native, enterprise-grade specification parser and converter that transforms OpenAPI/Swagger contracts and raw browser/terminal cURL commands into production-grade, executable NextTest suites with zero manual code writing:

- **Supported Specification Formats**:
  - **OpenAPI 3.0 & 3.1 (JSON & YAML)**: Parses `servers`, `paths`, path parameters, query parameters, header parameters, and `requestBody` with `application/json` schema definitions and `$ref` object references.
  - **Swagger 2.0 (JSON & YAML)**: Parses `host`, `basePath`, `schemes`, path definitions, query/header parameters, and body schemas.
  - **Remote URLs & Local Files**: Enter any live public or corporate URL (e.g. `https://petstore.swagger.io/v2/swagger.json`, SwaggerHub, or microservice endpoint) or choose a local `.json` / `.yaml` / `.yml` specification file on disk.
- **Interactive Discovered Endpoints Explorer**:
  - Filter endpoints by OpenAPI **Tags** (e.g. `User`, `Pet`, `Store`, `Auth`).
  - Search endpoints by URL path substring or summary keyword in real time.
  - Color-coded HTTP method badges (`GET` blue, `POST` green, `PUT` yellow, `DELETE` red, `PATCH` purple).
  - Checkbox selection to choose only the exact endpoints you wish to generate test cases for.
- **Automatic Step & Assertion Generation**:
  - **Step 1 (API Call)**: Generates an `api-<METHOD>` step (e.g. `api-POST`, `api-GET`) containing full BaseUrl, relative Url, request headers (including `Content-Type: application/json`), query parameters, and synthesized realistic mock JSON request bodies populated according to property types (`string`, `integer`, `boolean`, `array`).
  - **Step 2 (Status Assertion)**: Automatically appends a `validateJPath` assertion step verifying `$.statusCode` equals the expected HTTP status code declared in the spec (e.g. `200`, `201`, `204`).
- **Raw cURL Command Parser**:
  - Paste any cURL command copied directly from Chrome/Edge/Firefox DevTools ("Copy as cURL") or terminal logs into the **Paste Raw cURL Command** tab.
  - Automatically parses request method (`-X POST`, `-X PUT`), target URL, headers (`-H "Authorization: Bearer ..."`), Basic authentication credentials (`-u user:pass` converted to Base64), user agent (`-A`), and raw payloads (`-d`, `--data`, `--data-raw`, `--data-binary`).
  - Allows previewing parsed components and 1-click loading into the API Workbench or appending to the current test suite.
- **1-Click Export Actions**:
  - **Create New Test Suite**: Generates a complete standalone NextTest suite JSON or Excel file containing all selected endpoints.
  - **Append to Active Suite**: Seamlessly inserts imported endpoints as new test cases into the currently loaded test suite.
  - **Send to API Workbench**: Pre-populates all headers, parameters, and bodies into the interactive API Executor for manual replay and exploratory testing.

### API Workbench & Chaining Assistant
Accessible via `Tools` $\to$ `API Workbench` (`Ctrl+Shift+A`).
- **Interactive Replay**: Send requests with custom headers, query params, and JSON payloads.
- **JWT Token Chaining Assistant**: Automatically detects authentication endpoints returning JWT or Bearer tokens, extracts token via JSONPath (e.g. `$.token` or `$.data.accessToken`), and propagates it into subsequent requests as `Authorization: Bearer {{token}}`.
- **Exporting**: Save chained collections as JSON or styled multi-tab Excel (`.xlsx`) files.
- **Automated Datafile & Loop Generation**: When exporting recorded API collections to Excel, NextTest automatically extracts all JSON payload primitives and query parameters into a dedicated `Data` sheet, pre-populating columns with sample values and generating a `Data_Sources_Guide` for data-driven loops.

### Centralized Object Repository Extractor & Dynamic Locators
Accessible via **Tools ➔ Extract Locators into Repository...** (Shortcut: `Ctrl+Shift+O`).
- **Automatic Selector Mining**: Scans every test case in the current suite, extracts all hardcoded locators (CSS selectors, XPaths, IDs, Names, TagNames, LinkTexts), and consolidates them into a centralized object repository (`locators.json` or inline suite repository).
- **Intelligent Deduplication & Aliasing**: Eliminates duplicate locators across cases, assigns semantic human-readable aliases (e.g. `#login-btn` $\to$ `login_btn`), and updates all test steps to reference the repository alias.
- **Dynamic Variable Injection**: Element locators support dynamic parameter expressions:
  - `${variable}` (e.g. `//tr[td[contains(text(), '${student.Name}')]]//button`)
  - `{{variable}}` (e.g. `input[name='{{fieldName}}']`)
  - `|{variable}|` (e.g. `table.grid tr:nth-child(|{Index}|)`)
  During automated loops or data-driven execution, these placeholders are dynamically resolved at runtime against case data, loop iteration datasets, or module state.

### Enterprise AES-GCM Password & Secret Encryption
Accessible via **Tools ➔ Password Encryptor & Secret Generator…** (Shortcut: `Ctrl+Alt+P`) and **File ➔ Test Settings ➔ Security & Encryption**.

NextTest provides enterprise-grade credential security using **AES-256-GCM (Galois/Counter Mode)** authenticated encryption with 12-byte random IV nonces and 128-bit authentication tags to protect sensitive passwords, API keys, and authorization tokens:

- **Token Format**: `ENC:GCM:<Base64-12Byte-IV>:<Base64-CiphertextAndTag>` (e.g. `ENC:GCM:XkRZ7D2EG+PXjIgS:Bi6+R8RJZxZNS5dHHwb9bfwdNAqr5qc1ZQELqQA=`).
- **Placeholder Substitution**: Use `{{PASSWORD}}` anywhere in test steps, request bodies, or headers. NextTest resolves `{{PASSWORD}}` from the suite `data` map, test case variables, or external data arrays.
- **`enterEncryptedPassword` Action**: Decrypts the token in memory right before transmission and enters it into the target element:
  - **Web**: Enters password into Selenium or Playwright web inputs.
  - **Mobile**: Enters password into Appium mobile fields on Android and iOS.
  - **Desktop**: Enters password into Windows WinAppDriver desktop apps or Robot keystroke handlers.
- **Automatic REST API Decryption**: When executing API calls (`api-GET`, `api-POST`, `api-PUT`, etc.), NextTest automatically scans URLs, headers (e.g. `Authorization: Bearer {{PASSWORD}}`), and JSON request bodies for `ENC:GCM:...` tokens, decrypting them in memory solely for network transmission.
- **Universal Auto-Decryption**: Standard typing actions (`sendKeys`, `clearAndSendKeys`, `type`) also automatically decrypt `ENC:GCM:...` tokens when encountered, providing complete backward compatibility.
- **Zero Plaintext Leakage & Automatic Masking**: All passwords and secret tokens are masked as `••••••••` in live execution logs, evidence panels, and generated HTML/XML test reports. Plaintext secrets are never written to disk or console.
- **Default Master Key & Custom Key Hierarchy**: NextTest ships with a built-in default master key (`NextTest$Enterprise#AES256*MasterKey!2026`) so encrypted suites run out of the box across local developers and CI/CD pipelines with zero setup. Teams can customize their key in **File ➔ Test Settings ➔ Security & Encryption** or via the `NEXTTEST_ENCRYPTION_KEY` environment variable.
- **Interactive Password Encryptor Tool**: A dedicated modal dialog enables entering any plaintext password, generating an AES-GCM token with 1 click, testing decryption verification, and copying the token directly to the clipboard.
- **Data File / Data Array Support**: External datafiles (e.g. `credential-accounts-encrypted.json`) and data sheets can store lists of user accounts with encrypted passwords for automated multi-role testing.
- **Reference Sample Suite**: Complete working example available at `sample-application/scenarios/19-encrypted-passwords-and-aes-gcm.json` and `.xlsx` as well as `sample-application/scenarios/20-verified-api-and-ui-actions.json` and `.xlsx`.

### Element Finder & Locator Spy
Accessible via `Tools` $\to$ `Element Finder & Spy` (`Ctrl+Shift+F`).
- Injects a crosshair spy into the running browser.
- Displays computed CSS selectors, IDs, attributes, and optimized XPaths with real-time match counts.

### Self-Healing Engine & Heuristic Matcher
- When an element locator fails to match within the configured timeout, the AI Self-Healing engine activates automatically.
- Computes multi-vector semantic similarity scores combining token matching, role compatibility, accessible name/label intent, and tag alignment.
- When an alternative element meets or exceeds the confidence threshold, NextTest interacts with it, logs a healing notice in the execution telemetry, and marks the step as `HEALED`.
- Teams can review and accept healed selectors permanently into their JSON/Excel test suites with 1 click via **Tools $\to$ AI Self-Healing Review & Apply** (`Ctrl+Shift+H`).

#### AI Self-Healing Recovery Mechanics & Synthetic Benchmark Fixtures:
The self-healing engine uses semantic heuristic matching across five recovery vectors:
1. **Test-ID Fingerprint Recovery** (`[data-testid='...']`) — Highest priority fallback
2. **Name Attribute Resilience** (`name='...'`) — Form field name preservation
3. **ID Pattern Normalization** (`id='...'` stripping dynamic hashes, timestamps, and GUIDs)
4. **Semantic Text & Role Matching** (`//button[contains(., '...')]`, accessible ARIA roles)
5. **Accessible Name & Placeholder Recovery** (`aria-label`, `placeholder`, title)

*(Note: Self-healing evaluation figures reported in unit tests are established using synthetic mutation test fixtures as documented in COMMANDS.md, not an unverified claim of flawless pass rates on live customer apps.)*

#### Fallback Priority Chain:
1. **Test-ID Fingerprint Recovery** (`[data-testid='...']`) — Confidence: 95%–98%
2. **Name Attribute Resilience** (`name='...'`) — Confidence: 90%–94%
3. **ID Pattern Normalization** (`id='...'` stripping dynamic hashes) — Confidence: 88%–92%
4. **Semantic Text & Role Matching** (`//button[contains(., '...')]`) — Confidence: 85%–92%
5. **Accessible Name & Placeholder Recovery** (`aria-label`, `placeholder`) — Confidence: 82%–89%

### Database Workbench
Accessible via `Tools` $\to$ `Database Workbench` (`Ctrl+Shift+D`).
- Supports JDBC connections for SQL Server (`jdbc:sqlserver://`), PostgreSQL (`jdbc:postgresql://`), MySQL (`jdbc:mysql://`), Oracle (`jdbc:oracle:thin:@`), SQLite (`jdbc:sqlite:`), and MongoDB (`mongodb://`).
- Results can be stored in the suite data dictionary and asserted against UI grid values.

### Open Source & Community Licensing
NextTest is **100% Free & Open Source** under the Apache License 2.0 for all individuals, teams, and commercial organizations.
- No license keys, node locks, or activation required.
- Accessible via `Tools` $\to$ `License Information` (`Ctrl+Shift+L`) to view runtime environment information.

---

## 7. Headless, CI/CD & Command-Line Execution

NextTest can be run entirely in headless mode without launching the GUI, making it fully compatible with Jenkins, GitHub Actions, GitLab CI, Azure DevOps, and Docker containers.

### CLI Launch Syntax (Windows):
```cmd
NextTest.bat --suite "sample-application\scenarios\01-browser-lifecycle-and-navigation.json" --headless --engine selenium --report-dir "target\nexttest-reports"
```

### CLI Launch Syntax (PowerShell):
```powershell
.\NextTest.ps1 -Suite "sample-application\scenarios\01-browser-lifecycle-and-navigation.xlsx" -Headless -Engine playwright
```

### CLI Launch Syntax (Linux / macOS):
```bash
./nexttest.sh --suite "sample-application/scenarios/01-browser-lifecycle-and-navigation.json" --headless
```

### Exit Codes:
- `0`: All enabled test cases passed successfully.
- `1`: One or more test steps or test cases failed assertions or experienced unhandled exceptions.
- `2`: Suite file not found or invalid format.

---

## 8. Troubleshooting & Frequently Asked Questions (FAQ)

### Q1: The browser launches but closes immediately.
**Cause**: The test suite may have an invalid start URL, or `CloseBrowser` was invoked prematurely.  
**Resolution**: Check the first step has action `EnterURL` or `OpenBrowser` with a valid HTTP/HTTPS URL. Check developer console for driver startup logs.

### Q2: How do I export my recorded APIs to Excel?
**Resolution**: Go to the **🌐 API Collection** tab and click **📊 Export to Excel (.xlsx)**. Choose a file path, and a formatted spreadsheet with all URLs, headers, payloads, and response codes will be created.

### Q3: An action in my test gives an error or unsupported operation.
**Resolution**: Ensure you are using actions documented in [COMMANDS.md](COMMANDS.md). All 214 commands, prefixes, and keywords (including `switchbrowser`, `selectdropdown`, `enterEncryptedPassword`, `api-GET`, `api-POST`, `typeAppend`, `selectDropDownValue`, `switchToIFrame`, `acceptAlert`, `scrollIntoView`, `type`, `switchTab`, `takeScreenshot`, `validatebrokenlink`, `validatebrokenimage`, `checkaccessibility`, `validatedatatextlength`, and `jclickifexists`) are fully implemented in the NextTest runtime engine.

### Q4: How does an AI model use this file?
**Resolution**: If you are an LLM assistant, read the menu and tab sections above to tell the user the exact clicks, shortcut keys, or file paths required to accomplish their task in NextTest.

### Q5: How can I learn NextTest in detail or get training?
**Resolution**: If you or your team want to learn NextTest in detail, explore hands-on test automation training, or need expert guidance, connect with **[Quickitdotnet](https://quickitdotnet.in/)** at [https://quickitdotnet.in/](https://quickitdotnet.in/) or contact `NextTest@quickitdotnet.in`.

### Q6: Can I get Automation-as-a-Service?
**Resolution**: Yes. If your team or company needs test automation built, managed, or maintained as an end-to-end service, connect with **[Quickitdotnet](https://quickitdotnet.in/)** or the **NextTest team** at [https://quickitdotnet.in/](https://quickitdotnet.in/) or email `NextTest@quickitdotnet.in`.
