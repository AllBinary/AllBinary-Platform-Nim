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
import javax/microedition/lcdui/Image as JQ_javax_microedition_lcdui_ImageModule
export JQ_javax_microedition_lcdui_ImageModule
import playn/core/Callback as CallbackModule
export CallbackModule
import playn/core/CoreImage as CoreImageModule
export CoreImageModule
import org/allbinary/media/image/ImageModifierUtil as ImageModifierUtilModule
export ImageModifierUtilModule
import org/allbinary/media/image/ImageModifierUtil as ImageModifierUtilModule

type
    ImageCopyCallback* = ref object of Callback
        jouter*: ImageModifierUtil
        imageModifierUtil*: ImageModifierUtil
        imageArray*: JArray[JQ_javax_microedition_lcdui_ImageModule.Image]
        index*: int32
        image*: JQ_javax_microedition_lcdui_ImageModule.Image
        image3*: CoreImage

proc newImageCopyCallback*(jouter: ImageModifierUtil, imageModifierUtil: ImageModifierUtil, imageArray: JArray[JQ_javax_microedition_lcdui_ImageModule.Image], index: int32, image: JQ_javax_microedition_lcdui_ImageModule.Image, image3: CoreImage): ImageCopyCallback
proc initImageCopyCallback*(this: ImageCopyCallback, jouter: ImageModifierUtil, imageModifierUtil: ImageModifierUtil, imageArray: JArray[JQ_javax_microedition_lcdui_ImageModule.Image], index: int32, image: JQ_javax_microedition_lcdui_ImageModule.Image, image3: CoreImage)
method onSuccess*(this: ImageCopyCallback, resource: JObject)
method onFailure*(this: ImageCopyCallback, e: JException)

import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/microemu/device/ResourceCallbackStrings as ResourceCallbackStringsModule
export ResourceCallbackStringsModule
import org/allbinary/media/image/ImageModifierUtil as ImageModifierUtilOuterModule


# Java field initializers run after the base initializer
proc initFieldsImageCopyCallback(this: ImageCopyCallback) =
    
    
    
    
    
    discard

proc initImageCopyCallback*(this: ImageCopyCallback, jouter: ImageModifierUtil, imageModifierUtil: ImageModifierUtil, imageArray: JArray[JQ_javax_microedition_lcdui_ImageModule.Image], index: int32, image: JQ_javax_microedition_lcdui_ImageModule.Image, image3: CoreImage) =
        this.jouter = jouter
        this.initFieldsImageCopyCallback()
        this.imageModifierUtil = imageModifierUtil
        this.imageArray = imageArray
        this.index = index
        this.image = image
        this.image3 = image3

proc newImageCopyCallback*(jouter: ImageModifierUtil, imageModifierUtil: ImageModifierUtil, imageArray: JArray[JQ_javax_microedition_lcdui_ImageModule.Image], index: int32, image: JQ_javax_microedition_lcdui_ImageModule.Image, image3: CoreImage): ImageCopyCallback =
    result = jnewNamed(ImageCopyCallback(), "org.allbinary.media.image.ImageCopyCallback")
    initImageCopyCallback(result, jouter, imageModifierUtil, imageArray, index, image, image3)

method onSuccess*(this: ImageCopyCallback, resource: JObject) =
        let logUtil: LogUtil = LogUtil.getInstance()
        let resourceCallbackStrings: ResourceCallbackStrings = this.imageModifierUtil.resourceCallbackStrings
        logUtil.putF(jstr(resourceCallbackStrings.DONE) & jstr(this.image.getName()), this, resourceCallbackStrings.HANDLE_IMAGE)
        this.imageModifierUtil.copy(this.imageArray, this.index, this.image, this.image3)

method onFailure*(this: ImageCopyCallback, e: JException) =
        let logUtil: LogUtil = LogUtil.getInstance()
        let resourceCallbackStrings: ResourceCallbackStrings = this.imageModifierUtil.resourceCallbackStrings
        logUtil.put(newStringMaker().append(this.imageModifierUtil.commonStrings.EXCEPTION_LABEL).append(resourceCallbackStrings.ERROR).append(this.image.getName()).toString(), this, resourceCallbackStrings.HANDLE_IMAGE, e)

