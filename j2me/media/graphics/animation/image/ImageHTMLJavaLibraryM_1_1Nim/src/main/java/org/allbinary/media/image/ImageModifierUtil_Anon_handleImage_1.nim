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
import playn/core/util/Callback as CallbackModule
export CallbackModule
import org/allbinary/media/image/ImageModifierUtil as ImageModifierUtilModule
export ImageModifierUtilModule

type
    ImageModifierUtil_Anon_handleImage_1* = ref object of Callback
        image*: JQ_javax_microedition_lcdui_ImageModule.Image
        imageArray*: JArray[JQ_javax_microedition_lcdui_ImageModule.Image]
        index*: int32
        image3*: Image
        jouter*: ImageModifierUtil

proc newImageModifierUtil_Anon_handleImage_1*(image: JQ_javax_microedition_lcdui_ImageModule.Image, imageArray: JArray[JQ_javax_microedition_lcdui_ImageModule.Image], index: int32, image3: Image, jouter: ImageModifierUtil): ImageModifierUtil_Anon_handleImage_1
proc initImageModifierUtil_Anon_handleImage_1*(this: ImageModifierUtil_Anon_handleImage_1, image: JQ_javax_microedition_lcdui_ImageModule.Image, imageArray: JArray[JQ_javax_microedition_lcdui_ImageModule.Image], index: int32, image3: Image, jouter: ImageModifierUtil)
method onSuccess*(this: ImageModifierUtil_Anon_handleImage_1, resource: JObject)
method onFailure*(this: ImageModifierUtil_Anon_handleImage_1, e: JException)

import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/media/image/ImageModifierUtil as ImageModifierUtilOuterModule


# Java field initializers run after the base initializer
proc initFieldsImageModifierUtil_Anon_handleImage_1(this: ImageModifierUtil_Anon_handleImage_1) =
    
    
    
    
    
    discard

proc initImageModifierUtil_Anon_handleImage_1*(this: ImageModifierUtil_Anon_handleImage_1, image: JQ_javax_microedition_lcdui_ImageModule.Image, imageArray: JArray[JQ_javax_microedition_lcdui_ImageModule.Image], index: int32, image3: Image, jouter: ImageModifierUtil) =
        when declared(initCallback): initCallback(this)
        this.initFieldsImageModifierUtil_Anon_handleImage_1()
        this.image = image
        this.imageArray = imageArray
        this.index = index
        this.image3 = image3
        this.jouter = jouter

proc newImageModifierUtil_Anon_handleImage_1*(image: JQ_javax_microedition_lcdui_ImageModule.Image, imageArray: JArray[JQ_javax_microedition_lcdui_ImageModule.Image], index: int32, image3: Image, jouter: ImageModifierUtil): ImageModifierUtil_Anon_handleImage_1 =
    result = jnewNamed(ImageModifierUtil_Anon_handleImage_1(), "org.allbinary.media.image.ImageModifierUtil_Anon_handleImage_1")
    initImageModifierUtil_Anon_handleImage_1(result, image, imageArray, index, image3, jouter)

method onSuccess*(this: ImageModifierUtil_Anon_handleImage_1, resource: JObject) =
        let logUtil: LogUtil = LogUtil.getInstance()
        logUtil.putF(jstr(this.jouter.resourceCallbackStrings.DONE) & jstr(this.image.getName()), this, this.jouter.resourceCallbackStrings.HANDLE_IMAGE)
        this.jouter.copy(this.imageArray, this.index, this.image, this.image3)

method onFailure*(this: ImageModifierUtil_Anon_handleImage_1, e: JException) =
        let logUtil: LogUtil = LogUtil.getInstance()
        logUtil.putF(newStringMaker().append(this.jouter.commonStrings.EXCEPTION_LABEL).append(this.jouter.resourceCallbackStrings.ERROR).append(this.image.getName()).toString(), this, this.jouter.resourceCallbackStrings.HANDLE_IMAGE)

when declared(newImageModifierUtil_Anon_handleImage_1Hook5):
    newImageModifierUtil_Anon_handleImage_1Hook5 = proc (image: JQ_javax_microedition_lcdui_ImageModule.Image, imageArray: JArray[JQ_javax_microedition_lcdui_ImageModule.Image], index: int32, image3: Image, jouter: ImageModifierUtil): Callback = newImageModifierUtil_Anon_handleImage_1(image, imageArray, index, image3, jouter)

