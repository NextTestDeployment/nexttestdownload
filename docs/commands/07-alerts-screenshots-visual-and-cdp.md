# 07. Alerts, Screenshots, Visual Regression & CDP Network

Actions for handling browser alerts/confirm/prompt dialogs, capturing screenshots, running perceptual pixel-diff baseline assertions, and intercepting/throttling network traffic via Chrome DevTools Protocol (CDP).

## Commands in This Group

| Action | Required Columns | Purpose |
|---|---|---|
| `acceptAlert` | None | Accept active `alert()` / `confirm()` / `prompt()` (or desktop confirmation button). |
| `AlertAccept` | None | Alias of `acceptAlert`. |
| `confirmccept` | None | Accept confirmation dialog (alias of `acceptAlert`). |
| `alertDismiss` | None | Dismiss active `confirm()` / `prompt()` (click Cancel / No / Esc). |
| `removeAlert` | None | Dismiss/close active alert dialog. |
| `alertSendKeys` | `Value` (text) | Type text into `window.prompt()` input. |
| `alertSetAuthenticationCredentials` | `Value` (username), `ActualValue` (password) | Send `username\tpassword` to basic-auth alert prompt. |
| `validatealertText` | `Value` (expected text) | Assert active alert dialog text equals `Value`. |
| `takeScreenshot` | `Value` (file path) | Capture full-page/viewport screenshot. |
| `takingscreenshot` | `Value` (file path) | Canonical screenshot action (supports `{0}` timestamp placeholder). |
| `takingelementscreenshot` | `LocatorType`/`LocatorTypeValue`, `Value` (file path) | Capture screenshot of a single element. |
| `takingscreenshotappender` | `Value` (file path with `{0}`) | Save timestamped screenshot to file path. |
| `takingscreenshotappenderwithPath` | `Value` (file path with `{0}`) | Save timestamped screenshot to custom path. |
| `fullscreenshotappender` | `Value` (file path with `{0}`) | Capture full-page timestamped screenshot. |
| `validateVisualBaseline` | `LocatorType`/`LocatorTypeValue` (optional or `NA`), `Value` (baseline name), `ActualValue` (tolerance % or dir) | Compare screenshot against golden baseline PNG with perceptual pixel diffing. |
| `ThrottleNetwork` | `Value` (`Offline`, `Slow 3G`, `Fast 3G`, `4G`, `Online`, or `latencyMs:downKbps:upKbps`) | Emulate network speed/latency via CDP (or Playwright route delay). |
| `MockApiResponse` | `LocatorTypeValue`/`Value` (URL pattern), `Value`/`ActualValue` (`statusCode:jsonBody`) | Intercept HTTP requests matching pattern and return synthetic response. |
| `ResetNetwork` | None | Clear all CDP network throttling and route mocks. |

---

## Scenarios

### Scenario A: JavaScript Prompt & Alert Verification
```json
[
  { "steps": "1. Trigger prompt dialog", "action": "click", "locatorType": "css", "locatorTypeValue": "#open-prompt", "value": "", "isRun": true },
  { "steps": "2. Verify prompt message", "action": "validatealertText", "locatorType": "NA", "locatorTypeValue": "NA", "value": "Enter confirmation code:", "isRun": true },
  { "steps": "3. Type code into prompt", "action": "alertSendKeys", "locatorType": "NA", "locatorTypeValue": "NA", "value": "CONFIRM-2026", "isRun": true },
  { "steps": "4. Accept prompt dialog", "action": "acceptAlert", "locatorType": "NA", "locatorTypeValue": "NA", "value": "", "isRun": true }
]
```

### Scenario B: Visual Baseline Comparison & Element Screenshot
```json
[
  { "steps": "1. Compare login card against golden baseline (1% tolerance)", "action": "validateVisualBaseline", "locatorType": "css", "locatorTypeValue": ".login-card", "value": "campusflow-login-card:1.0", "isRun": true },
  { "steps": "2. Capture timestamped full screenshot", "action": "takingscreenshotappender", "locatorType": "NA", "locatorTypeValue": "NA", "value": "reports/screen-{0}.png", "isRun": true },
  { "steps": "3. Capture header element screenshot", "action": "takingelementscreenshot", "locatorType": "css", "locatorTypeValue": "header.topbar", "value": "reports/topbar.png", "isRun": true }
]
```

### Scenario C: CDP Network Stubbing & Slow-3G Throttling
```json
[
  { "steps": "1. Mock /api/students with HTTP 500 error", "action": "MockApiResponse", "locatorType": "NA", "locatorTypeValue": "**/api/students*", "value": "500:{\"error\":\"Simulated outage\"}", "isRun": true },
  { "steps": "2. Emulate Slow 3G latency", "action": "ThrottleNetwork", "locatorType": "NA", "locatorTypeValue": "NA", "value": "Slow 3G", "isRun": true },
  { "steps": "3. Trigger reload and verify fallback banner", "action": "refresh", "locatorType": "NA", "locatorTypeValue": "NA", "value": "", "isRun": true },
  { "steps": "4. Reset network mocks and throttling", "action": "ResetNetwork", "locatorType": "NA", "locatorTypeValue": "NA", "value": "", "isRun": true }
]
```
