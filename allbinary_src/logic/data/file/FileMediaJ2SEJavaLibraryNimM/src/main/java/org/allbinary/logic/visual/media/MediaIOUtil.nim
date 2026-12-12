# Generated Code Do Not Modify
# package org.allbinary.logic.visual.media

{.warning[UnusedImport]: off.}
import allbinary_java

type
    MediaIOUtil* = ref object of JObject

proc newMediaIOUtil*(): MediaIOUtil
proc getInstance*(t: typedesc[MediaIOUtil]): MediaIOUtil {.discardable.}
method getReaderFormatNames*(this: MediaIOUtil): JArray[string] {.base, discardable.}
method getWriterFormatNames*(this: MediaIOUtil): JArray[string] {.base, discardable.}


var MediaIOUtil_instanceValue: MediaIOUtil
var MediaIOUtil_instanceSet = false
var MediaIOUtil_instanceFailed = false
proc instance*(t: typedesc[MediaIOUtil]): MediaIOUtil =
    if not MediaIOUtil_instanceSet:
        MediaIOUtil_instanceSet = true
        try:
            MediaIOUtil_instanceValue = newMediaIOUtil()
        except JException:
            MediaIOUtil_instanceFailed = true
            raise
    elif MediaIOUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class MediaIOUtil")
    MediaIOUtil_instanceValue


proc initMediaIOUtil*(this: MediaIOUtil) =
    discard

proc newMediaIOUtil*(): MediaIOUtil =
    result = jnewNamed(MediaIOUtil(), "org.allbinary.logic.visual.media.MediaIOUtil")
    initMediaIOUtil(result)

proc getInstance*(t: typedesc[MediaIOUtil]): MediaIOUtil {.discardable.} =
        return MediaIOUtil.instance

method getReaderFormatNames*(this: MediaIOUtil): JArray[string] {.base, discardable.} =
        return ImageIO.getReaderFormatNames()

method getWriterFormatNames*(this: MediaIOUtil): JArray[string] {.base, discardable.} =
        return ImageIO.getWriterFormatNames()

when defined(jStaticCheck):
    proc jStaticCheckMediaIOUtil() {.used.} =
        discard MediaIOUtil.getInstance()
        discard MediaIOUtil.instance


when defined(jClinits):
    proc jclinitMediaIOUtil*() =
        discard MediaIOUtil.instance


