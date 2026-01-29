#Requires AutoHotkey v2


; ======================================================
; MENU TAG BUILDER CLASS
; ======================================================

class MenuBuilder {

    __New() {
        this.rootMenu := Menu()
        this.submenus := Map()
    }

    ; ----------------------------------------------
    ; Public API
    ; ----------------------------------------------
    Add(tagsArray, name, func) {

        ; no tags → add directly
        if !IsObject(tagsArray) || tagsArray.Length = 0 {
            this.rootMenu.Add(name, func)
            return
        }

        ; allow multiple tag paths:
        ; [
        ;   ["Text","Cleanup"],
        ;   ["JSON"]
        ; ]
        if IsObject(tagsArray[1]) {
            for _, tagPath in tagsArray
                this._addPath(tagPath, name, func)
        } else {
            this._addPath(tagsArray, name, func)
        }
    }

    Show() {
        this.rootMenu.Show()
    }

    Menu {
        get => this.rootMenu
    }

    ; ----------------------------------------------
    ; Internal logic
    ; ----------------------------------------------
    _addPath(tagPath, name, func) {

        currentMenu := this.rootMenu
        mapKey := ""

        for _, tag in tagPath {

            tag := Trim(tag)
            if tag = ""
                continue

            mapKey .= "|" StrLower(tag)

            if !this.submenus.Has(mapKey) {
                submenu := Menu()
                this.submenus[mapKey] := submenu
                currentMenu.Add(tag, submenu)
            }

            currentMenu := this.submenus[mapKey]
        }

        currentMenu.Add(name, func)
    }
}
