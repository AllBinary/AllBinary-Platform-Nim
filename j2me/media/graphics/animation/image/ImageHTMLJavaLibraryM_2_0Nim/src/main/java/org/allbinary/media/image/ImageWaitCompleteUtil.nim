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
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/time/TimeDelayHelper as TimeDelayHelperModule
export TimeDelayHelperModule
import org/allbinary/media/image/ImageCompleteUtil as ImageCompleteUtilModule
export ImageCompleteUtilModule

type
    ImageWaitCompleteUtil* = ref object of ImageCompleteUtil
        logUtil*: LogUtil
        timeDelayHelperOfImageWaitCompleteUtil*: TimeDelayHelper
        allTimeDelayHelperOfImageWaitCompleteUtil*: TimeDelayHelper

proc newImageWaitCompleteUtil*(): ImageWaitCompleteUtil
proc initImageWaitCompleteUtil*(this: ImageWaitCompleteUtil)
method waitForImage*(this: ImageWaitCompleteUtil, image: JQ_javax_microedition_lcdui_ImageModule.Image, name: string)
method handleTimeout*(this: ImageWaitCompleteUtil, name: string)
method waitForATime*(this: ImageWaitCompleteUtil, image: JQ_javax_microedition_lcdui_ImageModule.Image, name: string, timeDelayHelper: TimeDelayHelper)
method waitForAll*(this: ImageWaitCompleteUtil)

import org/allbinary/image/GameFeatureImageCacheFactory as GameFeatureImageCacheFactoryModule
export GameFeatureImageCacheFactoryModule
import org/allbinary/logic/communication/log/PreLogUtil as PreLogUtilModule
export PreLogUtilModule
import org/allbinary/util/ABHashtable as ABHashtableModule
export ABHashtableModule
import org/allbinary/util/HashtableUtil as HashtableUtilModule
export HashtableUtilModule
import org/microemu/device/playn/PlaynImage as PlaynImageModule
export PlaynImageModule
import playn/core/CoreImage as CoreImageModule
export CoreImageModule


# Java field initializers run after the base initializer
proc initFieldsImageWaitCompleteUtil(this: ImageWaitCompleteUtil) =
    this.logUtil = LogUtil.getInstance()
    this.timeDelayHelperOfImageWaitCompleteUtil = newTimeDelayHelper(18000)
    this.allTimeDelayHelperOfImageWaitCompleteUtil = newTimeDelayHelper(120000)
    discard

proc initImageWaitCompleteUtil*(this: ImageWaitCompleteUtil) =
        initImageCompleteUtil(this)
        this.initFieldsImageWaitCompleteUtil()
        discard

proc newImageWaitCompleteUtil*(): ImageWaitCompleteUtil =
    result = jnewNamed(ImageWaitCompleteUtil(), "org.allbinary.media.image.ImageWaitCompleteUtil")
    initImageWaitCompleteUtil(result)

method waitForImage*(this: ImageWaitCompleteUtil, image: JQ_javax_microedition_lcdui_ImageModule.Image, name: string) =
        this.timeDelayHelperOfImageWaitCompleteUtil.setStartTimeTNT()
        this.waitForATime(image, name, this.timeDelayHelperOfImageWaitCompleteUtil)

method handleTimeout*(this: ImageWaitCompleteUtil, name: string) =
        if this.timeDelayHelperOfImageWaitCompleteUtil.isTimeTNT():
            raise newJException("Exception", jstr("isReady: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: ") & jstr(name))

method waitForATime*(this: ImageWaitCompleteUtil, image: JQ_javax_microedition_lcdui_ImageModule.Image, name: string, timeDelayHelper: TimeDelayHelper) =
        let playnImage: PlaynImage = PlaynImage(JObject(image))
        let playnCoreImage: CoreImage = CoreImage(JObject(playnImage.getImage()))
        while (not playnCoreImage.isReady()) or playnCoreImage.width() + playnCoreImage.height() <= 0:
            if timeDelayHelper.isTimeTNT():
                raise newJException("Exception", jstr("waitFor: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: ") & jstr(name))
        if (not image.isReady()):
            image.init(image.getImage())

method waitForAll*(this: ImageWaitCompleteUtil) =
        this.allTimeDelayHelperOfImageWaitCompleteUtil.setStartTimeTNT()
        let hashtable: ABHashtable = GameFeatureImageCacheFactory.getInstance().getHashtableP()
        let objectArray: JArray[JObject] = HashtableUtil.getInstance().getKeysAsArray(hashtable)
        let size: int32 = objectArray.length
        PreLogUtil.put(jstr("Image Total: ") & jstr(size), this, "waitForAll")
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                this.waitForATime(JQ_javax_microedition_lcdui_ImageModule.Image(JObject(hashtable.get(objectArray[index]))), jCastString(objectArray[index]), this.allTimeDelayHelperOfImageWaitCompleteUtil)

when declared(newImageWaitCompleteUtilHook0):
    newImageWaitCompleteUtilHook0 = proc (): ImageCompleteUtil = newImageWaitCompleteUtil()

