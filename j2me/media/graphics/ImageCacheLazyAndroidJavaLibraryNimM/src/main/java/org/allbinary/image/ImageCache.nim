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
# package org.allbinary.image

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Integer as IntegerModule
export IntegerModule
import java/lang/Thread as ThreadModule
export ThreadModule
import java/io/InputStream as InputStreamModule
export InputStreamModule
import javax/microedition/lcdui/Image as JQ_javax_microedition_lcdui_ImageModule
export JQ_javax_microedition_lcdui_ImageModule
import org/allbinary/TsUtil as TsUtilModule
export TsUtilModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/ABSystemWrapper as ABSystemWrapperModule
export ABSystemWrapperModule
import org/allbinary/image/ImageCacheBase as ImageCacheBaseModule
export ImageCacheBaseModule

type
    ImageCache* = ref object of ImageCacheBase
        logUtilOfImageCache*: LogUtil
        commonStrings*: CommonStrings
        systemWrapper*: ABSystemWrapper
        tsUtil*: TsUtil

proc newImageCache*(): ImageCache
proc initImageCache*(this: ImageCache)
method get*(this: ImageCache, caller: string, width: int32, height: int32): JQ_javax_microedition_lcdui_ImageModule.Image {.discardable.}
method get*(this: ImageCache, key: JObject): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.}
method getIndex*(this: ImageCache, key: JObject): int32 {.base, discardable.}
method createImage*(this: ImageCache, key: JObject, inputStream: InputStream): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.}
method isLazy*(this: ImageCache): bool {.base, discardable.}

import javax/microedition/lcdui/NullImage as NullImageModule
export NullImageModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/data/resource/ResourceUtil as ResourceUtilModule
export ResourceUtilModule
import org/allbinary/game/gd/resource/GDResources as GDResourcesModule
export GDResourcesModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/system/Memory as MemoryModule
export MemoryModule

var ImageCache_NULL_IMAGE_CACHEValue: ImageCache
var ImageCache_NULL_IMAGE_CACHESet = false
var ImageCache_NULL_IMAGE_CACHEFailed = false
proc NULL_IMAGE_CACHE*(t: typedesc[ImageCache]): ImageCache =
    if not ImageCache_NULL_IMAGE_CACHESet:
        ImageCache_NULL_IMAGE_CACHESet = true
        try:
            ImageCache_NULL_IMAGE_CACHEValue = newImageCache()
        except JException:
            ImageCache_NULL_IMAGE_CACHEFailed = true
            raise
    elif ImageCache_NULL_IMAGE_CACHEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ImageCache")
    ImageCache_NULL_IMAGE_CACHEValue


# Java field initializers run after the base initializer
proc initFieldsImageCache(this: ImageCache) =
    this.logUtilOfImageCache = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    this.systemWrapper = ABSystemWrapper.getInstance()
    this.tsUtil = TsUtil.getInstance()
    discard

proc initImageCache*(this: ImageCache) =
        initImageCacheBase(this)
        this.initFieldsImageCache()
        discard

proc newImageCache*(): ImageCache =
    result = jnewNamed(ImageCache(), "org.allbinary.image.ImageCache")
    initImageCache(result)

method get*(this: ImageCache, caller: string, width: int32, height: int32): JQ_javax_microedition_lcdui_ImageModule.Image {.discardable.} =
        var foundIndex: int32 = this.getIndexWH(width, height)
        var image: JQ_javax_microedition_lcdui_ImageModule.Image = this.getFromAvailable(foundIndex, width, height)
        if (jSame(image, NullImage.NULL_IMAGEStatic)):
            this.volume = this.volume + (width *% height)
            if this.volume > 32000:
                this.tsUtil.gc()
                this.volume = 0
            image = this.createImage(caller, width, height)
            if foundIndex == -1:
                foundIndex = this.nextIndex
                this.widths[this.nextIndex] = width
                this.heights[this.nextIndex] = height
                this.nextIndex = this.nextIndex +% 1
            this.listOfList[foundIndex].add(image)
        return image

method get*(this: ImageCache, key: JObject): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.} =
        let resourceUtil: ResourceUtil = ResourceUtil.getInstance()
        let resourceId: int32 = jUnboxInteger(resourceUtil.getResourceId(jCastString(key)))
        var image: JQ_javax_microedition_lcdui_ImageModule.Image = this.getImage(resourceId)
        if (jSame(image, NullImage.NULL_IMAGEStatic)):
            let inputStream: InputStream = nil
            try:
                this.logUtilOfImageCache.putF(Memory.getInfo(), this, this.commonStrings.GET)
                image = this.createImage(key, inputStream)
            except CatchableError as jcaught:
                let e = jToException(jcaught)
                this.logUtilOfImageCache.put("Exception: Trying Again After GC", this, this.commonStrings.GET, e)
                this.logUtilOfImageCache.putF(newStringMaker().append("InputStream: ").append(inputStream.toString()).toString(), this, this.commonStrings.GET)
                this.tsUtil.gc()
                this.tsUtil.gc()
                this.logUtilOfImageCache.putF(Memory.getInfo(), this, this.commonStrings.GET)
                JThread.sleep(100)
                image = this.createImage(key, inputStream)
            this.hashtable.put(resourceId, image)
        return image

method getIndex*(this: ImageCache, key: JObject): int32 {.base, discardable.} =
        let gdResources: GDResources = GDResources.getInstance()
        let resourceStringArray: JArray[string] = gdResources.resourceStringArray
        let size: int32 = resourceStringArray.length
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                if resourceStringArray[index] == key:
                    return index
        this.logUtilOfImageCache.putF(newStringMaker().append("unable to find key: ").append(StringUtil.getInstance().toString(key)).toString(), this, this.commonStrings.RUN)
        raise newJException("RuntimeException", "")

method createImage*(this: ImageCache, key: JObject, inputStream: InputStream): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.} =
        return JQ_javax_microedition_lcdui_ImageModule.Image.createImageLater(jCastString(key), -1, -1)

method isLazy*(this: ImageCache): bool {.base, discardable.} =
        raise newJException("RuntimeException", "")

when defined(jStaticCheck):
    proc jStaticCheckImageCache() {.used.} =
        discard ImageCache.NULL_IMAGE_CACHE


when defined(jClinits):
    proc jclinitImageCache*() =
        discard ImageCache.NULL_IMAGE_CACHE


when declared(newImageCacheHook0):
    newImageCacheHook0 = proc (): ImageCacheBase = newImageCache()

