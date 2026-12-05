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
# package org.allbinary.graphics.j2me.workarea.canvas.event

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/graphics/j2me/workarea/canvas/event/MyCanvasEvent as MyCanvasEventModule
export MyCanvasEventModule

type
    MyCanvasEventListener* = ref object of JObject

proc newMyCanvasEventListener*(): MyCanvasEventListener = MyCanvasEventListener()



method delete*(this: MyCanvasEventListener, evt: MyCanvasEvent) {.base.} =
        raise newJException("AbstractMethodError", "delete")

method duplicate*(this: MyCanvasEventListener, evt: MyCanvasEvent) {.base.} =
        raise newJException("AbstractMethodError", "duplicate")

method select*(this: MyCanvasEventListener, evt: MyCanvasEvent) {.base.} =
        raise newJException("AbstractMethodError", "select")

method rotate*(this: MyCanvasEventListener, evt: MyCanvasEvent) {.base.} =
        raise newJException("AbstractMethodError", "rotate")

method explode*(this: MyCanvasEventListener, evt: MyCanvasEvent) {.base.} =
        raise newJException("AbstractMethodError", "explode")

method autoExplode*(this: MyCanvasEventListener, evt: MyCanvasEvent) {.base.} =
        raise newJException("AbstractMethodError", "autoExplode")

method center*(this: MyCanvasEventListener, evt: MyCanvasEvent) {.base.} =
        raise newJException("AbstractMethodError", "center")

