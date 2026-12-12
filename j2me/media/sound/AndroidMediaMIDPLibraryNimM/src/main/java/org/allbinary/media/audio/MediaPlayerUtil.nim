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
# package org.allbinary.media.audio

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Thread as ThreadModule
export ThreadModule
import android/media/MediaPlayer as MediaPlayerModule
export MediaPlayerModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule

type
    MediaPlayerUtil* = ref object of JObject
        logUtil*: LogUtil

proc newMediaPlayerUtil*(): MediaPlayerUtil
proc getInstance*(t: typedesc[MediaPlayerUtil]): MediaPlayerUtil {.discardable.}
method waitForMediaPlayer*(this: MediaPlayerUtil, mediaPlayer: MediaPlayer) {.base.}


var MediaPlayerUtil_instanceValue: MediaPlayerUtil
var MediaPlayerUtil_instanceSet = false
var MediaPlayerUtil_instanceFailed = false
proc instance*(t: typedesc[MediaPlayerUtil]): MediaPlayerUtil =
    if not MediaPlayerUtil_instanceSet:
        MediaPlayerUtil_instanceSet = true
        try:
            MediaPlayerUtil_instanceValue = newMediaPlayerUtil()
        except JException:
            MediaPlayerUtil_instanceFailed = true
            raise
    elif MediaPlayerUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class MediaPlayerUtil")
    MediaPlayerUtil_instanceValue


# Java field initializers run after the base initializer
proc initFieldsMediaPlayerUtil(this: MediaPlayerUtil) =
    this.logUtil = LogUtil.getInstance()
    discard

proc initMediaPlayerUtil*(this: MediaPlayerUtil) =
    this.initFieldsMediaPlayerUtil()

proc newMediaPlayerUtil*(): MediaPlayerUtil =
    result = jnewNamed(MediaPlayerUtil(), "org.allbinary.media.audio.MediaPlayerUtil")
    initMediaPlayerUtil(result)

proc getInstance*(t: typedesc[MediaPlayerUtil]): MediaPlayerUtil {.discardable.} =
        return MediaPlayerUtil.instance

method waitForMediaPlayer*(this: MediaPlayerUtil, mediaPlayer: MediaPlayer) {.base.} =
        let MESSAGE: string = "Not Stopped Waiting"
        let METHOD_NAME: string = "wait"
        var index: int32 = 0
        while mediaPlayer.isPlaying() and index < 50:
            this.logUtil.putF(MESSAGE, this, METHOD_NAME)
            JThread.sleep(100)
            index = index +% 1

when defined(jStaticCheck):
    proc jStaticCheckMediaPlayerUtil() {.used.} =
        discard MediaPlayerUtil.getInstance()
        discard MediaPlayerUtil.instance


when defined(jClinits):
    proc jclinitMediaPlayerUtil*() =
        discard MediaPlayerUtil.instance


