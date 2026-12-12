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
import javax/microedition/media/PlayerListener as PlayerListenerModule
export PlayerListenerModule
import android/media/MediaPlayer as MediaPlayerModule
export MediaPlayerModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/media/audio/BasicPlayer as BasicPlayerModule
export BasicPlayerModule

type
    AndroidMediaPlayerWrapper* = ref object of BasicPlayer
        logUtil*: LogUtil
        mediaPlayer*: MediaPlayer

proc newAndroidMediaPlayerWrapper*(resource: string): AndroidMediaPlayerWrapper
proc initAndroidMediaPlayerWrapper*(this: AndroidMediaPlayerWrapper, resource: string)
proc createPlayerWrapper*(t: typedesc[AndroidMediaPlayerWrapper]): AndroidMediaPlayerWrapper {.discardable.}
method setLoopCount*(this: AndroidMediaPlayerWrapper, count: int32)
method addPlayerListener*(this: AndroidMediaPlayerWrapper, playerListener: PlayerListener)
method removePlayerListener*(this: AndroidMediaPlayerWrapper, playerListener: PlayerListener)
method getState*(this: AndroidMediaPlayerWrapper): int32 {.discardable.}
method close*(this: AndroidMediaPlayerWrapper)
method start*(this: AndroidMediaPlayerWrapper)
method stop*(this: AndroidMediaPlayerWrapper)
method update*(this: AndroidMediaPlayerWrapper, event: string) {.base.}
method setVolume*(this: AndroidMediaPlayerWrapper, leftVolume: int32, rightVolume: int32)
method getDuration*(this: AndroidMediaPlayerWrapper): int64 {.discardable.}
method setMediaPlayer*(this: AndroidMediaPlayerWrapper, mediaPlayer: MediaPlayer) {.base.}
method getMediaPlayer*(this: AndroidMediaPlayerWrapper): MediaPlayer {.base, discardable.}

import javax/microedition/media/MediaException as MediaExceptionModule
export MediaExceptionModule
import javax/microedition/media/Player as PlayerModule
export PlayerModule
import org/allbinary/android/NullAndroidCanvas as NullAndroidCanvasModule
export NullAndroidCanvasModule
import org/allbinary/data/resource/ResourceUtil as ResourceUtilModule
export ResourceUtilModule
import org/allbinary/logic/NullUtil as NullUtilModule
export NullUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule

var AndroidMediaPlayerWrapper_NULL_ANDROID_MEDIA_PLAYER_WRAPPERValue: AndroidMediaPlayerWrapper
var AndroidMediaPlayerWrapper_NULL_ANDROID_MEDIA_PLAYER_WRAPPERSet = false
var AndroidMediaPlayerWrapper_NULL_ANDROID_MEDIA_PLAYER_WRAPPERFailed = false
proc NULL_ANDROID_MEDIA_PLAYER_WRAPPER*(t: typedesc[AndroidMediaPlayerWrapper]): AndroidMediaPlayerWrapper =
    if not AndroidMediaPlayerWrapper_NULL_ANDROID_MEDIA_PLAYER_WRAPPERSet:
        AndroidMediaPlayerWrapper_NULL_ANDROID_MEDIA_PLAYER_WRAPPERSet = true
        try:
            AndroidMediaPlayerWrapper_NULL_ANDROID_MEDIA_PLAYER_WRAPPERValue = AndroidMediaPlayerWrapper.createPlayerWrapper()
        except JException:
            AndroidMediaPlayerWrapper_NULL_ANDROID_MEDIA_PLAYER_WRAPPERFailed = true
            raise
    elif AndroidMediaPlayerWrapper_NULL_ANDROID_MEDIA_PLAYER_WRAPPERFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AndroidMediaPlayerWrapper")
    AndroidMediaPlayerWrapper_NULL_ANDROID_MEDIA_PLAYER_WRAPPERValue


# Java field initializers run after the base initializer
proc initFieldsAndroidMediaPlayerWrapper(this: AndroidMediaPlayerWrapper) =
    this.logUtil = LogUtil.getInstance()
    this.mediaPlayer = NullAndroidCanvas.NULL_MEDIA_PLAYER
    discard

proc createPlayerWrapper*(t: typedesc[AndroidMediaPlayerWrapper]): AndroidMediaPlayerWrapper {.discardable.} =
        try:
            return newAndroidMediaPlayerWrapper(StringUtil.getInstance().EMPTY_STRING)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            raise newJException("RuntimeException", "")

