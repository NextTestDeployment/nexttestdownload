# 02. Clicks, Mouse Gestures & Scrolling

Actions for clicking elements (WebDriver, JavaScript, parent-child scoped), hovering, drag-and-drop, mouse offset moves, and viewport/element scrolling.

## Commands in This Group

| Action | Required Columns | Purpose |
|---|---|---|
| `click` | `LocatorType` / `LocatorTypeValue` | Standard click (or tap in mobile / click in desktop). |
| `DoubleClick` | `LocatorType` / `LocatorTypeValue` | Double-click target element. |
| `ContextClick` | `LocatorType` / `LocatorTypeValue` | Right-click (context menu) target element. |
| `Jclick` | `LocatorType` / `LocatorTypeValue` | JavaScript `element.click()` bypassing overlays. |
| `JXpathclick` | `LocatorTypeValue` (XPath list `:,:`) | JavaScript click using XPath selector(s). |
| `ParentChildClick` | `LocatorType`/`LocatorTypeValue` (parent), `Value` (child text), `ActualValue` (child selector) | Find parent row/container, then click child matching text. |
| `ParentChildStartWithClick` | `LocatorType`/`LocatorTypeValue` (parent), `Value` (prefix), `ActualValue` (child selector) | Click child inside parent whose text starts with `Value`. |
| `mouseHover` | `LocatorType` / `LocatorTypeValue` | Hover mouse over element to open menus/tooltips. |
| `mousemove` | `LocatorType` / `LocatorTypeValue` | Move mouse pointer to element. |
| `MoveToElement` | `LocatorType` / `LocatorTypeValue` | Move mouse pointer onto element via Actions API. |
| `MoveToElementBuild` | `LocatorType` / `LocatorTypeValue` | Move mouse pointer to element using `Actions.build().perform()`. |
| `MoveByOffsetFromElement` | `LocatorType`/`LocatorTypeValue`, `Value` (`x,y`) | Move mouse cursor by `(x, y)` pixels relative to element. |
| `MoveByOffsetFromViewport` | `Value` (`x,y`) | Move mouse cursor by `(x, y)` offset from viewport. |
| `MoveOffsetfromCurrentPointerLocation` | `Value` (`x,y`) | Move mouse cursor relative to current pointer position. |
| `ClickAndHold` | `LocatorType` / `LocatorTypeValue` | Press and hold left mouse button on element. |
| `clickAndRelease` | `LocatorType` / `LocatorTypeValue` | Release held mouse button. |
| `SetPreviousWebElement` | `LocatorType` / `LocatorTypeValue` | Store source element before `DragAndDrop` or `DragAndDropByOffset`. |
| `DragAndDrop` | `LocatorType` / `LocatorTypeValue` (target) | Drag stored `SetPreviousWebElement` onto target element. |
| `DragAndDropByOffset` | `LocatorType` / `LocatorTypeValue` (target), `Value` (`x,y`) | Drag stored element by `(x, y)` offset and release on target. |
| `MouseBackClick` | None | Navigate back (mouse back gesture). |
| `MouseForwardClick` | None | Navigate forward (mouse forward gesture). |
| `UseMouse` | `Value` (command string) | OS-level mouse simulator (`LeftButtonClick`, `RightButtonClick`, `LeftButtonDoubleClick`, `MoveMouseBy:100,50`, `VerticalScroll:5`). |
| `scrollIntoView` | `LocatorType` / `LocatorTypeValue` | Scroll element smoothly into viewport center. |
| `scrollToElement` | `LocatorType` / `LocatorTypeValue` | Scroll page until element is centered. |
| `scrollToElementAndClick` | `LocatorType` / `LocatorTypeValue` | Scroll element into view and click it. |
| `scrollTo` | `Value` (`x,y`) | Scroll window to absolute `(x, y)` coordinates. |
| `scrollBy` | `Value` (`x,y`) | Scroll window by relative `(x, y)` pixel delta. |

---

## Scenarios

### Scenario A: Parent-Child Row Action + Hover + Scroll
```json
[
  { "steps": "1. Scroll to student directory table", "action": "scrollIntoView", "locatorType": "css", "locatorTypeValue": "#records-table", "value": "", "isRun": true },
  { "steps": "2. Hover over row action menu", "action": "mouseHover", "locatorType": "css", "locatorTypeValue": "#records-table tbody tr:first-child", "value": "", "isRun": true },
  { "steps": "3. Click Edit button inside Aarav Sharma row", "action": "ParentChildClick", "locatorType": "xpath", "locatorTypeValue": "//table[@id='records-table']//tr[contains(., 'Aarav Sharma')]", "value": "Edit", "actualValue": "button", "isRun": true }
]
```

### Scenario B: Drag and Drop Between Two Elements
```json
[
  { "steps": "1. Register draggable card as source element", "action": "SetPreviousWebElement", "locatorType": "css", "locatorTypeValue": "#card-todo-1", "value": "", "isRun": true },
  { "steps": "2. Drag card onto In-Progress column", "action": "DragAndDrop", "locatorType": "css", "locatorTypeValue": "#column-in-progress", "value": "", "isRun": true }
]
```

### Scenario C: Overlay-Safe JavaScript Click & Scroll
```json
[
  { "steps": "1. Scroll down 400px", "action": "scrollBy", "locatorType": "NA", "locatorTypeValue": "NA", "value": "0,400", "isRun": true },
  { "steps": "2. Force click submit behind sticky footer", "action": "Jclick", "locatorType": "css", "locatorTypeValue": "button[type='submit']", "value": "", "isRun": true },
  { "steps": "3. Scroll back to page top", "action": "scrollTo", "locatorType": "NA", "locatorTypeValue": "NA", "value": "0,0", "isRun": true }
]
```
