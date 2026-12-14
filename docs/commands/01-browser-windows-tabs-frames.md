# 01. Browser Lifecycle, Windows, Tabs & Frames

Commands for opening/closing browsers, navigating URLs, resizing viewports, managing multi-tab/popup windows, and switching into `<iframe>` contexts.

## Commands in This Group

| Action | Required Columns | Purpose |
|---|---|---|
| `openbrowser` | `Value` (optional URL) | Open Chrome (or a new tab if browser is already open). |
| `openbrowserChrome` | `Value` (optional URL) | Open Google Chrome (or new tab in existing Chrome session). |
| `openbrowserEdge` | `Value` (optional URL) | Open Microsoft Edge (or new tab in existing Edge session). |
| `openbrowserFireFox` | `Value` (optional URL) | Open Mozilla Firefox (or new tab in existing Firefox session). |
| `openbrowserWithHistory` | `Value` (optional URL) | Open Chrome with existing user profile/history. |
| `openbrowserChromeWithHistory` | `Value` (optional URL) | Open Chrome with user profile/history. |
| `openbrowserEdgeWithHistory` | `Value` (optional URL) | Open Edge with user profile/history. |
| `openbrowserFireFoxWithHistory` | `Value` (optional URL) | Open Firefox with user profile/history. |
| `openbrowser-record` | `Value` (optional URL) | Open Chrome in live recording mode. |
| `openAndMaximizebrowser` | `Value` (optional URL) | Open Chrome and maximize the window. |
| `openBrowser___` | `Value` (URL) | Wildcard launcher (`openBrowserChrome`, `openBrowserEdge`, `openBrowserFireFox`). |
| `StartNewBrowser` | None | Initiate an additional independent browser session (pair with `SwitchBrowser`). |
| `closeBrowser` | None | Close current browser tab/window (or keep open per `Running Browser & Tabs` settings). |
| `quitBrowser` | None | Quit the browser and terminate the WebDriver/Playwright session. |
| `enterurl` | `Value` (URL) | Navigate current tab to a URL (launches browser if not yet open). |
| `PageRefresh` | None | Reload the active browser page. |
| `refresh` | None | Canonical alias of `PageRefresh`. |
| `BrowserBack` | None | Navigate one entry back in browser history. |
| `BrowserForward` | None | Navigate one entry forward in browser history. |
| `maximize` | None | Maximize the browser window. |
| `fullscreen` | None | Switch the browser window to fullscreen mode. |
| `WindowSize` | `Value` (`width,height`) | Resize viewport/window (e.g. `1280,800`). |
| `mobileView` | `ActualValue` (JSON) | Emulate mobile viewport metrics via CDP (`{"Width":390,"Height":844,"PixelRatio":3,"Mobile":true}`). |
| `SetUrl` | `Value` (key name) | Store the current URL into module data (`currentUrl` if blank). |
| `AddTab` | None | Open a new blank browser tab and focus it. |
| `AddWindow` | None | Open a new browser window/tab. |
| `SwitchBrowser` | `Value` (1-based index) | Switch focus between launched browser sessions or tabs. |
| `switchTab` | `Value` (index or title) | Switch focus to tab/window by 1-based index or window title. |
| `SetBaseWindowHandle` | `Value` (optional key) | Save current window handle into module data (default key `basewindow`). |
| `SwitchToBaseWindow` | None | Return focus to the saved `basewindow` handle. |
| `SetWindowCount` | `Value` (optional key) | Store number of open window handles (default key `windowCount`). |
| `SetPopUpParentWindow` | None | Store parent window handle before opening a popup (`popupParentWindow`). |
| `SwitchToPopUpParentWindow` | None | Switch back to stored `popupParentWindow`. |
| `SwitchToPopUpWindow` | `Value` (index) | Switch to popup window by 0-based index. |
| `switchToWindowByIndex` | `Value` (index) | Switch to window by 0-based index. |
| `switchToLastWindow` | None | Switch to the most recently opened tab or popup window. |
| `switchToLastWindowAndClose` | None | Switch to the newest window, close it, and return to the first window. |
| `closeAllPopUpWindow` | None | Close all popup windows except the base window. |
| `checkWindowFocus` | `Value` (title substring) | Verify foreground OS/browser window focus matches title. |
| `switchToFrame` | `LocatorType` / `LocatorTypeValue` | Switch context into an `<iframe>` or `<frame>` element. |
| `switchToIFrame` | `LocatorType` / `LocatorTypeValue` | Canonical alias of `switchToFrame`. |
| `switchToFrameByIndex` | `Value` (0-based index) | Switch into an iframe by integer index. |
| `switchToParentFrame` | None | Move one level up from a nested iframe to its parent frame. |
| `switchToDefaultFrame` | None | Return WebDriver focus from any iframe back to the top-level document. |

