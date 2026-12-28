# NextTest Grouped Command & Scenario Reference (All 228 Actions)

Each guide below covers a focused group of NextTest actions with required columns and copy-pasteable JSON scenarios:

| File | Group | Coverage |
|---|---|---|
| [01-browser-windows-tabs-frames.md](01-browser-windows-tabs-frames.md) | Browser Lifecycle, Windows, Tabs & Frames | `openbrowser*`, `enterurl`, `refresh`, `AddTab`, `switchTab`, `StartNewBrowser`, `SwitchBrowser`, `switchToFrame*`, `mobileView`, `closeBrowser` |
| [02-clicks-mouse-and-scrolling.md](02-clicks-mouse-and-scrolling.md) | Clicks, Mouse Gestures & Scrolling | `click`, `DoubleClick`, `ContextClick`, `Jclick`, `ParentChild*Click`, `mouseHover`, `DragAndDrop*`, `UseMouse`, `scroll*` |
| [03-forms-inputs-keys-dropdowns.md](03-forms-inputs-keys-dropdowns.md) | Forms, Inputs, Keys, Dropdowns & Uploads | `sendkeys*`, `type`, `typeAppend`, `clearAndSendKeys`, `enterEncryptedPassword`, `UseKeyboard`, `selectdropdown*`, `MarkAs*Checked`, `FileUpload`, `WindowDialogHandle` |
| [04-assertions-text-and-elements.md](04-assertions-text-and-elements.md) | Assertions, Text, DOM & Table Validations | `validateText*`, `ValidateUrl*`, `validateTitle`, `validateAttribute`, `isDisplayed*`, `isEnabled*`, `Count`, `ElementExists*`, `Validate*Sorted`, `validateNotDuplicate` |
| [05-loops-conditions-and-flows.md](05-loops-conditions-and-flows.md) | Loops, Conditions, Pauses & Flows | `goto`, `loopStart`, `loopEnd`, `TableLoop`, `if`, `sleep`, `MakeFail`, `Print`, `!print->`, `CallFlow`, element-existence loops |
| [06-variables-data-dates-and-directives.md](06-variables-data-dates-and-directives.md) | Variables, Dates, Synthetic Data & Directives | `SetModule*`, `INCREMENTMODULENUMBER`, `SetTestCase*`, `SetTestStep*`, `SetDate`, `generateTestData`, `!D->`, `!File->`, `!MTC->` |
| [07-alerts-screenshots-visual-and-cdp.md](07-alerts-screenshots-visual-and-cdp.md) | Alerts, Screenshots, Visual & CDP Network | `acceptAlert`, `alertDismiss`, `alertSendKeys`, `takingscreenshot*`, `validateVisualBaseline`, `ThrottleNetwork`, `MockApiResponse`, `ResetNetwork` |
| [08-ocr-and-speech.md](08-ocr-and-speech.md) | OCR & Speech | `SetOcrSettings`, `ImageToText`, `ImageReadText`, `SetImageText`, `SpeakSelectedText` |
| [09-api-database-js-and-java.md](09-api-database-js-and-java.md) | REST API, Database, JS & Java Extensions | `api-*`, `validateJPath`, `SetModuleTextFromJpath`, `ExecuteDataBaseQuery`, `ExecuteScript*`, `ExecuteJavaMethod`, `ExecuteJar`, `AccessibilityAudit` |
| [10-platform-features-and-workbenches.md](10-platform-features-and-workbenches.md) | Platform Features & Built-In Workbenches | `CloudGridConnectors`, `Extract-Locators-Repository`, `Import-cURL`, `Import-OpenAPI-Swagger`, `LiveTestRecorder`, `PerformanceTestingStudio`, `VisualReportingDashboard` |
| [11-performance-and-load-testing.md](11-performance-and-load-testing.md) | Built-In Performance & API Load Testing | `PerfInit`, `PerfRecordScreens`, `PerfMeasureScreens`, `PerfInteractiveCapture`, `PerfRunLoad`, `PerfGenerateReport` |
