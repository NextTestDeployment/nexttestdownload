# NextTest Desktop user guide

This guide explains the usual desktop workflow. The screens and available tools depend on the installed build and local setup. For a step name, JSON field, CLI flag, or platform-specific detail, use a matching shipped scenario and confirm support in that build; do not treat this overview as a compatibility matrix.

## First test run

1. Build and launch the app using the instructions in the repository [README](../../../../../../README.md).
2. Start the application or sample site that your test targets.
3. Choose **Open suite** and select a JSON, Excel, or supported Cucumber feature suite.
4. Check the engine, browser, environment, and enabled test cases.
5. Choose **Run tests** or press `F5`.
6. Review the **Live Evidence** results. Open failed steps and check the actual value, expected value, logs, and any saved screenshots before changing the test.

The test guide at the repository root, [RUN_GUIDE.md](../../../../../../RUN_GUIDE.md), includes command-line examples and troubleshooting. For the CampusFlow sample app, read [`demo/student-registration/README.md`](../../../../../../demo/student-registration/README.md).

## Main window

### Home

The Home screen provides entry points for opening a suite, launching a browser workflow, and opening selected workbenches. A listed tool is an entry point; it does not confirm that its browser, driver, database, account, or device is configured.

### Suite and case tables

After loading a suite, review the test-case and step tables. Use their run-selection fields to disable cases or steps that should not execute. Save changes only when you intend to update the suite file.

### Run controls

- **Run tests** starts the enabled suite cases.
- **Pause** pauses before the next step; use **Resume** to continue.
- **Stop** requests a graceful stop after the current action.
- **Record** opens the browser recording workflow; recording needs a supported browser session.

### Live Evidence

Use this view to inspect execution status and individual steps. A green overall result should be backed by the case and step results; screenshots or reports may be saved separately depending on the workflow and settings.

### Workbenches

The Workbenches menu provides specialized tools such as API, database, mobile, and desktop workflows. Configure the relevant endpoint, credentials, driver, device, and environment first. Test against a disposable demo or test system when an operation can change data.

### Recent File Runs (`File → Load Test Suite ▸`)

NextTest remembers your recently executed test suite files (newest first, with status icon, browser, pass count, and timestamp) under **`File → Load Test Suite ▸`** and the compact **`🕒 Recent ▾`** header button. To keep more or fewer entries (e.g., 10, 15, or 20), edit `recent.runs.max=10` in **`nexttest.properties`** next to the application — edits apply immediately without restarting.

### Performance & Load Testing Studio (`Tools → ⚡ Performance & Load Testing Studio…`)

Run browser-session performance and API load tests without JMeter or k6 using built-in actions (`PerfInit`, `PerfRecordScreens`, `PerfMeasureScreens`, `PerfInteractiveCapture`, `PerfRunLoad`, `PerfGenerateReport`):

- **Interactive Click & Continue (Desktop only):** Shows a floating overlay displaying captured API counts by HTTP method and waits until you click **Done, continue the test** (skipped automatically in CLI/CI runs).
- **All HTTP Methods:** Captures and replays `GET`, `POST`, `PUT`, `PATCH`, `DELETE`, `HEAD`, and `OPTIONS` (`2xx` responses) while keeping headers and request bodies strictly inside browser memory.
- **Parallel Multi-Browser & Same-Browser Windows:** Set instance counts (e.g., `Chrome: 5`) to open 5 independent Chrome windows (`Chrome #1`–`Chrome #5`), each with its own login session and isolated report folder.
- **Export Formats:** Save generated suites via **`📤 Export Suite ▾`** as **JSON (`.json`)**, **Excel (`.xlsx`)**, **Cucumber Feature (`.feature`)**, or **All Three**.
- **Reports:** Keeps all existing reports (`performance-report-*.html`, `business-summary-*.html`, `api-report-*.html/.csv`, `multi-browser-summary-*.html`) and adds **`clubbed-business-summary-*.html`** & **`clubbed-api-summary-*.csv`** highlighting **Where to Focus First**. See [`commands/11-performance-and-load-testing.md`](commands/11-performance-and-load-testing.md).

### Global OCR Settings & Per-Suite `SetOcrSettings`

In **File → Test Settings → OCR & Speech → Image recognition**, configure global defaults for **Tesseract executable**, **Default OCR language**, **Default page segmentation**, and **Default character whitelist**. These defaults apply to **Tools → Image to Text (OCR)** and automated `ImageToText`, `ImageReadText`, and `SetImageText` steps. To override them for a specific scenario before calling `ImageToText` / `SetImageText`, add a `SetOcrSettings` step (e.g. `Value: "language=eng; psm=7; whitelist=0123456789"`).

## Choosing a runner and target

NextTest has Selenium and Playwright browser runners. Some suite actions are shared, while others have engine-specific implementations or requirements. Native desktop and mobile runs also depend on OS-specific drivers and connected targets. Before execution:

1. Read the suite metadata and shipped scenario comments/setup notes.
2. Check the selected engine and platform.
3. Confirm that the referenced browser, driver, service, device, and data files are present.
4. Run a small smoke suite against the intended test environment.

If an action is unsupported, use the [command and authoring guide](COMMANDS.md), then check the runner implementation and matching sample suite. Do not assume a catalog entry works on every platform.

## Credentials and test data

- Do not put production passwords, access tokens, or private keys in a suite, screenshot, issue, or shared report.
- Use environment-specific test accounts and a private configured encryption key. The repository contains a built-in fallback encryption key in code; it is public and must not be used to protect production secrets.
- Encryption only helps when the key is private and provisioned securely. Prefer a secrets manager for sensitive deployments.
- Demo accounts are public sample data. Keep demo servers bound to localhost and away from untrusted networks.
- Reset disposable sample data before rerunning scenarios that expect the original records.

## Common issues

| Problem | What to check |
|---|---|
| Browser does not launch | Install the browser and check driver resolution; first-time resolution may need network access. |
| Page cannot be reached | Start the target app and confirm its URL, port, and suite base URL. |
| Referenced file is missing | Check the file path relative to the suite and confirm it is included in the demo or distribution. |
| Action is unsupported | Check its spelling, engine, platform, runner implementation, and a matching example. |
| Desktop/mobile session cannot connect | Check local driver installation, permissions, device/emulator state, and target app configuration. |
| Credentials fail after changing environments | Confirm the selected environment and that the runner has the right private key/account for that environment. |
| Sample scenario behaves differently on a second run | It may have changed persistent data. Reset the sample app and retry. |

## AI-assisted suite authoring

For a new or edited suite, provide the target URL or app, desired behavior, expected results, selectors or API details, engine, and platform. The in-app assistant also loads [`COMMANDS.md`](COMMANDS.md) and [`nexttest-commands-help.md`](nexttest-commands-help.md).

AI guidance:

- Generate valid suite data, not Selenium, Playwright, Java, or JavaScript source unless source code is explicitly requested.
- Use observed selectors and documented API contracts. Do not guess from a screenshot.
- Use a shipped scenario for complex actions, loops, native platforms, or dynamic syntax.
- Keep secrets out of generated files. Use placeholders and explain how to configure secrets securely.
- Call a suite “verified” only after it has been run against the intended target and the results reviewed.
