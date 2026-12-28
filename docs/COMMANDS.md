# NextTest Commands and AI Test Authoring Guide

This is the concise suite-authoring reference loaded into the in-app AI assistant. The assistant also receives [`nexttest-commands-help.md`](nexttest-commands-help.md) and the grouped command & scenario guides under [`commands/`](commands/README.md) (covering all 228 catalog actions across 11 focused `.md` files). This guide describes the repository version; for a different installed release, prefer examples and `--help` output from that release.

### Grouped Command Guides (`docs/commands/`)
- [`commands/01-browser-windows-tabs-frames.md`](commands/01-browser-windows-tabs-frames.md) — Browser launch, tabs, popups, iframes, mobile viewport
- [`commands/02-clicks-mouse-and-scrolling.md`](commands/02-clicks-mouse-and-scrolling.md) — Clicks, hover, drag-and-drop, parent-child clicks, scrolling
- [`commands/03-forms-inputs-keys-dropdowns.md`](commands/03-forms-inputs-keys-dropdowns.md) — Inputs, encrypted passwords, keyboard keys, dropdowns, checkboxes, uploads
- [`commands/04-assertions-text-and-elements.md`](commands/04-assertions-text-and-elements.md) — Text/URL/title/attribute assertions, counts, table sorting
- [`commands/05-loops-conditions-and-flows.md`](commands/05-loops-conditions-and-flows.md) — `goto`, `loopStart`/`loopEnd`, `ElementExistsSetModule`/`ElementNotExistsSetModule` repeat loops, `CallFlow`
- [`commands/06-variables-data-dates-and-directives.md`](commands/06-variables-data-dates-and-directives.md) — Module/case/step variables, `SetDate`, `!Gen->`, `!D->`, `!File->`, `!MTC->`
- [`commands/07-alerts-screenshots-visual-and-cdp.md`](commands/07-alerts-screenshots-visual-and-cdp.md) — Alerts, screenshots, `validateVisualBaseline`, CDP mocking/throttling
- [`commands/08-ocr-and-speech.md`](commands/08-ocr-and-speech.md) — `SetOcrSettings`, `ImageToText`, `ImageReadText`, `SetImageText`, `SpeakSelectedText`
- [`commands/09-api-database-js-and-java.md`](commands/09-api-database-js-and-java.md) — `api-*`, JSONPath, SQL/MongoDB, `ExecuteScript*`, `ExecuteJavaMethod`, `ExecuteJar`, `AccessibilityAudit`
- [`commands/10-platform-features-and-workbenches.md`](commands/10-platform-features-and-workbenches.md) — Cloud Grid, Locator Extractor, cURL/OpenAPI importers, Live Recorder, Performance Studio, HTML Reports
- [`commands/11-performance-and-load-testing.md`](commands/11-performance-and-load-testing.md) — `PerfInit`, `PerfRecordScreens`, `PerfMeasureScreens`, `PerfInteractiveCapture`, `PerfRunLoad`, `PerfGenerateReport` (all HTTP methods, Desktop Continue overlay, same-browser parallel windows, clubbed business summary)

### Source-of-truth order

When details disagree, use these sources in order:

1. The requested target application, user-provided requirements, and observed DOM/API/device details.
2. A shipped scenario that matches the requested engine and platform.
3. This suite schema and the extended action catalog.
4. The runner implementation for the exact repository revision.

Catalog membership alone does not prove that an action works with every engine, browser, OS, device, or configuration.

## Instructions for AI test generation

When asked to create or edit a test:

