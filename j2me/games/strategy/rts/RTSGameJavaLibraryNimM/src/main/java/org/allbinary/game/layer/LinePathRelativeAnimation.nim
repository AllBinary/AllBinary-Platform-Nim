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
# package org.allbinary.game.layer

{.warning[UnusedImport]: off.}
import allbinary_java
import javax/microedition/lcdui/Graphics as GraphicsModule
export GraphicsModule
import org/allbinary/graphics/GPoint as GPointModule
export GPointModule
import org/allbinary/layer/Layer as LayerModule
export LayerModule
import org/allbinary/game/layer/LinePathAnimation as LinePathAnimationModule
export LinePathAnimationModule

type
    LinePathRelativeAnimation* = ref object of LinePathAnimation

proc newLinePathRelativeAnimation*(): LinePathRelativeAnimation
proc getInstance*(t: typedesc[LinePathRelativeAnimation]): LinePathAnimation {.discardable.}
method paint*(this: LinePathRelativeAnimation, graphics: Graphics, point: GPoint, nextPoint: GPoint, tiledLayer: Layer)


var LinePathRelativeAnimation_instanceCValue: LinePathRelativeAnimation
var LinePathRelativeAnimation_instanceCSet = false
var LinePathRelativeAnimation_instanceCFailed = false
proc instanceC*(t: typedesc[LinePathRelativeAnimation]): LinePathRelativeAnimation =
    if not LinePathRelativeAnimation_instanceCSet:
        LinePathRelativeAnimation_instanceCSet = true
        try:
            LinePathRelativeAnimation_instanceCValue = newLinePathRelativeAnimation()
        except JException:
            LinePathRelativeAnimation_instanceCFailed = true
            raise
    elif LinePathRelativeAnimation_instanceCFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class LinePathRelativeAnimation")
    LinePathRelativeAnimation_instanceCValue


proc initLinePathRelativeAnimation*(this: LinePathRelativeAnimation) =
    initLinePathAnimation(this)

proc newLinePathRelativeAnimation*(): LinePathRelativeAnimation =
    result = jnewNamed(LinePathRelativeAnimation(), "org.allbinary.game.layer.LinePathRelativeAnimation")
    initLinePathRelativeAnimation(result)

proc getInstance*(t: typedesc[LinePathRelativeAnimation]): LinePathAnimation {.discardable.} =
        return LinePathRelativeAnimation.instanceC

method paint*(this: LinePathRelativeAnimation, graphics: Graphics, point: GPoint, nextPoint: GPoint, tiledLayer: Layer) =
        graphics.drawLine(nextPoint.getX() -% tiledLayer.getXP(), nextPoint.getY() -% tiledLayer.getYP(), point.getX() -% tiledLayer.getXP(), point.getY() -% tiledLayer.getYP())

when defined(jStaticCheck):
    proc jStaticCheckLinePathRelativeAnimation() {.used.} =
        discard LinePathRelativeAnimation.getInstance()
        discard LinePathRelativeAnimation.instanceC


when defined(jClinits):
    proc jclinitLinePathRelativeAnimation*() =
        discard LinePathRelativeAnimation.instanceC


when declared(newLinePathRelativeAnimationHook0):
    newLinePathRelativeAnimationHook0 = proc (): LinePathAnimation = newLinePathRelativeAnimation()

