#Requires AutoHotkey v2.0

#include AHK-MenuBuilder.ahk

; ======================================================
; CREATE BUILDER
; ======================================================

builder := MenuBuilder()

; ======================================================
; TEST FUNCTIONS
; ======================================================

test1(*) => MsgBox("You selected test1")
test2(*) => MsgBox("You selected test2")
test3(*) => MsgBox("You selected test3")
test4(*) => MsgBox("You selected test4")

test(fn, *) {
    MsgBox("You selected function: " fn.Name)
}

; ======================================================
; ADD MENU ITEMS
; ======================================================

builder.Add(["Utilities", "Email"], "test -> test1", test.Bind(test1))
builder.Add(["Text", "Cleanup"], "test1", test1)
builder.Add(["Text", "Formatting"], "test2", test2)

; add to multiple locations at once
builder.Add([["Text","Cleanup"], ["JSON"]], "Multi location - test3", test3)

; add directly to root menu
builder.Add([], "Root item", test4)

builder.Show()