1. Return a **NextTest JSON suite** unless the user explicitly requests Excel or source code. A NextTest suite is data; it is not Java, JavaScript, Python, Selenium, or Playwright source code.
2. Use the schema and examples below. Keep the user’s requested test intent, app URL, selectors, and assertions. Do not invent page elements, credentials, capabilities, action names, or expected results.
3. Prefer actions shown in the examples and in `TestRunner.normalizeActionName` / `TestRunner.executeExtended`. Use the closest shipped sample for specialized actions. A known action is not necessarily available on every engine or platform.
4. If a selector, expected result, login secret, device, or environment setting is unknown, ask for it or leave an explicit `TODO` in the explanation. Do not put made-up data in a runnable suite.
5. Never copy a real password or API secret into a suite. Use suite data placeholders and tell the user what value they must provide securely before execution.
6. Preserve valid JSON: double quotes, no comments, no trailing commas. Explain assumptions outside the JSON block.
7. Do not claim a generated suite passed. It is only verified after it is loaded and run against the target app.
8. Keep a generated suite minimal and readable. Add one action per step with a concise intent; avoid loops, scripts, database writes, or destructive actions unless the user requests them and the target is clearly a safe test environment.
9. Treat screenshots as visual context, not proof of exact selectors, hidden state, API contracts, or expected values. Ask for DOM/API details or use supplied source and locator files when those details matter.

The Java loader accepts JSON property names without regard to case. Use the lowercase field names shown below, except the test-case name field, which is conventionally `Case`. Keep action names as shown in working samples for readability.

## Suite structure

```json
{
  "name": "CampusFlow login page smoke",
  "platform": "WEB",
  "engine": "SELENIUM",
  "data": {
    "baseUrl": "http://127.0.0.1:3100"
  },
  "locatorFiles": [],
  "dataFiles": [],
  "testCases": [
    {
      "testCaseId": "LOGIN-001",
      "Case": "Login page opens",
      "isRun": true,
      "hardStop": true,
      "tagNames": ["smoke", "login"],
      "testSteps": [
        {
          "steps": "Open the sample app",
          "action": "openBrowserChrome",
          "value": "${baseUrl}",
          "isRun": true,
          "hardStop": true
        },
        {
          "steps": "Check the page title",
          "action": "validateTitle",
          "value": "CampusFlow · Student Services",
          "isRun": true
        },
        {
          "steps": "Close the browser",
          "action": "closeBrowser",
          "isRun": true
        }
      ]
    }
  ]
}
```

This example targets the local CampusFlow sample. In this repository, start it from `demo/student-registration/` with `npm install` (first run only) and `npm start`. Some packaged distributions use `sample-application/` for the same files. The sample listens at `http://127.0.0.1:3100`.

## JSON fields

### Suite fields

| Field | Type | Purpose |
|---|---|---|
| `name` | string | Human-readable suite name. |
| `platform` | string | `WEB` by default; desktop/mobile configurations may use `WINDOWS`, `MACOS`, `ANDROID`, or `IOS`. Platform execution requires the appropriate local driver/device setup. |
| `engine` | string | `SELENIUM` by default. `PLAYWRIGHT` selects the Playwright browser runner; do not assume every Selenium action is supported by Playwright. |
| `serverUrl`, `appPath`, `appPackage`, `appActivity`, `bundleId`, `deviceName`, `automationName`, `capabilities` | string/object | Platform driver configuration. Copy these from a working platform sample and the target environment. |
| `data` | object | Inline string data used for `${key}` substitution. The JSON loader reads scalar values from this object as strings. |
| `locators` | object | Optional inline locator dictionary. |
| `locatorFiles` | array | External locator file references, each with `name` and optional `prefix`. Paths are relative to the suite file. |
| `dataFiles` | array | External data/locator file references, each with `name` and optional `prefix`. JSON, XLSX, and XLS are supported. Paths are relative to the suite file. |
| `testData` | object | Named arrays of row objects used for data-driven execution. Follow the shipped data-driven examples. |
| `testCases` | array | Test cases in execution order. |

### Test case fields

