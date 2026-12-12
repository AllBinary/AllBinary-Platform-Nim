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
# package org.allbinary.image

{.warning[UnusedImport]: off.}
import allbinary_java
import javax/microedition/lcdui/Image as JQ_javax_microedition_lcdui_ImageModule
export JQ_javax_microedition_lcdui_ImageModule
import org/allbinary/graphics/paint/PaintableInterface as PaintableInterfaceModule
export PaintableInterfaceModule

type
    PaintableToImageUtil* = ref object of JObject

proc newPaintableToImageUtil*(): PaintableToImageUtil
proc getImage*(t: typedesc[PaintableToImageUtil], paintableInterface: PaintableInterface, width: int32, height: int32): JQ_javax_microedition_lcdui_ImageModule.Image {.discardable.}

import javax/microedition/lcdui/Graphics as GraphicsModule
export GraphicsModule
import org/allbinary/image/GameFeatureImageCacheFactory as GameFeatureImageCacheFactoryModule
export GameFeatureImageCacheFactoryModule

var PaintableToImageUtil_instanceValue: PaintableToImageUtil
var PaintableToImageUtil_instanceSet = false
var PaintableToImageUtil_instanceFailed = false
proc instance*(t: typedesc[PaintableToImageUtil]): PaintableToImageUtil =
    if not PaintableToImageUtil_instanceSet:
        PaintableToImageUtil_instanceSet = true
        try:
            PaintableToImageUtil_instanceValue = newPaintableToImageUtil()
        except JException:
            PaintableToImageUtil_instanceFailed = true
            raise
    elif PaintableToImageUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaintableToImageUtil")
    PaintableToImageUtil_instanceValue


proc initPaintableToImageUtil*(this: PaintableToImageUtil) =
    discard

proc newPaintableToImageUtil*(): PaintableToImageUtil =
    result = jnewNamed(PaintableToImageUtil(), "org.allbinary.image.PaintableToImageUtil")
    initPaintableToImageUtil(result)

proc getImage*(t: typedesc[PaintableToImageUtil], paintableInterface: PaintableInterface, width: int32, height: int32): JQ_javax_microedition_lcdui_ImageModule.Image {.discardable.} =
        var image: JQ_javax_microedition_lcdui_ImageModule.Image = GameFeatureImageCacheFactory.getInstance().get(jClassName(PaintableToImageUtil.instance), width, height)
        var graphics: Graphics = image.getGraphics()
        paintableInterface.paint(graphics)
        return image

when defined(jStaticCheck):
    proc jStaticCheckPaintableToImageUtil() {.used.} =
        discard PaintableToImageUtil.getImage(default(PaintableInterface), default(int32), default(int32))
        discard PaintableToImageUtil.instance


when defined(jClinits):
    proc jclinitPaintableToImageUtil*() =
        discard PaintableToImageUtil.instance


