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
# package javax.microedition.lcdui

{.warning[UnusedImport]: off.}
import allbinary_java
import javax/microedition/lcdui/Image as ImageModule
export ImageModule

type
    NullImage* = ref object of JObject

proc newNullImage*(): NullImage


var NullImage_NULL_IMAGE_ARRAYValue: JArray[Image]
var NullImage_NULL_IMAGE_ARRAYSet = false
var NullImage_NULL_IMAGE_ARRAYFailed = false
proc NULL_IMAGE_ARRAY*(t: typedesc[NullImage]): JArray[Image] =
    if not NullImage_NULL_IMAGE_ARRAYSet:
        NullImage_NULL_IMAGE_ARRAYSet = true
        try:
            NullImage_NULL_IMAGE_ARRAYValue = newJArray[Image](0, default(Image))
        except JException:
            NullImage_NULL_IMAGE_ARRAYFailed = true
            raise
    elif NullImage_NULL_IMAGE_ARRAYFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class NullImage")
    NullImage_NULL_IMAGE_ARRAYValue

var NullImage_NULL_IMAGEStaticValue: Image
var NullImage_NULL_IMAGEStaticSet = false
var NullImage_NULL_IMAGEStaticFailed = false
proc NULL_IMAGEStatic*(t: typedesc[NullImage]): Image =
    if not NullImage_NULL_IMAGEStaticSet:
        NullImage_NULL_IMAGEStaticSet = true
        try:
            NullImage_NULL_IMAGEStaticValue = newImage()
        except JException:
            NullImage_NULL_IMAGEStaticFailed = true
            raise
    elif NullImage_NULL_IMAGEStaticFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class NullImage")
    NullImage_NULL_IMAGEStaticValue


proc initNullImage*(this: NullImage) =
    discard

proc newNullImage*(): NullImage =
    result = jnewNamed(NullImage(), "javax.microedition.lcdui.NullImage")
    initNullImage(result)

when defined(jStaticCheck):
    proc jStaticCheckNullImage() {.used.} =
        discard NullImage.NULL_IMAGE_ARRAY
        discard NullImage.NULL_IMAGEStatic


when defined(jClinits):
    proc jclinitNullImage*() =
        discard NullImage.NULL_IMAGE_ARRAY
        discard NullImage.NULL_IMAGEStatic


