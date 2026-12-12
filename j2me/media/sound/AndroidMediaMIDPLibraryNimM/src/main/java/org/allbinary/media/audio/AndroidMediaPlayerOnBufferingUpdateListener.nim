# Generated Code Do Not Modify
# package org.allbinary.media.audio

{.warning[UnusedImport]: off.}
import allbinary_java
import android/media/MediaPlayer as MediaPlayerModule
export MediaPlayerModule
import org/allbinary/media/audio/MediaPlayerOnBufferingUpdateListener as MediaPlayerOnBufferingUpdateListenerModule
export MediaPlayerOnBufferingUpdateListenerModule
import org/allbinary/media/audio/AndroidMediaPlayerWrapperListener as AndroidMediaPlayerWrapperListenerModule
export AndroidMediaPlayerWrapperListenerModule
import org/allbinary/media/audio/AndroidMediaPlayerWrapperListener as AndroidMediaPlayerWrapperListenerModule

type
    AndroidMediaPlayerOnBufferingUpdateListener* = ref object of MediaPlayerOnBufferingUpdateListener
        ON_BUFFERING_UPDATE*: string
        androidMediaPlayerWrapperListener*: AndroidMediaPlayerWrapperListener

proc newAndroidMediaPlayerOnBufferingUpdateListener*(jouter: AndroidMediaPlayerWrapperListener, androidMediaPlayerWrapperListener: AndroidMediaPlayerWrapperListener): AndroidMediaPlayerOnBufferingUpdateListener
proc initAndroidMediaPlayerOnBufferingUpdateListener*(this: AndroidMediaPlayerOnBufferingUpdateListener, jouter: AndroidMediaPlayerWrapperListener, androidMediaPlayerWrapperListener: AndroidMediaPlayerWrapperListener)
method onBufferingUpdate*(this: AndroidMediaPlayerOnBufferingUpdateListener, mediaPlayer: MediaPlayer, i: int32)

import javax/microedition/media/PlayerListener as PlayerListenerModule
export PlayerListenerModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/media/audio/AndroidMediaPlayerWrapperListener as AndroidMediaPlayerWrapperListenerOuterModule


# Java field initializers run after the base initializer
proc initFieldsAndroidMediaPlayerOnBufferingUpdateListener(this: AndroidMediaPlayerOnBufferingUpdateListener) =
    this.ON_BUFFERING_UPDATE = "onBufferingUpdate()"
    
    discard

proc initAndroidMediaPlayerOnBufferingUpdateListener*(this: AndroidMediaPlayerOnBufferingUpdateListener, jouter: AndroidMediaPlayerWrapperListener, androidMediaPlayerWrapperListener: AndroidMediaPlayerWrapperListener) =
        this.jouter = jouter
        initMediaPlayerOnBufferingUpdateListener(this, jouter)
        this.initFieldsAndroidMediaPlayerOnBufferingUpdateListener()
        this.androidMediaPlayerWrapperListener = androidMediaPlayerWrapperListener

proc newAndroidMediaPlayerOnBufferingUpdateListener*(jouter: AndroidMediaPlayerWrapperListener, androidMediaPlayerWrapperListener: AndroidMediaPlayerWrapperListener): AndroidMediaPlayerOnBufferingUpdateListener =
    result = jnewNamed(AndroidMediaPlayerOnBufferingUpdateListener(), "org.allbinary.media.audio.AndroidMediaPlayerOnBufferingUpdateListener")
    initAndroidMediaPlayerOnBufferingUpdateListener(result, jouter, androidMediaPlayerWrapperListener)

method onBufferingUpdate*(this: AndroidMediaPlayerOnBufferingUpdateListener, mediaPlayer: MediaPlayer, i: int32) =
        let logUtil: LogUtil = LogUtil.getInstance()
        logUtil.putF(newStringMaker().append("Update buffer: ").appendint(i).append("%").toString(), this, this.ON_BUFFERING_UPDATE)
        this.androidMediaPlayerWrapperListener.androidMediaPlayerWrapper.update(PlayerListener.DEVICE_UNAVAILABLE)