| Field | Type | Purpose |
|---|---|---|
| `testCaseId` | string | Stable case identifier. |
| `Case` | string | Display name. `caseName` is also accepted. |
| `isRun` | boolean | Whether the case is enabled. Use `true` for generated cases unless asked otherwise. |
| `hardStop` | boolean | If true, a failing step stops the current case. Default is false. |
| `retries` | integer | Optional case retry count. Use only when the user requests retry behavior. |
| `tagNames` | string array | Optional labels for grouping. |
| `dataSheetName` | string | Optional data table name associated with this case. |
| `testSteps` | array | Ordered actions for the case. |

### Test step fields

| Field | Type | Purpose |
|---|---|---|
| `steps` | string | Human-readable intent for this step. |
| `action` | string | NextTest action name. |
| `locatorType` | string | Locator strategy; omit for browser/session actions that do not target an element. |
| `locatorTypeValue` | string | Locator value. |
| `value` | string | Action input or expected value, depending on the action. |
| `actualValue` | string | Secondary input used by some API, extraction, database, and legacy actions. Follow a matching sample. |
| `condition` | string | Optional flow-control condition. Do not invent condition syntax; copy a working loop sample. |
| `isRun` | boolean | Whether the step is enabled. |
| `hardStop` | boolean | Whether this step’s failure stops the case. |

Fields such as `isPassed`, `status`, `durationMs`, and `executedTime` are execution results; generated input suites normally omit them.

## Locators

For browser and Appium element steps, `TestRunner.toBy` supports:

| Locator type | Example |
|---|---|
| `id` | `login-submit` |
| `name` | `email` |
| `className` / `class` | `primary-button` |
| `css` / `cssSelector` | `form button[type='submit']` |
| `xpath` | `//button[@type='submit']` |
| `linkText` | `Forgot password?` |
| `partialLinkText` | `Forgot password` |
| `tagName` / `tag` | `button` |
| `accessibilityId` | Appium accessibility label |
| `androidUIAutomator` | Android UiAutomator selector |
| `iOSClassChain` | iOS class chain selector |
| `iOSNsPredicateString` | iOS predicate selector |

Use selectors found in the actual DOM/app or supplied by the user. Prefer stable IDs, accessible names, or test IDs when they exist. Do not guess selectors from screenshots alone.

## Common browser actions

Names are case-insensitive. The runner also normalizes whitespace, `_`, and `-` for action matching. Prefer the canonical sample names below instead of relying on aliases.

| Action | Required fields | Behavior |
|---|---|---|
| `openBrowserChrome` | `value`: optional URL | Opens Chrome (or opens a new tab in the running browser window if already open, preserving existing tabs); navigates when the value is a URL. |
| `openBrowserFirefox` | `value`: optional URL | Opens Firefox (or opens a new tab in the running browser window if already open, preserving existing tabs); navigates when the value is a URL. |
| `openBrowserEdge` | `value`: optional URL | Opens Edge (or opens a new tab in the running browser window if already open, preserving existing tabs); navigates when the value is a URL. |
| `openBrowser`, `open` | `value`: optional URL | Opens default browser session (or opens a new tab in running browser preserving existing tabs). |
| `StartNewBrowser` | none | In `NEW_TAB` mode opens a new tab in the running browser; in `NEW_WINDOW` mode opens a new window. |
| `enterUrl`, `navigate`, `gotoUrl` | `value`: URL | Navigates the current browser; opens a session or tab if needed. |
| `refresh` | none | Reloads current page. |
| `browserBack`, `browserForward` | none | Browser history navigation. |
| `closeBrowser`, `close` | none | Closes the current browser session. When browser was already running, closes only the suite-created tab and returns focus to the original working tab without terminating the browser. |
| `click`, `doubleClick`, `contextClick` | `locatorType`, `locatorTypeValue` | Clicks a located element. |
| `sendKeys` | locator + `value` | Types the value into a located element. Auto-decrypts `ENC:GCM:...` tokens if encountered. |
| `clearAndSendKeys` | locator + `value` | Clears then types. Auto-decrypts `ENC:GCM:...` tokens if encountered. |
| `enterEncryptedPassword` | locator + `value` | Decrypts AES-256-GCM encrypted token or `{{PASSWORD}}` placeholder in memory and types plaintext into element without logging plaintext. Supported on Web, Mobile (Appium), and Desktop. |
| `clear` | locator | Clears a text field. |
| `selectDropdownByText` | locator + `value` | Selects an option by visible text. |
| `selectDropdownByValue` | locator + `value` | Selects an option by its value. |
| `selectDropdownByIndex` | locator + `value` | Selects an option by index. |
| `markAsChecked`, `markAsNotChecked` | locator | Sets checkbox state. |
| `mouseHover` | locator | Moves pointer over an element. |
| `scrollIntoView` | locator | Scrolls element into view. |
| `windowSize` | `value`: `width,height` | Sets browser window size, e.g. `1280,800`. |
| `takingScreenshot` | optional `value`: filename | Captures a screenshot. |

