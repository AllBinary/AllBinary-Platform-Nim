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
# package org.allbinary.image

{.warning[UnusedImport]: off.}
import allbinary_java
import java/io/InputStream as InputStreamModule
export InputStreamModule
import javax/microedition/lcdui/Image as JQ_javax_microedition_lcdui_ImageModule
export JQ_javax_microedition_lcdui_ImageModule

#ImageCacheBaseAndroidJavaLibrary
type
    ImageFactory* = ref object of JObject

proc newImageFactory*(): ImageFactory
proc getInstance*(t: typedesc[ImageFactory]): ImageFactory {.discardable.}
method createImageUrl*(this: ImageFactory, url: string): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.}
method createImage*(this: ImageFactory, caller: string, width: int32, height: int32): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.}
method createImageFromInputStream*(this: ImageFactory, key: JObject, inputStream: InputStream): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.}
method createImageFromInputStream*(this: ImageFactory, inputStream: InputStream): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.}


var ImageFactory_instanceValue: ImageFactory
var ImageFactory_instanceSet = false
var ImageFactory_instanceFailed = false
proc instance*(t: typedesc[ImageFactory]): ImageFactory =
    if not ImageFactory_instanceSet:
        ImageFactory_instanceSet = true
        try:
            ImageFactory_instanceValue = newImageFactory()
        except JException:
            ImageFactory_instanceFailed = true
            raise
    elif ImageFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ImageFactory")
    ImageFactory_instanceValue


proc initImageFactory*(this: ImageFactory) =
    discard

proc newImageFactory*(): ImageFactory =
    result = jnewNamed(ImageFactory(), "org.allbinary.image.ImageFactory")
    initImageFactory(result)

proc getInstance*(t: typedesc[ImageFactory]): ImageFactory {.discardable.} =
        return ImageFactory.instance

method createImageUrl*(this: ImageFactory, url: string): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.} =
        return JQ_javax_microedition_lcdui_ImageModule.Image.createImage(url)

method createImage*(this: ImageFactory, caller: string, width: int32, height: int32): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.} =
        return JQ_javax_microedition_lcdui_ImageModule.Image.createImageWH(width, height)

method createImageFromInputStream*(this: ImageFactory, key: JObject, inputStream: InputStream): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.} =
        let image: JQ_javax_microedition_lcdui_ImageModule.Image = JQ_javax_microedition_lcdui_ImageModule.Image.createImageFromInputStream(inputStream)
        return image

method createImageFromInputStream*(this: ImageFactory, inputStream: InputStream): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.} =
        return JQ_javax_microedition_lcdui_ImageModule.Image.createImageFromInputStream(inputStream)

when defined(jStaticCheck):
    proc jStaticCheckImageFactory() {.used.} =
        discard ImageFactory.getInstance()
        discard ImageFactory.instance


when defined(jClinits):
    proc jclinitImageFactory*() =
        discard ImageFactory.instance


