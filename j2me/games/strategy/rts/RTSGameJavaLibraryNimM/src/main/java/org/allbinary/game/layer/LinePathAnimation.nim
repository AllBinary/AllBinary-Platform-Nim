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

type
    LinePathAnimation* = ref object of JObject

proc newLinePathAnimation*(): LinePathAnimation
proc getInstance*(t: typedesc[LinePathAnimation]): LinePathAnimation {.discardable.}
method paint*(this: LinePathAnimation, graphics: Graphics, point: GPoint, nextPoint: GPoint, tiledLayer: Layer) {.base.}


var LinePathAnimation_instanceValue: LinePathAnimation
var LinePathAnimation_instanceSet = false
var LinePathAnimation_instanceFailed = false
proc instance*(t: typedesc[LinePathAnimation]): LinePathAnimation =
    if not LinePathAnimation_instanceSet:
        LinePathAnimation_instanceSet = true
        try:
            LinePathAnimation_instanceValue = newLinePathAnimation()
        except JException:
            LinePathAnimation_instanceFailed = true
            raise
    elif LinePathAnimation_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class LinePathAnimation")
    LinePathAnimation_instanceValue


proc initLinePathAnimation*(this: LinePathAnimation) =
    discard

proc newLinePathAnimation*(): LinePathAnimation =
    result = jnewNamed(LinePathAnimation(), "org.allbinary.game.layer.LinePathAnimation")
    initLinePathAnimation(result)

proc getInstance*(t: typedesc[LinePathAnimation]): LinePathAnimation {.discardable.} =
        return LinePathAnimation.instance

method paint*(this: LinePathAnimation, graphics: Graphics, point: GPoint, nextPoint: GPoint, tiledLayer: Layer) {.base.} =
        graphics.drawLine(nextPoint.getX(), nextPoint.getY(), point.getX(), point.getY())

when defined(jStaticCheck):
    proc jStaticCheckLinePathAnimation() {.used.} =
        discard LinePathAnimation.getInstance()
        discard LinePathAnimation.instance


when defined(jClinits):
    proc jclinitLinePathAnimation*() =
        discard LinePathAnimation.instance