## Common assertions and test data actions

| Action | Required fields | Behavior |
|---|---|---|
| `validateTitle` | `value`: expected title | Asserts the current page title. |
| `validateUrl` | `value`: expected URL | Asserts the current URL. |
| `validateText` | locator + `value` | Asserts element text equals the expected value. |
| `validateContainsText` | locator + `value` | Asserts element text contains the value. |
| `validateStartsWithText`, `validateEndsWithText` | locator + `value` | Asserts a text prefix/suffix. |
| `isDisplayed`, `isEnabled`, `isDisabled`, `isSelected` | locator | Asserts element state. |
| `elementExistsAndThrow` | locator | Fails if the element is missing. |
| `getText` | locator + `actualValue`: output key | Stores element text in suite data. |
| `setModuleTextValue` | `actualValue`: key, `value`: text | Stores suite-level data. |
| `setModuleNumber` | `actualValue`: key, `value`: number | Stores numeric suite data. |
| `incrementModuleNumber` | `actualValue`: key | Increments numeric suite data. |
| `CallFlow` | `value`: flow ref (`flows/login.json#ValidLogin` or `#CaseName`); optional `locatorTypeValue`: inputs (`user=a;pass={{P}}`), `actualValue`: outputs (`token->authToken`) | Executes a reusable shared flow across `.json`, `.xlsx`, or `.feature` suites on the active session. |
| `sleep` | `value`: milliseconds | Fixed delay. Prefer explicit waits for elements when possible. |

## Variable and data-file syntax

- `${key}`, `{{key}}`, and `|{key}|` substitute a matching key from suite, case, or step data in ordinary values.
- `!Data->key` looks up a value in data, locator, case, or step dictionaries.
- `!D->row->Column` reads a column from a data-driven row. Follow `05-data-driven-campus-tables.json` or `10-data-driven-table-looping.json` for exact row setup.
- `!H->Column` reads a column from the active data row.
- `!M->...` supports module/case template replacement. Use only when needed and copy the precise syntax from a shipped sample.
- `!MTC->...` builds a value from module, case, and step data. Its forms are specialized; copy a matching API example rather than constructing it from memory.
- `!File->path` loads file contents for supported step fields. The path is resolved from the process working directory; verify it for the target run.
- `!Gen->...` invokes synthetic test data generation. Use examples from `08-synthetic-test-data-generation.json`.

For credentials, keep values in user-provided suite data and avoid literal secrets in generated documentation or checked-in suites. A recorded password field is represented by `{{PASSWORD}}`; tell the user to populate that value securely before replay.

## API action example

The API actions use `value` for the endpoint and `actualValue` for request configuration. This shape is taken from `09-api-automation-and-token-chaining.json`:

```json
{
  "steps": "Request protected students",
  "action": "api-GET",
  "value": "/api/students",
  "actualValue": "{\"BaseUrl\":\"http://127.0.0.1:3100\",\"Url\":\"/api/students\",\"Headers\":{\"Authorization\":\"Bearer {{authToken}}\",\"Content-Type\":\"application/json\"}}",
  "isRun": true
}
```

