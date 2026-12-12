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
        timeDelayHelper*: TimeDelayHelper
        allTimeDelayHelper*: TimeDelayHelper

proc newImageCompleteUtil*(): ImageCompleteUtil
proc getInstance*(t: typedesc[ImageCompleteUtil]): ImageCompleteUtil {.discardable.}
method waitForImage*(this: ImageCompleteUtil, image: JQ_javax_microedition_lcdui_ImageModule.Image, name: string) {.base.}
method isReady*(this: ImageCompleteUtil, image: JQ_javax_microedition_lcdui_ImageModule.Image, name: string, timeDelayHelper: TimeDelayHelper): bool {.base, discardable.}
method waitForATime*(this: ImageCompleteUtil, image: JQ_javax_microedition_lcdui_ImageModule.Image, name: string, timeDelayHelper: TimeDelayHelper) {.base.}
method waitForAll*(this: ImageCompleteUtil) {.base.}

import org/allbinary/image/GameFeatureImageCacheFactory as GameFeatureImageCacheFactoryModule
export GameFeatureImageCacheFactoryModule
import org/allbinary/logic/communication/log/PreLogUtil as PreLogUtilModule
export PreLogUtilModule
import org/allbinary/util/HashtableUtil as HashtableUtilModule
export HashtableUtilModule
import org/microemu/device/playn/PlaynImage as PlaynImageModule
export PlaynImageModule
import org/allbinary/media/image/Hashtable as HashtableModule
export HashtableModule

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
    this.timeDelayHelper = newTimeDelayHelper(18000)
    this.allTimeDelayHelper = newTimeDelayHelper(120000)
    discard

proc initImageCompleteUtil*(this: ImageCompleteUtil) =
    this.initFieldsImageCompleteUtil()

proc newImageCompleteUtil*(): ImageCompleteUtil =
    result = jnewNamed(ImageCompleteUtil(), "org.allbinary.media.image.ImageCompleteUtil")
    initImageCompleteUtil(result)

proc getInstance*(t: typedesc[ImageCompleteUtil]): ImageCompleteUtil {.discardable.} =
        return ImageCompleteUtil.instance

method waitForImage*(this: ImageCompleteUtil, image: JQ_javax_microedition_lcdui_ImageModule.Image, name: string) {.base.} =
        this.timeDelayHelper.setStartTime()
        this.waitForATime(image, name, this.timeDelayHelper)

method isReady*(this: ImageCompleteUtil, image: JQ_javax_microedition_lcdui_ImageModule.Image, name: string, timeDelayHelper: TimeDelayHelper): bool {.base, discardable.} =
        var playnImage: PlaynImage = PlaynImage(JObject(image))
        if (not playnImage.getImage().isReady()) and playnImage.getImage().width() + playnImage.getImage().height() == 0:
            if timeDelayHelper.isTime():
                raise newJException("Exception", jstr("isReady: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: ") & jstr(name))
            return false
        return true

method waitForATime*(this: ImageCompleteUtil, image: JQ_javax_microedition_lcdui_ImageModule.Image, name: string, timeDelayHelper: TimeDelayHelper) {.base.} =
        var playnImage: PlaynImage = PlaynImage(JObject(image))
        while (not playnImage.getImage().isReady()) and playnImage.getImage().width() + playnImage.getImage().height() == 0:
            if timeDelayHelper.isTime():
                raise newJException("Exception", jstr("waitFor: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: ") & jstr(name))

method waitForAll*(this: ImageCompleteUtil) {.base.} =
        this.allTimeDelayHelper.setStartTime()
        var hashtable: Hashtable = GameFeatureImageCacheFactory.getInstance().getHashtable()
        var objectArray: JArray[JObject] = HashtableUtil.getInstance().getKeysAsArray(hashtable)
        var size: int32 = objectArray.length
        PreLogUtil.put(jstr("Total: ") & jstr(size), this, "waitForAll")
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                this.waitForATime(JQ_javax_microedition_lcdui_ImageModule.Image(JObject(hashtable.get(objectArray[index]))), jCastString(objectArray[index]), this.allTimeDelayHelper)

when defined(jStaticCheck):
    proc jStaticCheckImageCompleteUtil() {.used.} =
        discard ImageCompleteUtil.getInstance()
        discard ImageCompleteUtil.instance


when defined(jClinits):
    proc jclinitImageCompleteUtil*() =
        discard ImageCompleteUtil.instance


