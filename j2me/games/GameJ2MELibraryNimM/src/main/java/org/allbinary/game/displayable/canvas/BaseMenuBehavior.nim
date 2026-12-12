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
# package org.allbinary.game.displayable.canvas

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/graphics/displayable/event/DisplayChangeEvent as DisplayChangeEventModule
export DisplayChangeEventModule
import org/allbinary/game/displayable/canvas/AllBinaryGameCanvas as AllBinaryGameCanvasModule
export AllBinaryGameCanvasModule

type
    BaseMenuBehavior* = ref object of JObject

proc newBaseMenuBehavior*(): BaseMenuBehavior
proc getInstance*(t: typedesc[BaseMenuBehavior]): BaseMenuBehavior {.discardable.}
method onDisplayChangeEvent*(this: BaseMenuBehavior, allBinaryGameCanvas: AllBinaryGameCanvas, displayChangeEvent: DisplayChangeEvent) {.base.}
method initSpecialPaint*(this: BaseMenuBehavior, allBinaryGameCanvas: AllBinaryGameCanvas) {.base.}
method initMenu*(this: BaseMenuBehavior, allBinaryGameCanvas: AllBinaryGameCanvas) {.base.}
method updateMenu*(this: BaseMenuBehavior, allBinaryGameCanvas: AllBinaryGameCanvas) {.base.}
method popupMenu*(this: BaseMenuBehavior, allBinaryGameCanvas: AllBinaryGameCanvas) {.base.}
method closeMenu*(this: BaseMenuBehavior, allBinaryGameCanvas: AllBinaryGameCanvas) {.base.}

import org/allbinary/graphics/paint/NullPaintable as NullPaintableModule
export NullPaintableModule

var BaseMenuBehavior_instanceValue: BaseMenuBehavior
var BaseMenuBehavior_instanceSet = false
var BaseMenuBehavior_instanceFailed = false
proc instance*(t: typedesc[BaseMenuBehavior]): BaseMenuBehavior =
    if not BaseMenuBehavior_instanceSet:
        BaseMenuBehavior_instanceSet = true
        try:
            BaseMenuBehavior_instanceValue = newBaseMenuBehavior()
        except JException:
            BaseMenuBehavior_instanceFailed = true
            raise
    elif BaseMenuBehavior_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BaseMenuBehavior")
    BaseMenuBehavior_instanceValue


proc initBaseMenuBehavior*(this: BaseMenuBehavior) =
    discard

proc newBaseMenuBehavior*(): BaseMenuBehavior =
    result = jnewNamed(BaseMenuBehavior(), "org.allbinary.game.displayable.canvas.BaseMenuBehavior")
    initBaseMenuBehavior(result)

proc getInstance*(t: typedesc[BaseMenuBehavior]): BaseMenuBehavior {.discardable.} =
        return BaseMenuBehavior.instance

method onDisplayChangeEvent*(this: BaseMenuBehavior, allBinaryGameCanvas: AllBinaryGameCanvas, displayChangeEvent: DisplayChangeEvent) {.base.} =
        discard

method initSpecialPaint*(this: BaseMenuBehavior, allBinaryGameCanvas: AllBinaryGameCanvas) {.base.} =
        allBinaryGameCanvas.setNonBotPaintableP(NullPaintable.getInstance())

method initMenu*(this: BaseMenuBehavior, allBinaryGameCanvas: AllBinaryGameCanvas) {.base.} =
        discard

method updateMenu*(this: BaseMenuBehavior, allBinaryGameCanvas: AllBinaryGameCanvas) {.base.} =
        discard

method popupMenu*(this: BaseMenuBehavior, allBinaryGameCanvas: AllBinaryGameCanvas) {.base.} =
        discard

method closeMenu*(this: BaseMenuBehavior, allBinaryGameCanvas: AllBinaryGameCanvas) {.base.} =
        discard

when defined(jStaticCheck):
    proc jStaticCheckBaseMenuBehavior() {.used.} =
        discard BaseMenuBehavior.getInstance()
        discard BaseMenuBehavior.instance


when defined(jClinits):
    proc jclinitBaseMenuBehavior*() =
        discard BaseMenuBehavior.instance


