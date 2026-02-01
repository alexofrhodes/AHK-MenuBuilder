#Requires AutoHotkey v2.0
#SingleInstance Force

#include AHK-MenuBuilder.ahk

builder := MenuBuilder()

; One could add hotkeys AND also add callbacks to menu

test1(*) => MsgBox("Executed: test1")
test2(*) => MsgBox("Executed: test2")
test3(*) => MsgBox("Executed: test3")
test4(*) => MsgBox("Executed: test4")

testBound(msg, *) => MsgBox("Bound function says: " msg)

multiCall1(*) => MsgBox("MultiCall part 1")
multiCall2(*) => MsgBox("MultiCall part 2")

; Single function
builder.Add("Utilities", "Single test1", test1)

; Bound function
builder.Add("Utilities", "Bound function test", testBound.Bind("Hello from Bind"))

; Multi-call
builder.Add(["Advanced"], "Multi-call test", [multiCall1, multiCall2])

builder.Add()

; Multi-location item
builder.Add([["Text", "Cleanup"], ["JSON"]], "Multi-location test3", test3)

; Separator examples

; builder.Add()                       ; root separator
; builder.Add("Utilities")            ; separator in Utilities
; builder.Add(["Text","Cleanup"])     ; separator in nested submenu


; Root item
builder.Add([], "Root test4", test4)


`::builder.Show()