That suite obtains `authToken` with an earlier login request and `SetModuleTextFromJpath-authToken`. Do not generate a protected request without a valid authentication setup. Supported API details depend on the action; mirror a complete shipped API example.

## Platform-specific examples and limits

The bundled scenarios are the safest source for specialized configuration:

| Scenario | Use it for |
|---|---|
| `demo/student-registration/scenarios/01-browser-lifecycle-and-navigation.json` | Basic browser lifecycle and navigation. |
| `demo/student-registration/scenarios/01-admin-student-crud.json` | UI form workflow against CampusFlow. Changes sample data; reset it before replay when needed. |
| `demo/student-registration/scenarios/04-jwt-api-and-protected-data.json` | API login and token chaining. Uses local demo credentials. |
| `demo/student-registration/scenarios/05-data-driven-campus-tables.json` | External data and row-driven tests. |
| `demo/student-registration/scenarios/06-complete-actions-master-suite.json` | Broad action examples; not a promise that every action was tested on every platform. |
| `demo/student-registration/scenarios/07-desktop-windows-calc-notepad.json` | Windows desktop example. Requires the matching Windows driver and desktop apps. |
| `demo/student-registration/scenarios/08-desktop-macos-calculator.json` | macOS desktop example; requires macOS and its driver. |
| `demo/student-registration/scenarios/09-mobile-android-calculator.json` | Android example; requires an Appium server and Android device/emulator. |
| `demo/student-registration/scenarios/10-database-validation-suite.json` | Database query setup and SQL example; requires a configured database. |
| `demo/student-registration/scenarios/06-javascript-and-script-files.json` | Browser JavaScript and script-file examples. |
| `demo/student-registration/scenarios/23-ocr-settings-and-image-text.json` | OCR configuration (`SetOcrSettings`) before `ImageToText` / `SetImageText` and global defaults reset. |

These are examples, not proof of compatibility with every browser, operating system, device, or database. Do not generate mobile or native desktop actions for a web-only request.

## JavaScript and Java extension actions

- `executeScript` runs browser JavaScript in the current page context.
- `javascriptFile` runs a JavaScript file using the runner’s supported path/context. Use the JavaScript sample.
- `executeMethod` / delegate actions are Java extension mechanisms. Use `07-dynamic-java-and-delegates.json` and its Java source sample.
- A test suite’s `testSteps` are not a place for arbitrary Node.js, Python, or Playwright test code. Use the specific supported extension action and its sample.

## Enterprise AES-GCM Encrypted Passwords & Secrets

NextTest supports authenticated **AES-256-GCM** encryption for passwords, credentials, and API tokens across Web, Mobile, Desktop, and REST API testing:

- **Placeholder**: Use `{{PASSWORD}}` in test steps (e.g. `value: "{{PASSWORD}}"`) or reference external data arrays.
- **Encrypted Token Format**: `ENC:GCM:<Base64-12Byte-IV>:<Base64-CiphertextAndTag>`.
- **Primary Action**: `enterEncryptedPassword` (aliases: `enterPassword`, `typePassword`, `sendEncryptedKeys`, `setEncryptedPassword`). It resolves the configured token and types the decrypted value into the element. Some views mask values, but do not assume every log, screenshot, report, API payload, or failure path is leak-free; review outputs before sharing them.
- **REST API token handling**: Some API actions can resolve encrypted tokens in request data. Confirm the exact action behavior in a matching sample and protect reports and network traces as sensitive data.
- **Key configuration and security**: The repository currently contains a built-in fallback encryption key. It is public and must not be treated as a secret or used to protect production credentials. Configure a private key through the supported application setting or `NEXTTEST_ENCRYPTION_KEY`; provision and rotate keys outside suite files. Encryption does not replace a secrets manager.
- **Encryptor Tool**: Open **Tools ➔ Password Encryptor & Secret Generator…** (`Ctrl+Alt+P`) to encrypt passwords and copy tokens with one click.
- **Sample Scenario**: In this repository, see `demo/student-registration/scenarios/19-encrypted-passwords-and-aes-gcm.json` and `demo/student-registration/scenarios/20-verified-api-and-ui-actions.json`. Check the folder for available Excel counterparts; formats vary by scenario.

