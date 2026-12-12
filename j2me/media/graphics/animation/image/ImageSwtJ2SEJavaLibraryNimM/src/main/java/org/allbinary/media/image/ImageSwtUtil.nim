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

type
    ImageSwtUtil* = ref object of JObject

proc newImageSwtUtil*(): ImageSwtUtil
proc getInstance*(t: typedesc[ImageSwtUtil]): ImageSwtUtil {.discardable.}


var ImageSwtUtil_instanceValue: ImageSwtUtil
var ImageSwtUtil_instanceSet = false
var ImageSwtUtil_instanceFailed = false
proc instance*(t: typedesc[ImageSwtUtil]): ImageSwtUtil =
    if not ImageSwtUtil_instanceSet:
        ImageSwtUtil_instanceSet = true
        try:
            ImageSwtUtil_instanceValue = newImageSwtUtil()
        except JException:
            ImageSwtUtil_instanceFailed = true
            raise
    elif ImageSwtUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ImageSwtUtil")
    ImageSwtUtil_instanceValue


proc initImageSwtUtil*(this: ImageSwtUtil) =
    discard

proc newImageSwtUtil*(): ImageSwtUtil =
    result = jnewNamed(ImageSwtUtil(), "org.allbinary.media.image.ImageSwtUtil")
    initImageSwtUtil(result)

proc getInstance*(t: typedesc[ImageSwtUtil]): ImageSwtUtil {.discardable.} =
        return ImageSwtUtil.instance

when defined(jStaticCheck):
    proc jStaticCheckImageSwtUtil() {.used.} =
        discard ImageSwtUtil.getInstance()
        discard ImageSwtUtil.instance


when defined(jClinits):
    proc jclinitImageSwtUtil*() =
        discard ImageSwtUtil.instance


