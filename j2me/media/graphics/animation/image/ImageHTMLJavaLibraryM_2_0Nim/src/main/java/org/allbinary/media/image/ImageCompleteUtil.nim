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
# package org.allbinary.media.image

{.warning[UnusedImport]: off.}
import allbinary_java
import javax/microedition/lcdui/Image as JQ_javax_microedition_lcdui_ImageModule
export JQ_javax_microedition_lcdui_ImageModule
import org/allbinary/time/TimeDelayHelper as TimeDelayHelperModule
export TimeDelayHelperModule

type
    ImageCompleteUtil* = ref object of JObject
        ISREADY*: string
        COMPLETE*: string

proc newImageCompleteUtil*(): ImageCompleteUtil
proc getInstance*(t: typedesc[ImageCompleteUtil]): ImageCompleteUtil {.discardable.}
method waitForImage*(this: ImageCompleteUtil, image: JQ_javax_microedition_lcdui_ImageModule.Image, name: string) {.base.}
method isReady*(this: ImageCompleteUtil, image: JQ_javax_microedition_lcdui_ImageModule.Image, name: string, timeDelayHelper: TimeDelayHelper): bool {.base, discardable.}
method handleTimeout*(this: ImageCompleteUtil, name: string) {.base.}
method waitForAll*(this: ImageCompleteUtil) {.base.}

import org/allbinary/logic/communication/log/PreLogUtil as PreLogUtilModule
export PreLogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/microemu/device/playn/PlaynImage as PlaynImageModule
export PlaynImageModule
import playn/core/CoreImage as CoreImageModule
export CoreImageModule

var ImageCompleteUtil_instanceValue: ImageCompleteUtil
var ImageCompleteUtil_instanceSet = false
var ImageCompleteUtil_instanceFailed = false
proc instance*(t: typedesc[ImageCompleteUtil]): ImageCompleteUtil =
    if not ImageCompleteUtil_instanceSet:
        ImageCompleteUtil_instanceSet = true
        try:
            ImageCompleteUtil_instanceValue = newImageCompleteUtil()
        except JException:
            ImageCompleteUtil_instanceFailed = true
            raise
    elif ImageCompleteUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ImageCompleteUtil")
    ImageCompleteUtil_instanceValue


# Java field initializers run after the base initializer
proc initFieldsImageCompleteUtil(this: ImageCompleteUtil) =
    this.ISREADY = "isReady"
    this.COMPLETE = "Image loading complete for: "
    discard

proc initImageCompleteUtil*(this: ImageCompleteUtil) =
    this.initFieldsImageCompleteUtil()

proc newImageCompleteUtil*(): ImageCompleteUtil =
    result = jnewNamed(ImageCompleteUtil(), "org.allbinary.media.image.ImageCompleteUtil")
    initImageCompleteUtil(result)

proc getInstance*(t: typedesc[ImageCompleteUtil]): ImageCompleteUtil {.discardable.} =
        return ImageCompleteUtil.instance

method waitForImage*(this: ImageCompleteUtil, image: JQ_javax_microedition_lcdui_ImageModule.Image, name: string) {.base.} =
        discard

method isReady*(this: ImageCompleteUtil, image: JQ_javax_microedition_lcdui_ImageModule.Image, name: string, timeDelayHelper: TimeDelayHelper): bool {.base, discardable.} =
        let playnImage: PlaynImage = PlaynImage(JObject(image))
        let playnCoreImage: CoreImage = CoreImage(JObject(playnImage.getImage()))
        if (not playnCoreImage.isReady()) or playnCoreImage.width() + playnCoreImage.height() <= 0:
            this.handleTimeout(name)
            return false
        if (not image.isReady()):
            image.init(image.getImage())
            if (not image.isReady()):
                PreLogUtil.put(jstr("Waiting for Not Ready Image: ") & jstr(image.getName()), this, this.ISREADY)
        let commonStrings: CommonStrings = CommonStrings.getInstance()
        PreLogUtil.put(jstr(this.COMPLETE) & jstr(image.getName()), this, commonStrings.SUCCESS)
        return true

method handleTimeout*(this: ImageCompleteUtil, name: string) {.base.} =
        discard

method waitForAll*(this: ImageCompleteUtil) {.base.} =
        discard

when defined(jStaticCheck):
    proc jStaticCheckImageCompleteUtil() {.used.} =
        discard ImageCompleteUtil.getInstance()
        discard ImageCompleteUtil.instance


when defined(jClinits):
    proc jclinitImageCompleteUtil*() =
        discard ImageCompleteUtil.instance


