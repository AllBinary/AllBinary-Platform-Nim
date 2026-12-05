#[
 
  AllBinary Open License Version 1
  Copyright (c) 2011 AllBinary
  
  By agreeing to this license you and any business entity you represent are
  legally bound to the AllBinary Open License Version 1 legal agreement.
  
  You may obtain the AllBinary Open License Version 1 legal agreement from
  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
  
  Created By: Travis Berthelot
   
]#
# Generated Code Do Not Modify
# package org.allbinary.graphics

{.warning[UnusedImport]: off.}
import allbinary_java

type
    ScreenListenerInterface* = ref object of JObject

proc newScreenListenerInterface*(): ScreenListenerInterface = ScreenListenerInterface()



method onFullScreen*(this: ScreenListenerInterface, isFullScreen: bool) {.base.} =
        raise newJException("AbstractMethodError", "onFullScreen")

method onFullScreenDisplay*(this: ScreenListenerInterface) {.base.} =
        raise newJException("AbstractMethodError", "onFullScreenDisplay")

