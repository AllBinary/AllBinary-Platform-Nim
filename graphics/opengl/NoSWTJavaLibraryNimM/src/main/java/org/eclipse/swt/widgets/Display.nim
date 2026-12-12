#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.eclipse.swt.widgets

{.warning[UnusedImport]: off.}
import allbinary_java

type
    Display* = ref object of JObject

proc newDisplay*(): Display
method sleep*(this: Display) {.base.}



proc initDisplay*(this: Display) =
    discard

proc newDisplay*(): Display =
    result = jnewNamed(Display(), "org.eclipse.swt.widgets.Display")
    initDisplay(result)

method sleep*(this: Display) {.base.} =
        discard

