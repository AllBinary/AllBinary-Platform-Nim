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
# package org.allbinary.logic.communication.http.file.upload.media

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import java/util/Set as SetModule
export SetModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule

type
    UploadMediaSingleton* = ref object of JObject
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        readerFileTypesHashMap*: HashMap
        writerFileTypesHashMap*: HashMap

proc newUploadMediaSingleton*(): UploadMediaSingleton
proc initUploadMediaSingleton*(this: UploadMediaSingleton)
proc getInstance*(t: typedesc[UploadMediaSingleton]): UploadMediaSingleton {.discardable.}
method isReaderSupported*(this: UploadMediaSingleton, mediaFileType: string): bool {.base, discardable.}
method isWriterSupported*(this: UploadMediaSingleton, mediaFileType: string): bool {.base, discardable.}
method isSupported*(this: UploadMediaSingleton, mediaFileType: string): bool {.base, discardable.}
method isMedia*(this: UploadMediaSingleton, mediaFileType: string, aMediaType: string): bool {.base, discardable.}
method isReaderMedia*(this: UploadMediaSingleton, mediaFileType: string, aMediaType: string): bool {.base, discardable.}
method isWriterMedia*(this: UploadMediaSingleton, mediaFileType: string, aMediaType: string): bool {.base, discardable.}
method isMedia*(this: UploadMediaSingleton, mediaFileType: string, aMediaType: string, hashMap: HashMap): bool {.base, discardable.}

import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/visual/media/MediaData as MediaDataModule
export MediaDataModule
import org/allbinary/logic/visual/media/MediaIOUtil as MediaIOUtilModule
export MediaIOUtilModule
import org/allbinary/logic/visual/media/MediaTypeData as MediaTypeDataModule
export MediaTypeDataModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule

var UploadMediaSingleton_uploadMediaValue: UploadMediaSingleton
var UploadMediaSingleton_uploadMediaSet = false
var UploadMediaSingleton_uploadMediaFailed = false
proc uploadMedia*(t: typedesc[UploadMediaSingleton]): UploadMediaSingleton =
    if not UploadMediaSingleton_uploadMediaSet:
        UploadMediaSingleton_uploadMediaSet = true
        try:
            UploadMediaSingleton_uploadMediaValue = nil
        except JException:
            UploadMediaSingleton_uploadMediaFailed = true
            raise
    elif UploadMediaSingleton_uploadMediaFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UploadMediaSingleton")
    UploadMediaSingleton_uploadMediaValue
proc `uploadMedia=`*(t: typedesc[UploadMediaSingleton], value: UploadMediaSingleton) =
    UploadMediaSingleton_uploadMediaSet = true
    UploadMediaSingleton_uploadMediaValue = value


# Java field initializers run after the base initializer
proc initFieldsUploadMediaSingleton(this: UploadMediaSingleton) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    
    
    discard

proc initUploadMediaSingleton*(this: UploadMediaSingleton) =
        this.initFieldsUploadMediaSingleton()
        this.readerFileTypesHashMap = StdUtil.getInstance().createHashMap()
        this.writerFileTypesHashMap = StdUtil.getInstance().createHashMap()
        let hashMap: HashMap = MediaData.toHashMap()
        let set: Set = hashMap.keySet()
        let mediaDataNameArray: JArray[JObject] = set.toArray()
        let size: int32 = mediaDataNameArray.length
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var mediaDataName: string = jCastString(mediaDataNameArray[index])
                var mediaData: MediaData = MediaData(JObject(hashMap.get(mediaDataName)))
                this.readerFileTypesHashMap.put(mediaData.getName(), mediaData.getType())
        var mediaIOUtil: MediaIOUtil = MediaIOUtil.getInstance()
        let RESIZABLE_MEDIA: string = MediaTypeData.getInstance().RESIZABLE_MEDIA
        var readerFileTypes: JArray[string] = mediaIOUtil.getReaderFormatNames()
        block:
            var index: int32 = 0
            while index < readerFileTypes.length:
                defer: index = index +% 1
                this.readerFileTypesHashMap.put(readerFileTypes[index], RESIZABLE_MEDIA)
        var writerFileTypes: JArray[string] = mediaIOUtil.getWriterFormatNames()
        block:
            var index: int32 = 0
            while index < writerFileTypes.length:
                defer: index = index +% 1
                this.writerFileTypesHashMap.put(writerFileTypes[index], RESIZABLE_MEDIA)
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST):
            var stringBuffer: StringMaker = newStringMaker()
            stringBuffer.append("Supported Media Readers: ")
            stringBuffer.append(this.readerFileTypesHashMap.toString())
            stringBuffer.append(" Writers: ")
            stringBuffer.append(this.writerFileTypesHashMap.toString())
            this.logUtil.putF(stringBuffer.toString(), this, this.commonStrings.CONSTRUCTOR)

proc newUploadMediaSingleton*(): UploadMediaSingleton =
    result = jnewNamed(UploadMediaSingleton(), "org.allbinary.logic.communication.http.file.upload.media.UploadMediaSingleton")
    initUploadMediaSingleton(result)

proc getInstance*(t: typedesc[UploadMediaSingleton]): UploadMediaSingleton {.discardable.} =
        if (jIsNil(UploadMediaSingleton.uploadMedia)):
            UploadMediaSingleton.uploadMedia = newUploadMediaSingleton()
        return UploadMediaSingleton.uploadMedia

method isReaderSupported*(this: UploadMediaSingleton, mediaFileType: string): bool {.base, discardable.} =
        return this.readerFileTypesHashMap.containsKey(mediaFileType)

method isWriterSupported*(this: UploadMediaSingleton, mediaFileType: string): bool {.base, discardable.} =
        return this.readerFileTypesHashMap.containsKey(mediaFileType)

method isSupported*(this: UploadMediaSingleton, mediaFileType: string): bool {.base, discardable.} =
        return this.isReaderSupported(mediaFileType) and this.isWriterSupported(mediaFileType)

method isMedia*(this: UploadMediaSingleton, mediaFileType: string, aMediaType: string): bool {.base, discardable.} =
        return this.isReaderMedia(mediaFileType, aMediaType) and this.isWriterMedia(mediaFileType, aMediaType)

method isReaderMedia*(this: UploadMediaSingleton, mediaFileType: string, aMediaType: string): bool {.base, discardable.} =
        return this.isMedia(mediaFileType, aMediaType, this.readerFileTypesHashMap)

method isWriterMedia*(this: UploadMediaSingleton, mediaFileType: string, aMediaType: string): bool {.base, discardable.} =
        return this.isMedia(mediaFileType, aMediaType, this.writerFileTypesHashMap)

method isMedia*(this: UploadMediaSingleton, mediaFileType: string, aMediaType: string, hashMap: HashMap): bool {.base, discardable.} =
        if hashMap.containsKey(mediaFileType):
            var mediaType: string = jCastString(hashMap.get(mediaFileType))
            if jCompareTo(mediaType, aMediaType) == 0:
                return true
            else:
                return false
        else:
            return false

when defined(jStaticCheck):
    proc jStaticCheckUploadMediaSingleton() {.used.} =
        discard UploadMediaSingleton.getInstance()
        discard UploadMediaSingleton.uploadMedia


when defined(jClinits):
    proc jclinitUploadMediaSingleton*() =
        discard UploadMediaSingleton.uploadMedia


