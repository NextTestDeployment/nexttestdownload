# 04. Assertions, Text Extraction, DOM Properties & Table Validations

Actions for verifying text, URLs, titles, element visibility/state, attributes/CSS, counts, uniqueness, and table sorting.

## Commands in This Group

| Action | Required Columns | Purpose |
|---|---|---|
| `validateText` | `LocatorType`/`LocatorTypeValue`, `Value` (expected) | Assert element text matches or contains expected text. |
| `ValidateTextAndThrow` | `LocatorType`/`LocatorTypeValue`, `Value` (expected) | Strict text match/contains assertion throwing on mismatch. |
| `validateContainsText` | `LocatorType`/`LocatorTypeValue`, `Value` (substring) | Assert element text contains `Value`. |
| `validateStartsWithText` | `LocatorType`/`LocatorTypeValue`, `Value` (prefix) | Assert element text starts with `Value`. |
| `validateEndsWithText` | `LocatorType`/`LocatorTypeValue`, `Value` (suffix) | Assert element text ends with `Value`. |
| `validateNotMatchedText` | `LocatorType`/`LocatorTypeValue`, `Value` (text) | Assert element text does NOT equal `Value`. |
| `validateTextLength` | `LocatorType`/`LocatorTypeValue`, `Value` (int length) | Assert `element.text.length == Value`. |
| `validateTextWithoutSpace` | `LocatorType`/`LocatorTypeValue`, `Value` (expected) | Compare text after stripping all whitespace. |
| `validateRegularExpression` | `LocatorType`/`LocatorTypeValue`, `Value` (regex) | Assert element text matches Java regex pattern. |
| `validateTitle` | `Value` (expected title) | Assert browser page `<title>` matches/contains `Value`. |
| `ValidateUrl` | `Value` (expected URL) | Assert current browser URL equals `Value` (ignores trailing `/`). |
| `ValidateUrlAndThrow` | `Value` (expected URL) | Strict URL assertion throwing on mismatch. |
| `ValidateContainsUrl` | `Value` (substring) | Assert current URL contains `Value`. |
| `validateDataText` | `ActualValue` (data key), `Value` (expected) | Assert stored module/case/step variable equals `Value`. |
| `GetText` | `LocatorType`/`LocatorTypeValue`, `ActualValue` (optional key) | Read element text into `step.actualValue` / module data. |
| `validateAttribute` | `LocatorType`/`LocatorTypeValue`, `ActualValue` (attr), `Value` (expected) | Assert HTML attribute equals `Value`. |
| `validateDomAttribute` | `LocatorType`/`LocatorTypeValue`, `ActualValue` (attr), `Value` (expected) | Assert DOM attribute equals `Value`. |
| `validateDomProperty` | `LocatorType`/`LocatorTypeValue`, `ActualValue` (prop), `Value` (expected) | Assert DOM property equals `Value`. |
| `validateCssValue` | `LocatorType`/`LocatorTypeValue`, `ActualValue` (CSS prop), `Value` (expected) | Assert computed CSS property equals `Value`. |
| `SetDOMAttribute` | `LocatorType`/`LocatorTypeValue`, `ActualValue` (attr), `Value` (val) | Set an HTML attribute via JS (`setAttribute`). |
| `SetDomProperty` | `LocatorType`/`LocatorTypeValue`, `ActualValue` (prop), `Value` (val) | Set a DOM attribute/property via JS. |
| `hasclass` | `LocatorType`/`LocatorTypeValue`, `Value` (class name) | Assert element `class` list contains `Value`. |
| `isDisplayed` | `LocatorType`/`LocatorTypeValue` | Assert element is visible (`isDisplayed`). |
| `isNotDisplayed` | `LocatorType`/`LocatorTypeValue` | Assert element is hidden or not displayed. |
| `isEnabled` | `LocatorType`/`LocatorTypeValue` | Assert element is enabled. |
| `isDisabled` | `LocatorType`/`LocatorTypeValue` | Assert element is disabled. |
| `isSelected` | `LocatorType`/`LocatorTypeValue` | Assert checkbox/radio/option is selected. |
| `isNotSelected` | `LocatorType`/`LocatorTypeValue` | Assert checkbox/radio/option is not selected. |
| `validateIsChecked` | `LocatorType`/`LocatorTypeValue` | Assert checkbox/radio is checked. |
| `validateIsNotChecked` | `LocatorType`/`LocatorTypeValue` | Assert checkbox/radio is unchecked. |
| `Count` | `LocatorType`/`LocatorTypeValue`, `ActualValue` (key) | Count matching elements and store count. |
| `ValidateCount` | `LocatorType`/`LocatorTypeValue`, `Value` (int) | Assert number of matching elements equals `Value`. |
| `ElementExistsAndThrow` | `LocatorType`/`LocatorTypeValue` | Assert element exists in DOM; fail if missing. |
| `ElementNotExistsAndThrow` | `LocatorType`/`LocatorTypeValue` | Assert element does NOT exist in DOM; fail if found. |
| `ElementExistsSetModule` | `LocatorType`/`LocatorTypeValue`, `ActualValue` (key), `Value` (val) | *(Selenium)* If element exists, write `Value` to module key `ActualValue`. |
| `ElementNotExistsSetModule` | `LocatorType`/`LocatorTypeValue`, `ActualValue` (key), `Value` (val) | *(Selenium)* If element does NOT exist, write `Value` to module key `ActualValue`. |
| `validatedropdownCount` | `LocatorType`/`LocatorTypeValue`, `Value` (int) | Assert `<select>` option count equals `Value`. |
| `validatedropdownText` | `LocatorType`/`LocatorTypeValue`, `Value` (text) | Assert currently selected `<select>` label equals `Value`. |
| `validatedropdownValue` | `LocatorType`/`LocatorTypeValue`, `Value` (val) | Assert currently selected `<select>` `value` equals `Value`. |
| `IsTableSorted` | `LocatorType`/`LocatorTypeValue`, `Value` (col index) | Verify table column is sorted. |
| `IsTableSortedAsc` | `LocatorType`/`LocatorTypeValue`, `Value` (col index) | Verify table column is sorted ascending. |
| `IsTableSortedDesc` | `LocatorType`/`LocatorTypeValue`, `Value` (col index) | Verify table column is sorted descending. |
| `ValidateSorted` | `LocatorType`/`LocatorTypeValue`, `Value` (`asc`/`desc`) | Assert matched list of texts is alphabetically sorted. |
| `ValidateNumberSorted` | `LocatorType`/`LocatorTypeValue`, `Value` (`asc`/`desc`) | Assert matched list of numbers/currency values is sorted. |
| `ValidateDateSorted` | `LocatorType`/`LocatorTypeValue`, `Value` (date format) | Assert matched list of dates is sorted (`ValidateDateSorted-desc` for descending). |
| `validateNotDuplicate` | `LocatorType`/`LocatorTypeValue` | Assert matched elements contain no duplicate text values. |