## OCR Configuration & Image-to-Text (`SetOcrSettings`, `ImageToText`, `SetImageText`)

- **Global Defaults (`File → Test Settings → OCR & Speech → Image recognition`)**: Configure default Tesseract executable, OCR language (`eng`, `eng+hin`, etc.), page segmentation (`Auto (3)`, `Single block (6)`, `Single line (7)`, `Single word (8)`, `Sparse text (11)`), and optional character whitelist. You can also save defaults from **Tools → Image to Text (OCR)**.
- **Suite / Step Override (`SetOcrSettings`)**: Call `SetOcrSettings` (aliases: `SetImageTextSettings`, `ConfigureOcr`) before `ImageToText`, `ImageReadText`, or `SetImageText`:
  - `value: "language=eng; psm=7; whitelist=0123456789"` (key=value format)
  - `value: "{\"language\":\"eng\",\"psm\":\"6\",\"whitelist\":\"0123456789\"}"` (JSON format)
  - `value: "reset"` (reverts suite overrides back to global Test Settings defaults)
- **Extraction & Entry**: `ImageToText` / `ImageReadText` extracts text from the located image element into module variable `ImageToText`; `SetImageText` types `ImageToText` into the target input field.

## CLI execution

From a published distribution folder, use the launcher at that folder’s root:

```powershell
.\NextTest.bat --run .\sample-application\scenarios\01-browser-lifecycle-and-navigation.json --headless --output-dir .\reports --report-formats junit,html
```

The Java CLI equivalent after assembly is:

```powershell
java -jar .\nexttest-desktop.jar --run .\sample-application\scenarios\01-browser-lifecycle-and-navigation.json --headless --output-dir .\reports --report-formats junit,html
```

The CLI accepts `--run` / `-r` (also `--suite` / `-s`), `--browser`, `--engine`, `--headless`, `--no-headless`, `--output-dir` / `-o` (or `--report-dir` / `--reports-dir`), `--report-formats`, `--self-healing`, `--apply-healing`, and retry/grid options. Check `java -jar <jar> --help` for the exact options of the release being used. `--parallel` is a separate application entry point and takes a parallel config file; it is not a `CiCdCliRunner` option.

## Generation validation checklist

Before presenting a generated suite as ready:

- Confirm the requested behavior and expected results are specified.
- Confirm every selector exists in supplied HTML, an inspected DOM, app source, or user-provided locator data.
- Confirm action fields match a shipped example and the intended engine/platform.
- Confirm local file paths resolve relative to the suite or documented working directory.
- Confirm data-driven loops use the exact sample structure and have a bounded number of rows/iterations.
- Parse the output as JSON. Do not silently drop steps to make it parse.
- Provide the exact command and prerequisites to run it; state that execution is still required to verify behavior.

## Catalog scope and evidence

The repository's help catalog lists 214 actions, prefixes, and keyword directives. This is a catalog count, not a promise that every item is available in every context. The Java runner is the implementation authority: `TestRunner.normalizeActionName`, `TestRunner.executeStep`, `TestRunner.executeExtended`, `DeviceDriverFactory`, and `PlaywrightTestRunner` determine accepted names, normalization rules, and platform support. Use an exact shipped scenario sample for complex actions and verify the target engine/platform before claiming compatibility.

No AI-generated-suite pass rate or industry comparison is asserted by this guide. The self-healing benchmark in the source tests uses generated fixtures; it is not a live customer-app study. Any externally published benchmark must include its reproducible method, version, dataset, and limitations.
