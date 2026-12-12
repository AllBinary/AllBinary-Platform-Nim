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
# package org.allbinary.media.image

{.warning[UnusedImport]: off.}
import allbinary_java
import java/awt/Color as ColorModule
export ColorModule

type
    ImageJ2SEUtil* = ref object of JObject
        TRANSPARENT_COLOR*: Color

proc newImageJ2SEUtil*(): ImageJ2SEUtil
proc getInstance*(t: typedesc[ImageJ2SEUtil]): ImageJ2SEUtil {.discardable.}


var ImageJ2SEUtil_instanceValue: ImageJ2SEUtil
var ImageJ2SEUtil_instanceSet = false
var ImageJ2SEUtil_instanceFailed = false
proc instance*(t: typedesc[ImageJ2SEUtil]): ImageJ2SEUtil =
    if not ImageJ2SEUtil_instanceSet:
        ImageJ2SEUtil_instanceSet = true
        try:
            ImageJ2SEUtil_instanceValue = newImageJ2SEUtil()
        except JException:
            ImageJ2SEUtil_instanceFailed = true
            raise
    elif ImageJ2SEUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ImageJ2SEUtil")
    ImageJ2SEUtil_instanceValue


# Java field initializers run after the base initializer
proc initFieldsImageJ2SEUtil(this: ImageJ2SEUtil) =
    this.TRANSPARENT_COLOR = newColor(0, 0, 0, 0)
    discard

proc initImageJ2SEUtil*(this: ImageJ2SEUtil) =
    this.initFieldsImageJ2SEUtil()

proc newImageJ2SEUtil*(): ImageJ2SEUtil =
    result = jnewNamed(ImageJ2SEUtil(), "org.allbinary.media.image.ImageJ2SEUtil")
    initImageJ2SEUtil(result)

proc getInstance*(t: typedesc[ImageJ2SEUtil]): ImageJ2SEUtil {.discardable.} =
        return ImageJ2SEUtil.instance

when defined(jStaticCheck):
    proc jStaticCheckImageJ2SEUtil() {.used.} =
        discard ImageJ2SEUtil.getInstance()
        discard ImageJ2SEUtil.instance


when defined(jClinits):
    proc jclinitImageJ2SEUtil*() =
        discard ImageJ2SEUtil.instance


