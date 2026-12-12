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
# package org.allbinary.logic.visual.media

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule

type
    MediaData* = ref object of JObject
        name*: string
        `type`*: string
        extension*: string

proc newMediaData*(a_Name: string): MediaData
proc initMediaData*(this: MediaData, a_Name: string)
method getName*(this: MediaData): string {.base, discardable.}
method getType*(this: MediaData): string {.base, discardable.}
method getExtension*(this: MediaData): string {.base, discardable.}
method isConvertableTo*(this: MediaData, mediaData: MediaData): bool {.base, discardable.}
method toString*(this: MediaData): string {.discardable.}
proc get*(t: typedesc[MediaData], a_Name: string): MediaData {.discardable.}
proc getDefault*(t: typedesc[MediaData]): MediaData {.discardable.}
proc toHashMap*(t: typedesc[MediaData]): HashMap {.discardable.}

import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/visual/media/MediaTypeData as MediaTypeDataModule
export MediaTypeDataModule
import org/allbinary/logic/visual/media/MediaDataFactory as MediaDataFactoryModule
export MediaDataFactoryModule

var MediaData_hashMapValue: HashMap
var MediaData_hashMapSet = false
var MediaData_hashMapFailed = false
proc hashMap*(t: typedesc[MediaData]): HashMap =
    if not MediaData_hashMapSet:
        MediaData_hashMapSet = true
        try:
            MediaData_hashMapValue = StdUtil.getInstance().createHashMap()
        except JException:
            MediaData_hashMapFailed = true
            raise
    elif MediaData_hashMapFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class MediaData")
    MediaData_hashMapValue
proc `hashMap=`*(t: typedesc[MediaData], value: HashMap) =
    MediaData_hashMapSet = true
    MediaData_hashMapValue = value


# Java field initializers run after the base initializer
proc initFieldsMediaData(this: MediaData) =
    
    
    
    discard

proc initMediaData*(this: MediaData, a_Name: string) =
        this.initFieldsMediaData()
        this.name = a_Name
        this.extension = jstr(".") & jstr(this.name)
        this.`type` = MediaTypeData.getInstance().NOT_RESIZABLE_MEDIA
        MediaData.hashMap.put(a_Name, this)

proc newMediaData*(a_Name: string): MediaData =
    result = jnewNamed(MediaData(), "org.allbinary.logic.visual.media.MediaData")
    initMediaData(result, a_Name)

method getName*(this: MediaData): string {.base, discardable.} =
        return this.name

method getType*(this: MediaData): string {.base, discardable.} =
        return this.`type`

method getExtension*(this: MediaData): string {.base, discardable.} =
        return this.extension

method isConvertableTo*(this: MediaData, mediaData: MediaData): bool {.base, discardable.} =
        if (jSame(this, MediaDataFactory.getInstance().GIF)) and (jSame(mediaData, MediaDataFactory.getInstance().JPG)):
            return true
        return false

method toString*(this: MediaData): string {.discardable.} =
        return this.getName()

proc get*(t: typedesc[MediaData], a_Name: string): MediaData {.discardable.} =
        var mediaData: MediaData = MediaData(JObject(MediaData.hashMap.get(a_Name)))
        if (not jIsNil(mediaData)):
            return mediaData
        else:
            raise newJException("Exception", "No Such MediaData")

proc getDefault*(t: typedesc[MediaData]): MediaData {.discardable.} =
        return MediaDataFactory.getInstance().JPG

proc toHashMap*(t: typedesc[MediaData]): HashMap {.discardable.} =
        return MediaData.hashMap

when defined(jStaticCheck):
    proc jStaticCheckMediaData() {.used.} =
        discard MediaData.get(default(string))
        discard MediaData.getDefault()
        discard MediaData.toHashMap()
        discard MediaData.hashMap


when defined(jClinits):
    proc jclinitMediaData*() =
        discard MediaData.hashMap


