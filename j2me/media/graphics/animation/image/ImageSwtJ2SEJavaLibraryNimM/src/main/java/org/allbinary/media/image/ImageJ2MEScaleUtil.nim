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
import javax/microedition/lcdui/Image as ImageModule
export ImageModule

type
    ImageJ2MEScaleUtil* = ref object of JObject

proc newImageJ2MEScaleUtil*(): ImageJ2MEScaleUtil
proc initImageJ2MEScaleUtil*(this: ImageJ2MEScaleUtil)
proc getInstance*(t: typedesc[ImageJ2MEScaleUtil]): ImageJ2MEScaleUtil {.discardable.}
method scaleArray*(this: ImageJ2MEScaleUtil, images: JArray[Image], width: int32, height: int32): JArray[Image] {.base, discardable.}
method scale*(this: ImageJ2MEScaleUtil, image: Image, width: int32, height: int32): Image {.base, discardable.}

import org/allbinary/media/image/ImageCopyUtil as ImageCopyUtilModule
export ImageCopyUtilModule

var ImageJ2MEScaleUtil_instanceValue: ImageJ2MEScaleUtil
var ImageJ2MEScaleUtil_instanceSet = false
proc instance*(t: typedesc[ImageJ2MEScaleUtil]): ImageJ2MEScaleUtil =
    if not ImageJ2MEScaleUtil_instanceSet:
        ImageJ2MEScaleUtil_instanceSet = true
        ImageJ2MEScaleUtil_instanceValue = newImageJ2MEScaleUtil()
    ImageJ2MEScaleUtil_instanceValue


proc getInstance*(t: typedesc[ImageJ2MEScaleUtil]): ImageJ2MEScaleUtil {.discardable.} =
        return ImageJ2MEScaleUtil.instance

proc initImageJ2MEScaleUtil*(this: ImageJ2MEScaleUtil) =
        discard
        discard

proc newImageJ2MEScaleUtil*(): ImageJ2MEScaleUtil =
    result = ImageJ2MEScaleUtil()
    initImageJ2MEScaleUtil(result)

method scaleArray*(this: ImageJ2MEScaleUtil, images: JArray[Image], width: int32, height: int32): JArray[Image] {.base, discardable.} =
        let scaledImages: JArray[Image] = newJArray[Image](images.length, default(Image))
        block:
            var index: int32 = images.length
            while jPreDecrement(index) >= 0:
                scaledImages[index] = this.scale(images[index], width, height)
        return scaledImages

method scale*(this: ImageJ2MEScaleUtil, image: Image, width: int32, height: int32): Image {.base, discardable.} =
        let scaledImage: Image = ImageCopyUtil.getInstance().createImageWH(image, width, height, true)
        return scaledImage

