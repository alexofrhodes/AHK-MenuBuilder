# MenuBuilder for AutoHotkey v2

A flexible, feature-rich menu builder for AutoHotkey v2, supporting:

- Nested submenus created on the fly
- **Multi-location** menu items in one line  
- **Multi-call** menu items   
- **Pinning** items from anywhere with Ctrl+Click  

_default test menu.show hotkey is backtick `_

---

## Features

### 1. Normal click
Click a menu item normally to execute its associated function or array of functions.

### 2. Ctrl + Click → Pin / Unpin
- **Ctrl + Click** on any menu item: pins the item to the root menu with a 📌 prefix.  
- **Ctrl + Click** on a pinned item: unpins it and removes it from the root menu.  
- The first pinned item automatically inserts a separator at the top of the root menu.

### 3. Multi-call items
Assign multiple callbacks to a single menu item by passing an array of functions. All callbacks will execute in order.

### 4. Bound functions
Supports bound functions (callbacks with pre-set parameters) using `.Bind()`.

### 5. Separators
- Add a visual separator by calling `Add()` with no arguments.  
- Separators can be added at the root or inside submenus.

### 6. Nested submenus
Create submenus dynamically by passing a tag path array:

```ahk
builder.Add(["Parent","Child"], "Item Name", callback)
```

Or multiple locations at once:

```ahk
builder.Add([["Parent1","Child"], ["Parent2"]], "Item Name", callback)
```

### 7. Submenu / Tag Path Argument
The first argument to `Add()` specifies where the menu item should be placed. It supports several formats:

- **null or empty** → adds the item to the root menu:

```ahk
builder.Add([], "Item Name", callback)
```

- **Single string** → creates or uses a submenu with that name:

```ahk
builder.Add("Parent", "Item Name", callback)
```

- **Array of strings** → creates a nested submenu path:

```ahk
builder.Add(["Parent", "Submenu"], "Item Name", callback)
```

- **Array of arrays** → adds the item to multiple submenus at once:

```ahk
builder.Add([["S1", "S1.1"], ["S2"]], "Item Name", callback)
```

This flexible syntax allows you to create items in the root menu, single submenus, deep nested menus, or multiple locations in one call.

---

## Quick Start Example

```ahk
#Requires AutoHotkey v2
#include MenuBuilder.ahk

builder := MenuBuilder()

; Single function
builder.Add("Utilities", "Say Hello", () => MsgBox("Hello!"))

; Bound function
builder.Add("Utilities", "Greet User", (name) => MsgBox("Hi, " name).Bind("Alice"))

; Multi-call function
builder.Add("Advanced", "Multi Actions", [
    () => MsgBox("Action 1"),
    () => MsgBox("Action 2")
])

; Separator
builder.Add("Utilities")   ; separator in Utilities submenu
builder.Add()              ; separator at root

; Multi-location item
builder.Add([["Text","Cleanup"], ["JSON"]], "Clean & Format", () => MsgBox("Cleaning..."))

; Show the menu
builder.Show()
```

---

## Pinning Usage

- **Ctrl + Click**: pin any item to root menu  
- **Pinned item label**: 📌 prefix  
- **First pin**: automatically adds a separator at the top of the root menu  
- **Ctrl + Click on pinned item**: unpin and remove  

---
