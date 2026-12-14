# 03. Forms, Inputs, Keyboard, Dropdowns, Checkboxes & Uploads

Actions for typing text, entering AES-GCM encrypted passwords, sending keyboard shortcuts, selecting `<select>` options, toggling checkboxes, and handling file uploads.

## Commands in This Group

| Action | Required Columns | Purpose |
|---|---|---|
| `sendkeys` | `LocatorType`/`LocatorTypeValue`, `Value` (text) | Enter text into an input/textarea (auto-decrypts `ENC:GCM:` tokens). |
| `type` | `LocatorType`/`LocatorTypeValue`, `Value` (text) | Canonical alias of `sendkeys`. |
| `typeAppend` | `LocatorType`/`LocatorTypeValue`, `Value` (text) | Append text without clearing existing field value. |
| `clearAndSendKeys` | `LocatorType`/`LocatorTypeValue`, `Value` (text) | Clear field reliably (native + JS/React setter + Ctrl+A fallback) then enter text. |
| `clear` | `LocatorType`/`LocatorTypeValue` | Clear an input or textarea. |
| `ActionSendkeys` | `LocatorType`/`LocatorTypeValue`, `Value` (text) | Type via WebDriver Actions API (or keyboard in Playwright). |
| `sendkeysAndBlur` | `LocatorType`/`LocatorTypeValue`, `Value` (text) | Clear, enter text, and trigger `blur` event. |
| `sendkeysEncrypt` | `LocatorType`/`LocatorTypeValue`, `Value` (text/token) | Enter encrypted/masked text and mask `step.value` in report. |
| `enterEncryptedPassword` | `LocatorType`/`LocatorTypeValue`, `Value` (`{{PASSWORD}}` or `ENC:GCM:...`) | Decrypt AES-256-GCM password in memory and enter without plaintext logging. |
| `SendKeysRandomString` | `LocatorType`/`LocatorTypeValue`, `ActualValue` (length, default 50) | Generate and enter a random alphanumeric string. |
| `blur` | `LocatorType`/`LocatorTypeValue` | Remove focus from element (`element.blur()`). |
| `HitTab` | `LocatorType`/`LocatorTypeValue`, `Value` (optional text) | Send optional text + `Tab` key. |
| `sendkeysEnter` | `LocatorType`/`LocatorTypeValue`, `Value` (optional text) | Send optional text + `Enter` key. |
| `sendkeysDown` | `LocatorType`/`LocatorTypeValue` | Send `ArrowDown` key to element. |
| `sendkeysUp` | `LocatorType`/`LocatorTypeValue` | Send `ArrowUp` key to element. |
| `Backspace` | None | Simulate `Backspace` key press. |
| `Delete` | None | Simulate `Delete` key press. |
| `Cancel` | None | Simulate `Escape` / cancel key press (or dismiss alert). |
| `Shift` | `Value` (optional key) | Simulate `Shift` or `Shift+<key>`. |
| `Control` | `Value` (optional key) | Simulate `Ctrl` or `Ctrl+<key>`. |
| `Alt` | `Value` (optional key) | Simulate `Alt` or `Alt+<key>`. |
| `ControlAlt` | `Value` (optional key) | Simulate `Ctrl+Alt+<key>`. |
| `AltShift` | `Value` (optional key) | Simulate `Alt+Shift+<key>`. |
| `UseKeyboard` | `Value` (key/string, e.g. `Ctrl+S`, `Enter`, `Hello`) | OS/InputSimulator keyboard typing and hotkeys. |
| `selectdropdown` | `LocatorType`/`LocatorTypeValue`, `Value` (optional) | Select dropdown by text/value/index (or first option). |
| `selectdropdownByText` | `LocatorType`/`LocatorTypeValue`, `Value` (visible text) | Select `<select>` option by visible label. |
| `selectdropdownByValue` | `LocatorType`/`LocatorTypeValue`, `Value` (`value` attr) | Select `<select>` option by `value` attribute. |
| `selectDropDownValue` | `LocatorType`/`LocatorTypeValue`, `Value` (`value` attr) | Canonical alias of `selectdropdownByValue`. |
| `selectdropdownByIndex` | `LocatorType`/`LocatorTypeValue`, `Value` (0-based int) | Select `<select>` option by integer index. |
| `DropdownValidation` | `LocatorType`/`LocatorTypeValue`, `Value` (optional text) | Verify dropdown has options and optionally select by text. |
| `GetdropdownCount` | `LocatorType`/`LocatorTypeValue` | Read option count of `<select>` into `step.actualValue`. |
| `MarkAsChecked` | `LocatorType`/`LocatorTypeValue` | Ensure checkbox or radio button is checked. |
| `MarkAsNotChecked` | `LocatorType`/`LocatorTypeValue` | Ensure checkbox is unchecked. |
| `FileUpload` | `LocatorType`/`LocatorTypeValue`, `Value` (file path) | Upload file directly into `<input type="file">`. |
| `WindowDialogHandle` | `Value` (file path) | Paste file path into native OS Open/Save dialog and press Enter. |

---

## Scenarios

### Scenario A: Secure Login, Dropdown Selection, Checkbox & File Upload
```json
[
  { "steps": "1. Enter username cleanly", "action": "clearAndSendKeys", "locatorType": "css", "locatorTypeValue": "#login-email", "value": "admin@campus.test", "isRun": true },
  { "steps": "2. Enter AES-GCM encrypted password", "action": "enterEncryptedPassword", "locatorType": "css", "locatorTypeValue": "#login-password", "value": "{{PASSWORD}}", "isRun": true },
  { "steps": "3. Check Remember Me", "action": "MarkAsChecked", "locatorType": "css", "locatorTypeValue": "#remember-me", "value": "", "isRun": true },
  { "steps": "4. Select role from dropdown by visible text", "action": "selectdropdownByText", "locatorType": "css", "locatorTypeValue": "#role-select", "value": "Administrator", "isRun": true },
  { "steps": "5. Upload verification document", "action": "FileUpload", "locatorType": "css", "locatorTypeValue": "input[type='file']", "value": "fixtures/id-card.png", "isRun": true },
  { "steps": "6. Submit with Enter key", "action": "sendkeysEnter", "locatorType": "css", "locatorTypeValue": "#login-password", "value": "", "isRun": true }
]
```

### Scenario B: Append Text, Random String & Keyboard Shortcuts
```json
[
  { "steps": "1. Append suffix to existing notes field", "action": "typeAppend", "locatorType": "css", "locatorTypeValue": "#notes", "value": " [verified]", "isRun": true },
  { "steps": "2. Generate 12-char random code in tag input", "action": "SendKeysRandomString", "locatorType": "css", "locatorTypeValue": "#tag-code", "value": "", "actualValue": "12", "isRun": true },
  { "steps": "3. Trigger Ctrl+S shortcut", "action": "UseKeyboard", "locatorType": "NA", "locatorTypeValue": "NA", "value": "Ctrl+S", "isRun": true }
]
```