---

## Scenarios

### Scenario A: Page, Text, Regex & Attribute Assertions
```json
[
  { "steps": "1. Assert page title", "action": "validateTitle", "locatorType": "NA", "locatorTypeValue": "NA", "value": "CampusFlow", "isRun": true },
  { "steps": "2. Assert URL contains port 3100", "action": "ValidateContainsUrl", "locatorType": "NA", "locatorTypeValue": "NA", "value": "3100", "isRun": true },
  { "steps": "3. Assert welcome badge starts with Welcome", "action": "validateStartsWithText", "locatorType": "css", "locatorTypeValue": ".welcome-badge", "value": "Welcome", "isRun": true },
  { "steps": "4. Assert email matches regex", "action": "validateRegularExpression", "locatorType": "css", "locatorTypeValue": "#user-email", "value": "^[\\w.-]+@[\\w.-]+\\.[A-Za-z]{2,}$", "isRun": true },
  { "steps": "5. Assert submit button has primary class", "action": "hasclass", "locatorType": "css", "locatorTypeValue": "#submit-btn", "value": "btn-primary", "isRun": true },
  { "steps": "6. Assert input placeholder attribute", "action": "validateAttribute", "locatorType": "css", "locatorTypeValue": "#login-email", "actualValue": "placeholder", "value": "you@campus.test", "isRun": true }
]
```

### Scenario B: Table Sorting, Uniqueness & Row Count Checks
```json
[
  { "steps": "1. Verify student IDs have no duplicates", "action": "validateNotDuplicate", "locatorType": "css", "locatorTypeValue": "#records-table tbody tr td:nth-child(1)", "value": "", "isRun": true },
  { "steps": "2. Verify student IDs are sorted ascending", "action": "ValidateNumberSorted", "locatorType": "css", "locatorTypeValue": "#records-table tbody tr td:nth-child(1)", "value": "asc", "isRun": true },
  { "steps": "3. Verify student names are sorted alphabetically", "action": "ValidateSorted", "locatorType": "css", "locatorTypeValue": "#records-table tbody tr td:nth-child(2)", "value": "asc", "isRun": true },
  { "steps": "4. Verify exactly 30 rows rendered", "action": "ValidateCount", "locatorType": "css", "locatorTypeValue": "#records-table tbody tr", "value": "30", "isRun": true }
]
```
