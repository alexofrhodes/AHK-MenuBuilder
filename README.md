Easy MenuBuilder class


No more need to create submenus, attach items, attach submenus to menu.  
Create submenus and add items in single line.  

Easily add buttons to multiple submenus.  


usage:  

#include AHK-MenuBuilder.ahk  

builder := MenuBuilder()  

builder.Add(["Utilities", "Email"], "test -> test1", test.Bind(test1))  
builder.Add(["Text", "Cleanup"], "test1", test1)  
builder.Add(["Text", "Formatting"], "test2", test2)  

; add to multiple locations at once  
builder.Add([["Text","Cleanup"], ["JSON"]], "Multi location - test3", test3)  

; add directly to root menu  
builder.Add([], "Root item", test4)  

builder.Show()