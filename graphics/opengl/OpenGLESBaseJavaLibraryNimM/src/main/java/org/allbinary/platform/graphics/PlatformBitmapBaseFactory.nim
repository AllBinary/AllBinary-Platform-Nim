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
# package org.allbinary.platform.graphics

{.warning[UnusedImport]: off.}
import allbinary_java
import javax/microedition/lcdui/Image as JQ_javax_microedition_lcdui_ImageModule
export JQ_javax_microedition_lcdui_ImageModule
import org/allbinary/platform/graphics/PlatformBitmapBase as PlatformBitmapBaseModule
export PlatformBitmapBaseModule

type
    PlatformBitmapBaseFactory* = ref object of JObject

proc newPlatformBitmapBaseFactory*(): PlatformBitmapBaseFactory
method createBitmap*(this: PlatformBitmapBaseFactory, image: JQ_javax_microedition_lcdui_ImageModule.Image): PlatformBitmapBase {.base, discardable.}


var PlatformBitmapBaseFactory_NULL_PLATFORM_BITMAP_BASE_FACTORYValue: PlatformBitmapBaseFactory
var PlatformBitmapBaseFactory_NULL_PLATFORM_BITMAP_BASE_FACTORYSet = false
var PlatformBitmapBaseFactory_NULL_PLATFORM_BITMAP_BASE_FACTORYFailed = false
proc NULL_PLATFORM_BITMAP_BASE_FACTORY*(t: typedesc[PlatformBitmapBaseFactory]): PlatformBitmapBaseFactory =
    if not PlatformBitmapBaseFactory_NULL_PLATFORM_BITMAP_BASE_FACTORYSet:
        PlatformBitmapBaseFactory_NULL_PLATFORM_BITMAP_BASE_FACTORYSet = true
        try:
            PlatformBitmapBaseFactory_NULL_PLATFORM_BITMAP_BASE_FACTORYValue = newPlatformBitmapBaseFactory()
        except JException:
            PlatformBitmapBaseFactory_NULL_PLATFORM_BITMAP_BASE_FACTORYFailed = true
            raise
    elif PlatformBitmapBaseFactory_NULL_PLATFORM_BITMAP_BASE_FACTORYFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PlatformBitmapBaseFactory")
    PlatformBitmapBaseFactory_NULL_PLATFORM_BITMAP_BASE_FACTORYValue


proc initPlatformBitmapBaseFactory*(this: PlatformBitmapBaseFactory) =
    discard

proc newPlatformBitmapBaseFactory*(): PlatformBitmapBaseFactory =
    result = jnewNamed(PlatformBitmapBaseFactory(), "org.allbinary.platform.graphics.PlatformBitmapBaseFactory")
    initPlatformBitmapBaseFactory(result)

method createBitmap*(this: PlatformBitmapBaseFactory, image: JQ_javax_microedition_lcdui_ImageModule.Image): PlatformBitmapBase {.base, discardable.} =
        return PlatformBitmapBase.NULL_PLATFORM_BITMAP_BASE

when defined(jStaticCheck):
    proc jStaticCheckPlatformBitmapBaseFactory() {.used.} =
        discard PlatformBitmapBaseFactory.NULL_PLATFORM_BITMAP_BASE_FACTORY


when defined(jClinits):
    proc jclinitPlatformBitmapBaseFactory*() =
        discard PlatformBitmapBaseFactory.NULL_PLATFORM_BITMAP_BASE_FACTORY


