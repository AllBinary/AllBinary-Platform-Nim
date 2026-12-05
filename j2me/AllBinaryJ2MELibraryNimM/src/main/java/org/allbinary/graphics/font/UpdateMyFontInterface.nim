#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2025 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary.graphics.font

{.warning[UnusedImport]: off.}
import allbinary_java
import javax/microedition/lcdui/Graphics as GraphicsModule
export GraphicsModule

type
    UpdateMyFontInterface* = ref object of JObject

proc newUpdateMyFontInterface*(): UpdateMyFontInterface = UpdateMyFontInterface()



method updateMeasurement*(this: UpdateMyFontInterface, graphics: Graphics) {.base.} =
        raise newJException("AbstractMethodError", "updateMeasurement")

