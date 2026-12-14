# 08. Optical Character Recognition (OCR) & Speech

Actions for configuring Tesseract OCR settings (`SetOcrSettings`), extracting text from non-DOM images/canvases/captchas (`ImageToText`, `ImageReadText`), typing OCR results into inputs (`SetImageText`), and reading selected page text aloud (`SpeakSelectedText`).

## Commands in This Group

| Action | Required Columns | Purpose |
|---|---|---|
| `SetOcrSettings` | `Value` (`key=value`, JSON, or `reset`), or `LocatorType`+`Value` | Configure OCR `executable`, `language`, `psm` (`3`/`6`/`7`/`8`/`11`), and `whitelist` for the current suite run before calling `ImageToText` / `SetImageText`. Aliases: `SetImageTextSettings`, `ConfigureOcr`. |
| `ImageToText` | `LocatorType`/`LocatorTypeValue` (image element), `ActualValue` (optional `.png` path or key) | Capture screenshot of element, run Tesseract OCR with active settings, store result in `ImageToText` module data. |
| `ImageReadText` | `LocatorType`/`LocatorTypeValue` (image element), `ActualValue` (optional `.png` path or key) | Alias/variant of `ImageToText` extracting OCR text into `ImageToText` module data. |
| `SetImageText` | `LocatorType`/`LocatorTypeValue` (input element), `Value` (optional fallback image path) | Type extracted `ImageToText` value into target input element. |
| `SpeakSelectedText` | `Value` (optional speech rate), `LocatorTypeValue` (optional voice name) | Speak currently selected browser text via Web Speech API (`SpeechSynthesisUtterance`). |

### Global vs. Scenario OCR Precedence
1. **Scenario / Step Override (`SetOcrSettings`)**: Overrides settings for the active suite run.
2. **Global Defaults (`File → Test Settings → OCR & Speech → Image recognition`)**: Persistent defaults (`tesseractPath`, `ocrLanguage`, `ocrPsm`, `ocrWhitelist`), also synced with **Tools → Image to Text (OCR)** (`Save as global defaults`).

---

## Scenarios

### Scenario A: Configure Numeric Single-Line OCR Before `ImageToText` & `SetImageText`
```json
[
  { "steps": "1. Configure OCR for numeric single-line captcha", "action": "SetOcrSettings", "locatorType": "NA", "locatorTypeValue": "NA", "value": "language=eng; psm=7; whitelist=0123456789", "isRun": true },
  { "steps": "2. Extract captcha digits via Tesseract", "action": "ImageToText", "locatorType": "css", "locatorTypeValue": "img.captcha", "value": "", "actualValue": "OcrText", "isRun": true },
  { "steps": "3. Enter extracted digits into captcha field", "action": "SetImageText", "locatorType": "css", "locatorTypeValue": "#captcha-input", "value": "", "isRun": true },
  { "steps": "4. Reset OCR overrides back to global defaults", "action": "SetOcrSettings", "locatorType": "NA", "locatorTypeValue": "NA", "value": "reset", "isRun": true }
]
```

### Scenario B: Override Using JSON Format + Multi-Language (`eng+hin`)
```json
[
  {
    "steps": "1. Apply JSON OCR settings",
    "action": "SetOcrSettings",
    "locatorType": "NA",
    "locatorTypeValue": "NA",
    "value": "{\"language\":\"eng+hin\",\"psm\":\"Single block (6)\",\"whitelist\":\"\"}",
    "isRun": true
  },
  {
    "steps": "2. Read multi-language banner text",
    "action": "ImageReadText",
    "locatorType": "css",
    "locatorTypeValue": ".receipt-canvas",
    "value": "",
    "actualValue": "reports/receipt-ocr.png",
    "isRun": true
  },
  {
    "steps": "3. Verify recognized text is stored in ImageToText",
    "action": "validateDataText",
    "locatorType": "NA",
    "locatorTypeValue": "NA",
    "value": "Receipt",
    "actualValue": "ImageToText",
    "isRun": false
  }
]
```
*(Full runnable scenario: `demo/student-registration/scenarios/23-ocr-settings-and-image-text.json`)*
