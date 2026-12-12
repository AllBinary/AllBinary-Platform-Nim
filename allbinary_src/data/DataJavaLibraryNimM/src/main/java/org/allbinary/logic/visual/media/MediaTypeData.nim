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

type
    MediaTypeData* = ref object of JObject
        RESIZABLE_MEDIA*: string
        NOT_RESIZABLE_MEDIA*: string

proc newMediaTypeData*(): MediaTypeData
proc initMediaTypeData*(this: MediaTypeData)
proc getInstance*(t: typedesc[MediaTypeData]): MediaTypeData {.discardable.}


var MediaTypeData_instanceValue: MediaTypeData
var MediaTypeData_instanceSet = false
var MediaTypeData_instanceFailed = false
proc instance*(t: typedesc[MediaTypeData]): MediaTypeData =
    if not MediaTypeData_instanceSet:
        MediaTypeData_instanceSet = true
        try:
            MediaTypeData_instanceValue = newMediaTypeData()
        except JException:
            MediaTypeData_instanceFailed = true
            raise
    elif MediaTypeData_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class MediaTypeData")
    MediaTypeData_instanceValue


# Java field initializers run after the base initializer
proc initFieldsMediaTypeData(this: MediaTypeData) =
    this.RESIZABLE_MEDIA = "RESIZABLE_MEDIA"
    this.NOT_RESIZABLE_MEDIA = "NOT_RESIZABLE_MEDIA"
    discard

proc getInstance*(t: typedesc[MediaTypeData]): MediaTypeData {.discardable.} =
        return MediaTypeData.instance

proc initMediaTypeData*(this: MediaTypeData) =
        this.initFieldsMediaTypeData()
        discard

proc newMediaTypeData*(): MediaTypeData =
    result = jnewNamed(MediaTypeData(), "org.allbinary.logic.visual.media.MediaTypeData")
    initMediaTypeData(result)

when defined(jStaticCheck):
    proc jStaticCheckMediaTypeData() {.used.} =
        discard MediaTypeData.getInstance()
        discard MediaTypeData.instance


when defined(jClinits):
    proc jclinitMediaTypeData*() =
        discard MediaTypeData.instance


