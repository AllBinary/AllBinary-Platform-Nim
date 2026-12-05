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
# package org.allbinary.graphics.paint

{.warning[UnusedImport]: off.}
import allbinary_java
import javax/microedition/lcdui/Graphics as GraphicsModule
export GraphicsModule

type
    LocationPaintableInterface* = ref object of JObject

proc newLocationPaintableInterface*(): LocationPaintableInterface = LocationPaintableInterface()



method paintXY*(this: LocationPaintableInterface, graphics: Graphics, x: int32, y: int32) {.base.} =
        raise newJException("AbstractMethodError", "paintXY")

