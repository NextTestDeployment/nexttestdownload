# 05. Loops, Conditions, Pauses & Reusable Flows

Control flow commands for repeating steps (`goto`, `loopStart`, `loopEnd`), repeating based on element existence (`ElementExistsSetModule` / `ElementNotExistsSetModule`), conditional execution (`if` / `Condition`), data-driven row loops (`TableLoop`), and shared sub-flows (`CallFlow`).

## Commands in This Group

| Action | Required Columns | Purpose |
|---|---|---|
| `goto` | `Value` (1-based step # or `+/-offset`), `Condition` (optional) | Jump back to target step while `Condition` holds. |
| `loopStart` | `Value` (initial value), `Condition` (optional) | Mark start of a loop block. |
| `loopEnd` | `Value` (target step #), `Condition` | Mark end of a loop block and jump back while `Condition` holds. |
| `TableLoop` | Case `dataSheetName` | Execute the entire test case once per row in Excel/JSON data sheet. |
| `if` | `Condition` | Conditional step: runs when `Condition` is true, otherwise `SKIP`. |
| `sleep` | `Value` (milliseconds) | Pause execution for `Value` ms. |
| `MakeFail` | `Value` (optional message) | Intentionally fail the current step. |
| `Print` | `Value` (text) | Log a message to execution output. |
| `!print->` | `Action`: `!print-><label>-><actualAction>` | Run `<actualAction>`, then automatically capture a screenshot named `<label>`. |
| `CallFlow` | `Value` (`file.json#CaseName` or `#LocalCase`), `LocatorTypeValue` (params), `ActualValue` (outputs) | Invoke a reusable flow/sub-case with scoped input/output variables. |

### `Condition` Syntax Quick Reference
- **Hyphen format**: `m-Key-=-Value`, `m-Key-!=-Value`, `m-Count-<-5`, `m-Count->>=-5`, `m-Count->=-1`, `m-Count-<=-10`, `m-Status-in-Active,Pending`, `m-Status-notin-Closed`
- **Arrow format**: `1->==->2`, `m-TotalRows->>=-m-RowIndex`, `3->=-m-Index`
- **Scopes**: `m-` (module/suite data), `c-` (test case data), `s-` (step data), `$` (live element text).

---

## Scenarios

### Scenario A: Repeat Steps Until an Element IS Found (With Max-Retry Cap)
> **Important:** `ElementExistsSetModule` only writes `ActualValue` when the element **exists** (it leaves the variable unchanged when missing). Always initialize the flag with `SetModuleTextValue` before the loop. *(Selenium runner)*

```json
[
  { "steps": "1. Initialize found flag = NO", "action": "SetModuleTextValue", "locatorType": "NA", "locatorTypeValue": "NA", "value": "NO", "actualValue": "ElementFound", "isRun": true },
  { "steps": "2. Initialize retry counter = 0", "action": "SetModuleNumber-m:Retry", "locatorType": "NA", "locatorTypeValue": "NA", "value": "0", "actualValue": "Retry", "isRun": true },
  { "steps": "3. Refresh page or click reload", "action": "PageRefresh", "locatorType": "NA", "locatorTypeValue": "NA", "value": "", "isRun": true },
  { "steps": "4. Wait 1s before checking", "action": "sleep", "locatorType": "NA", "locatorTypeValue": "NA", "value": "1000", "isRun": true },
  { "steps": "5. Set ElementFound = YES if banner appears", "action": "ElementExistsSetModule", "locatorType": "css", "locatorTypeValue": "#ready-banner", "value": "YES", "actualValue": "ElementFound", "isRun": true },
  { "steps": "6. Increment retry counter", "action": "INCREMENTMODULENUMBER", "locatorType": "NA", "locatorTypeValue": "NA", "value": "1", "actualValue": "Retry", "isRun": true },
  { "steps": "7. Stop loop if Retry >= 5", "action": "SetModuleTextValue", "locatorType": "NA", "locatorTypeValue": "NA", "value": "STOP", "actualValue": "ElementFound", "condition": "m-Retry->>=-5", "isRun": true },
  { "steps": "8. Jump back to step 3 while ElementFound = NO", "action": "goto", "locatorType": "NA", "locatorTypeValue": "NA", "value": "3", "condition": "m-ElementFound-=-NO", "isRun": true },
  { "steps": "9. Assert banner is now visible", "action": "isDisplayed", "locatorType": "css", "locatorTypeValue": "#ready-banner", "value": "", "isRun": true }
]
```

### Scenario B: Repeat Steps While an Element Still Exists (e.g. Dismiss Modals / Delete Rows)
```json
[
  { "steps": "1. Initialize StillExists = YES", "action": "SetModuleTextValue", "locatorType": "NA", "locatorTypeValue": "NA", "value": "YES", "actualValue": "StillExists", "isRun": true },
  { "steps": "2. Set StillExists = NO once delete button is gone", "action": "ElementNotExistsSetModule", "locatorType": "css", "locatorTypeValue": ".btn-delete-row", "value": "NO", "actualValue": "StillExists", "isRun": true },
  { "steps": "3. Click delete button if StillExists = YES", "action": "click", "locatorType": "css", "locatorTypeValue": ".btn-delete-row", "value": "", "condition": "m-StillExists-=-YES", "isRun": true },
  { "steps": "4. Wait 500ms", "action": "sleep", "locatorType": "NA", "locatorTypeValue": "NA", "value": "500", "condition": "m-StillExists-=-YES", "isRun": true },
  { "steps": "5. Repeat from step 2 while StillExists = YES", "action": "goto", "locatorType": "NA", "locatorTypeValue": "NA", "value": "2", "condition": "m-StillExists-=-YES", "isRun": true }
]
```

### Scenario C: Counter Loop (`SetModuleNumber` + `INCREMENTMODULENUMBER` + `goto`)
```json
[
  { "steps": "1. Set LoopIndex = 1", "action": "SetModuleNumber", "locatorType": "NA", "locatorTypeValue": "NA", "value": "1", "actualValue": "LoopIndex", "isRun": true },
  { "steps": "2. Print current iteration", "action": "Print", "locatorType": "NA", "locatorTypeValue": "NA", "value": "Iteration ${LoopIndex}", "isRun": true },
  { "steps": "3. Increment LoopIndex by 1", "action": "INCREMENTMODULENUMBER", "locatorType": "NA", "locatorTypeValue": "NA", "value": "1", "actualValue": "LoopIndex", "isRun": true },
  { "steps": "4. Loop back to step 2 while LoopIndex <= 3", "action": "goto", "locatorType": "NA", "locatorTypeValue": "NA", "value": "2", "condition": "m-LoopIndex-<<=-3", "isRun": true }
]
```

### Scenario D: Reusable Flow Invocation (`CallFlow`) + Compound Screenshot (`!print->`)
```json
[
  {
    "steps": "1. Run shared Login flow with parameters and capture token",
    "action": "CallFlow",
    "locatorType": "PARAMS",
    "locatorTypeValue": "email=admin@campus.test;role=Admin",
    "value": "#SharedLoginHelper",
    "actualValue": "authToken->token",
    "isRun": true
  },
  {
    "steps": "2. Click submit and auto-capture screenshot",
    "action": "!print->after-submit->click",
    "locatorType": "css",
    "locatorTypeValue": "#submit-btn",
    "value": "",
    "isRun": true
  }
]
```
