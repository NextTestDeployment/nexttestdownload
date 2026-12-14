# 09. REST API, Database, JavaScript, Java Extensions & Accessibility

Actions for HTTP/REST automation (`api-*`), JSONPath assertions/extraction, SQL/MongoDB database queries, inline/external JavaScript, dynamic Java compilation/JAR extensions, and accessibility audits.

## Commands in This Group

| Action | Required Columns | Purpose |
|---|---|---|
| `api-call` | `Value` (URL), `ActualValue` (JSON config) | Generic HTTP request with method, headers, query params, and body. |
| `api-GET` | `Value` (URL), `ActualValue` (optional JSON config) | Send HTTP `GET` request; save body to `lastApiResponse` (or `api-GET-m:<key>`). |
| `api-POST` | `Value` (URL), `ActualValue` (JSON config with `Body`) | Send HTTP `POST` request with JSON payload & headers. |
| `api-PUT` | `Value` (URL), `ActualValue` (JSON config with `Body`) | Send HTTP `PUT` request to update a resource. |
| `api-PATCH` | `Value` (URL), `ActualValue` (JSON config with `Body`) | Send HTTP `PATCH` request for partial update. |
| `api-DELETE` | `Value` (URL), `ActualValue` (optional JSON config) | Send HTTP `DELETE` request. |
| `validateJPath` | `LocatorTypeValue` (JSONPath), `Value` (expected), `ActualValue` (source key or JSON) | Assert JSONPath value equals `Value`. |
| `SetModuleTextFromJpath` | `LocatorTypeValue` (JSONPath), `Value` (source key), `ActualValue` (target key) | Extract JSONPath property into module data (or `SetModuleTextFromJpath-<key>`). |
| `ExecuteDataBaseQuery` | `LocatorType` (JDBC URL / Mongo URI), `LocatorTypeValue` (prefix), `Value` (SQL/query) | Run SQL (`PostgreSQL`, `MySQL`, `SQL Server`, `Oracle`, `SQLite`) or MongoDB query; stores `<prefix>*Count` and `<prefix>*<row>*<col>`. |
| `ExecuteScript` | `Value` (JS code), `ActualValue` (optional key) | Execute inline JavaScript in the browser page context. |
| `javascriptExecutor` | `Value` (JS code), `ActualValue` (optional key) | Execute JavaScript in browser context (Selenium/Playwright). |
| `Elementjavascriptexecutor` | `LocatorType`/`LocatorTypeValue`, `Value` (JS code using `arguments[0]`) | Execute JavaScript against a located element (`arguments[0]`). |
| `javascriptexecutorBackIfTrue` | `Value` (JS boolean expression) | Execute JavaScript and fail step if it returns `true`. |
| `ExecuteScriptFile` | `Value` (`.js` file path), `ActualValue` (optional key) | Load and execute an external `.js` file in the browser. |
| `ExecuteJavaMethod` | `Value` (Java statements/class) or `LocatorType` (`.java` path), `ActualValue` (key) | Compile & run dynamic Java code at runtime (`NextTestScriptAction`). |
| `ExecuteJar` | `LocatorType` (`.jar`/`.class` path), `LocatorTypeValue` (FQCN), `ActualValue` (key) | Load and execute a precompiled Java extension JAR (`NextTestScriptAction`). |
| `AccessibilityAudit` | `ActualValue` (optional report key) | Audit DOM for missing `alt` attributes, unlabelled inputs/buttons/links, and `html[lang]`. |

---

## Scenarios

### Scenario A: REST API Login + JWT Token Chaining (`api-POST` → `SetModuleTextFromJpath` → `api-GET`)
```json
[
  {
    "steps": "1. Authenticate via POST /api/auth/login",
    "action": "api-POST-m:loginResp",
    "locatorType": "NA",
    "locatorTypeValue": "NA",
    "value": "http://127.0.0.1:3100/api/auth/login",
    "actualValue": "{\"Url\":\"/api/auth/login\",\"BaseUrl\":\"http://127.0.0.1:3100\",\"Headers\":{\"Content-Type\":\"application/json\"},\"Body\":{\"email\":\"admin@campus.test\",\"password\":\"CampusDemo!26\"}}",
    "isRun": true
  },
  {
    "steps": "2. Extract JWT token into {{token}}",
    "action": "SetModuleTextFromJpath-token",
    "locatorType": "NA",
    "locatorTypeValue": "$.token",
    "value": "loginResp",
    "actualValue": "loginResp",
    "isRun": true
  },
  {
    "steps": "3. Fetch protected /api/students with Bearer token",
    "action": "api-GET-m:studentsResp",
    "locatorType": "NA",
    "locatorTypeValue": "NA",
    "value": "http://127.0.0.1:3100/api/students",
    "actualValue": "{\"Url\":\"/api/students\",\"BaseUrl\":\"http://127.0.0.1:3100\",\"Headers\":{\"Authorization\":\"Bearer {{token}}\"}}",
    "isRun": true
  },
  {
    "steps": "4. Assert first student email in JSON response",
    "action": "validateJPath",
    "locatorType": "NA",
    "locatorTypeValue": "$[0].email",
    "value": "student1@campus.test",
    "actualValue": "studentsResp",
    "isRun": true
  }
]
```

### Scenario B: SQL Query + Inline JS + Dynamic Java + Accessibility Audit
```json
[
  { "steps": "1. Query SQLite student count", "action": "ExecuteDataBaseQuery", "locatorType": "jdbc:sqlite:demo/campus.db", "locatorTypeValue": "DB", "value": "SELECT count(*) AS total FROM students;", "isRun": true },
  { "steps": "2. Read document title via ExecuteScript", "action": "ExecuteScript", "locatorType": "NA", "locatorTypeValue": "NA", "value": "return document.title;", "actualValue": "JsTitle", "isRun": true },
  { "steps": "3. Highlight element via Elementjavascriptexecutor", "action": "Elementjavascriptexecutor", "locatorType": "css", "locatorTypeValue": "h1", "value": "arguments[0].style.outline='2px solid #16a34a';", "isRun": true },
  { "steps": "4. Run dynamic Java expression", "action": "ExecuteJavaMethod", "locatorType": "NA", "locatorTypeValue": "NA", "value": "return System.getProperty(\"os.name\");", "actualValue": "OsName", "isRun": true },
  { "steps": "5. Run WCAG smoke audit", "action": "AccessibilityAudit", "locatorType": "NA", "locatorTypeValue": "NA", "value": "", "actualValue": "A11yReport", "isRun": true }
]
```
