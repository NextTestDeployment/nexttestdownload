# 06. Variables, Scopes, Dates, Synthetic Data & Directives

Actions for storing/incrementing module, test-case, and test-step variables, computing dates, generating synthetic test data (`!Gen->`), and resolving dynamic data directives (`!D->`, `!File->`, `!MTC->`).

## Commands & Directives in This Group

| Action / Prefix | Required Columns | Purpose |
|---|---|---|
| `SetModuleTextValue` | `ActualValue` (key), `Value` (val) | Store string value in module/suite data (supports `SetModuleTextValue-m:Key`). |
| `SetModuleNumber` | `ActualValue` (key), `Value` (number) | Store numeric value in module/suite data (supports `SetModuleNumber-m:Key`). |
| `SetModuleText` | `LocatorType`/`LocatorTypeValue`, `ActualValue` (key) | Extract element text and store in module data. |
| `INCREMENTMODULENUMBER` | `ActualValue` (key), `Value` (delta, default `1`) | Increment numeric module variable by `delta`. |
| `SetTestCaseTextValue` | `ActualValue` (key), `Value` (val) | Store string value in current test-case scope (`c-Key`). |
| `SetTestCaseText` | `LocatorType`/`LocatorTypeValue`, `ActualValue` (key) | Extract element text into current test-case scope. |
| `SetTestStepTextValue` | `ActualValue` (key), `Value` (val) | Store string value in current step scope (`s-Key`). |
| `SetTestStepText` | `LocatorType`/`LocatorTypeValue`, `ActualValue` (key) | Extract element text into current step scope. |
| `SetDate` | `LocatorType` (`day`/`month`/`year`/`hr`/`minute`/`second`/`millisecond`), `LocatorTypeValue` (offset int), `Value` (format, default `dd/MM/yyyy`), `ActualValue` (key) | Compute formatted relative date/time (supports `SetDate-m:Key`, `SetDate-c:Key`). |
| `generateTestData` | `Value` (`!Gen->...` expression), `ActualValue` (target key) | Generate synthetic data (`!Gen->email()`, `!Gen->name()`, `!Gen->phone("IN")`, `!Gen->pattern("INV-####")`, `!Gen->uuid()`, `!Gen->luhnCard("visa")`, `!Gen->futureDate(7)`, `!Gen->now()`). |
| `!D->` | Prefix in `Value` / `ActualValue` / `LocatorTypeValue` | Fetch cell value from linked data sheet (`!D-><RowIndex>-><ColumnHeader>`). |
| `!File->` | Prefix in `Value` / `ActualValue` | Load text content from external file (`!File->path/to/payload.json`). |
| `!MTC->` | Prefix in `Value` / `ActualValue` / `LocatorTypeValue` | Substitute keys from module/test-case/test-step context (`!MTC->key` or `!MTC->(k1;k2)->template`). |

---

## Scenarios

### Scenario A: Dynamic Date + Synthetic Data + Scoped Variables
```json
[
  { "steps": "1. Generate date 7 days ahead", "action": "SetDate-m:DueDate", "locatorType": "day", "locatorTypeValue": "7", "value": "yyyy-MM-dd", "isRun": true },
  { "steps": "2. Generate unique test email", "action": "generateTestData", "locatorType": "NA", "locatorTypeValue": "NA", "value": "!Gen->email()", "actualValue": "StudentEmail", "isRun": true },
  { "steps": "3. Store case-scoped label", "action": "SetTestCaseTextValue", "locatorType": "NA", "locatorTypeValue": "NA", "value": "Cohort-2026", "actualValue": "Cohort", "isRun": true },
  { "steps": "4. Store step-scoped note", "action": "SetTestStepTextValue", "locatorType": "NA", "locatorTypeValue": "NA", "value": "SmokeCheck", "actualValue": "StepTag", "isRun": true },
  { "steps": "5. Verify generated cohort variable", "action": "validateDataText", "locatorType": "NA", "locatorTypeValue": "NA", "value": "Cohort-2026", "actualValue": "Cohort", "isRun": true }
]
```

### Scenario B: External Payload (`!File->`), Context Substitution (`!MTC->`) & Data Sheet (`!D->`)
```json
[
  { "steps": "1. Set row index = 1", "action": "SetModuleNumber", "locatorType": "NA", "locatorTypeValue": "NA", "value": "1", "actualValue": "RowIdx", "isRun": true },
  { "steps": "2. Read StudentName from row 1 of sheet", "action": "SetModuleTextValue", "locatorType": "NA", "locatorTypeValue": "NA", "value": "!D->RowIdx->StudentName", "actualValue": "ActiveStudent", "isRun": true },
  { "steps": "3. Load JSON payload from file", "action": "SetModuleTextValue", "locatorType": "NA", "locatorTypeValue": "NA", "value": "!File->fixtures/student-template.json", "actualValue": "PayloadTemplate", "isRun": true },
  { "steps": "4. Resolve context tokens via !MTC->", "action": "Print", "locatorType": "NA", "locatorTypeValue": "NA", "value": "!MTC->ActiveStudent", "isRun": true }
]
```