proc initAndroidMediaPlayerWrapper*(this: AndroidMediaPlayerWrapper, resource: string) =
        initBasicPlayer(this)
        this.initFieldsAndroidMediaPlayerWrapper()
        try:
            if resource == StringUtil.getInstance().EMPTY_STRING:
                discard
            else:
                let resourceUtil: ResourceUtil = ResourceUtil.getInstance()
                let mediaPlayer: MediaPlayer = MediaPlayer.create(resourceUtil.getContext(), resourceUtil.getResourceId(resource).intValue())
                if (jIsNil(mediaPlayer)):
                    raise newJException("Exception", newStringMaker().append("Failed to create media player for: ").append(resource).append(" with id: ").append(resourceUtil.getResourceId(resource).toString()).toString())
                this.setMediaPlayer(mediaPlayer)
                this.mediaPlayer.setLooping(false)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(jstr(this.commonStrings.EXCEPTION_LABEL) & jstr(resource), this, this.commonStrings.CONSTRUCTOR, e)
            raise e

proc newAndroidMediaPlayerWrapper*(resource: string): AndroidMediaPlayerWrapper =
    result = jnewNamed(AndroidMediaPlayerWrapper(), "org.allbinary.media.audio.AndroidMediaPlayerWrapper")
    initAndroidMediaPlayerWrapper(result, resource)

method setLoopCount*(this: AndroidMediaPlayerWrapper, count: int32) =
        jSuperStatement(procCall(BasicPlayer(this).setLoopCount(count)))
        if (not jSame(this.mediaPlayer, NullAndroidCanvas.NULL_MEDIA_PLAYER)) and (not jIsNil(this.mediaPlayer)):
            if count == 0:
                this.mediaPlayer.setLooping(false)
                discard
            else:
                discard

method addPlayerListener*(this: AndroidMediaPlayerWrapper, playerListener: PlayerListener) =
        jSuperStatement(procCall(BasicPlayer(this).addPlayerListener(playerListener)))

method removePlayerListener*(this: AndroidMediaPlayerWrapper, playerListener: PlayerListener) =
        jSuperStatement(procCall(BasicPlayer(this).removePlayerListener(playerListener)))

method getState*(this: AndroidMediaPlayerWrapper): int32 {.discardable.} =
        if this.mediaPlayer.isPlaying():
            return Player.STARTED
        else:
            return Player.PREFETCHED

method close*(this: AndroidMediaPlayerWrapper) =
        try:
            this.mediaPlayer.release()
            this.mediaPlayer = NullAndroidCanvas.NULL_MEDIA_PLAYER
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CLOSE, e)

method start*(this: AndroidMediaPlayerWrapper) =
        try:
            if this.mediaPlayer.isPlaying():
                this.mediaPlayer.pause()
                this.mediaPlayer.seekTo(0)
            this.mediaPlayer.start()
            jSuperStatement(procCall(BasicPlayer(this).start()))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.START_METHOD_NAME, e)

method stop*(this: AndroidMediaPlayerWrapper) =
        try:
            this.mediaPlayer.stop()
            this.mediaPlayer.prepare()
            jSuperStatement(procCall(BasicPlayer(this).stop()))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "stop", e)

method update*(this: AndroidMediaPlayerWrapper, event: string) {.base.} =
        this.logUtil.putF(jstr("LineEvent: ") & jstr(event), this, this.commonStrings.UPDATE)
        var size: int32 = this.listenersList.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var listener: PlayerListener = PlayerListener(JObject(this.listenersList.objectArray[index]))
                listener.playerUpdate(this, event, NullUtil.getInstance().NULL_OBJECT)

method setVolume*(this: AndroidMediaPlayerWrapper, leftVolume: int32, rightVolume: int32) =
        this.mediaPlayer.setVolume((float32(leftVolume)) / 100.0'f32, (float32(rightVolume)) / 100.0'f32)

method getDuration*(this: AndroidMediaPlayerWrapper): int64 {.discardable.} =
        return int64(this.mediaPlayer.getDuration())

method setMediaPlayer*(this: AndroidMediaPlayerWrapper, mediaPlayer: MediaPlayer) {.base.} =
        this.mediaPlayer = mediaPlayer

method getMediaPlayer*(this: AndroidMediaPlayerWrapper): MediaPlayer {.base, discardable.} =
        return this.mediaPlayer

when defined(jStaticCheck):
    proc jStaticCheckAndroidMediaPlayerWrapper() {.used.} =
        discard AndroidMediaPlayerWrapper.createPlayerWrapper()
        discard AndroidMediaPlayerWrapper.NULL_ANDROID_MEDIA_PLAYER_WRAPPER


when defined(jClinits):
    proc jclinitAndroidMediaPlayerWrapper*() =
        discard AndroidMediaPlayerWrapper.NULL_ANDROID_MEDIA_PLAYER_WRAPPER


when declared(newAndroidMediaPlayerWrapperHook1):
    newAndroidMediaPlayerWrapperHook1 = proc (resource: string): BasicPlayer = newAndroidMediaPlayerWrapper(resource)