---

## Scenarios

### Scenario A: Multi-Tab & Popup Window Isolation
```json
{
  "name": "Multi-Tab and Popup Lifecycle",
  "platform": "WEB",
  "engine": "SELENIUM",
  "testCases": [
    {
      "testCaseId": "BR-01",
      "Case": "Open tab, store URL, switch back, and close popups",
      "isRun": true,
      "testSteps": [
        { "steps": "1. Open Chrome on CampusFlow", "action": "openbrowserChrome", "locatorType": "NA", "locatorTypeValue": "NA", "value": "http://127.0.0.1:3100", "isRun": true },
        { "steps": "2. Maximize browser", "action": "maximize", "locatorType": "NA", "locatorTypeValue": "NA", "value": "", "isRun": true },
        { "steps": "3. Save base window handle", "action": "SetBaseWindowHandle", "locatorType": "NA", "locatorTypeValue": "NA", "value": "basewindow", "isRun": true },
        { "steps": "4. Open a second tab", "action": "AddTab", "locatorType": "NA", "locatorTypeValue": "NA", "value": "", "isRun": true },
        { "steps": "5. Navigate second tab", "action": "enterurl", "locatorType": "NA", "locatorTypeValue": "NA", "value": "http://127.0.0.1:3100/#/about", "isRun": true },
        { "steps": "6. Save URL into module key", "action": "SetUrl", "locatorType": "NA", "locatorTypeValue": "NA", "value": "SecondTabUrl", "isRun": true },
        { "steps": "7. Record open tab count", "action": "SetWindowCount", "locatorType": "NA", "locatorTypeValue": "NA", "value": "TabCount", "isRun": true },
        { "steps": "8. Close extra tabs and return to base window", "action": "closeAllPopUpWindow", "locatorType": "NA", "locatorTypeValue": "NA", "value": "", "isRun": true },
        { "steps": "9. Close browser", "action": "closeBrowser", "locatorType": "NA", "locatorTypeValue": "NA", "value": "", "isRun": true }
      ]
    }
  ]
}
```

### Scenario B: Working Inside Nested Iframes
```json
[
  { "steps": "1. Switch into outer payment iframe", "action": "switchToIFrame", "locatorType": "css", "locatorTypeValue": "iframe#payment-frame", "value": "", "isRun": true },
  { "steps": "2. Click Confirm inside iframe", "action": "click", "locatorType": "css", "locatorTypeValue": "#confirm-pay", "value": "", "isRun": true },
  { "steps": "3. Return to parent frame", "action": "switchToParentFrame", "locatorType": "NA", "locatorTypeValue": "NA", "value": "", "isRun": true },
  { "steps": "4. Return to top-level document", "action": "switchToDefaultFrame", "locatorType": "NA", "locatorTypeValue": "NA", "value": "", "isRun": true }
]
```

### Scenario C: Side-by-Side Dual Browser Comparison (`StartNewBrowser` + `SwitchBrowser`)
```json
[
  { "steps": "1. Launch Chrome session #1", "action": "openbrowserChrome", "locatorType": "NA", "locatorTypeValue": "NA", "value": "http://127.0.0.1:3100", "isRun": true },
  { "steps": "2. Start a second browser slot", "action": "StartNewBrowser", "locatorType": "NA", "locatorTypeValue": "NA", "value": "", "isRun": true },
  { "steps": "3. Launch Edge session #2", "action": "openbrowserEdge", "locatorType": "NA", "locatorTypeValue": "NA", "value": "http://127.0.0.1:3100", "isRun": true },
  { "steps": "4. Switch back to browser #1", "action": "SwitchBrowser", "locatorType": "NA", "locatorTypeValue": "NA", "value": "1", "isRun": true },
  { "steps": "5. Refresh browser #1", "action": "refresh", "locatorType": "NA", "locatorTypeValue": "NA", "value": "", "isRun": true }
]
```
