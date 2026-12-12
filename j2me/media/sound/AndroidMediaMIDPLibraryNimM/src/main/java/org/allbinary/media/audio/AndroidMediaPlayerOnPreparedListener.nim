# Generated Code Do Not Modify
# package org.allbinary.media.audio

{.warning[UnusedImport]: off.}
import allbinary_java
import android/media/MediaPlayer as MediaPlayerModule
export MediaPlayerModule
import org/allbinary/media/audio/MediaPlayerOnPreparedListener as MediaPlayerOnPreparedListenerModule
export MediaPlayerOnPreparedListenerModule
import org/allbinary/media/audio/AndroidMediaPlayerWrapperListener as AndroidMediaPlayerWrapperListenerModule
export AndroidMediaPlayerWrapperListenerModule
import org/allbinary/media/audio/AndroidMediaPlayerWrapperListener as AndroidMediaPlayerWrapperListenerModule

type
    AndroidMediaPlayerOnPreparedListener* = ref object of MediaPlayerOnPreparedListener
        ON_PREPARE*: string
        androidMediaPlayerWrapperListener*: AndroidMediaPlayerWrapperListener

proc newAndroidMediaPlayerOnPreparedListener*(jouter: AndroidMediaPlayerWrapperListener, androidMediaPlayerWrapperListener: AndroidMediaPlayerWrapperListener): AndroidMediaPlayerOnPreparedListener
proc initAndroidMediaPlayerOnPreparedListener*(this: AndroidMediaPlayerOnPreparedListener, jouter: AndroidMediaPlayerWrapperListener, androidMediaPlayerWrapperListener: AndroidMediaPlayerWrapperListener)
method onPrepared*(this: AndroidMediaPlayerOnPreparedListener, mp: MediaPlayer)

import javax/microedition/media/PlayerListener as PlayerListenerModule
export PlayerListenerModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/media/audio/AndroidMediaPlayerWrapperListener as AndroidMediaPlayerWrapperListenerOuterModule


# Java field initializers run after the base initializer
proc initFieldsAndroidMediaPlayerOnPreparedListener(this: AndroidMediaPlayerOnPreparedListener) =
    this.ON_PREPARE = "onPrepare()"
    
    discard

proc initAndroidMediaPlayerOnPreparedListener*(this: AndroidMediaPlayerOnPreparedListener, jouter: AndroidMediaPlayerWrapperListener, androidMediaPlayerWrapperListener: AndroidMediaPlayerWrapperListener) =
        this.jouter = jouter
        initMediaPlayerOnPreparedListener(this, jouter)
        this.initFieldsAndroidMediaPlayerOnPreparedListener()
        this.androidMediaPlayerWrapperListener = androidMediaPlayerWrapperListener

proc newAndroidMediaPlayerOnPreparedListener*(jouter: AndroidMediaPlayerWrapperListener, androidMediaPlayerWrapperListener: AndroidMediaPlayerWrapperListener): AndroidMediaPlayerOnPreparedListener =
    result = jnewNamed(AndroidMediaPlayerOnPreparedListener(), "org.allbinary.media.audio.AndroidMediaPlayerOnPreparedListener")
    initAndroidMediaPlayerOnPreparedListener(result, jouter, androidMediaPlayerWrapperListener)

method onPrepared*(this: AndroidMediaPlayerOnPreparedListener, mp: MediaPlayer) =
        let logUtil: LogUtil = LogUtil.getInstance()
        let commonStrings: CommonStrings = CommonStrings.getInstance()
        logUtil.putF(commonStrings.START, this, this.ON_PREPARE)
        this.androidMediaPlayerWrapperListener.androidMediaPlayerWrapper.update(PlayerListener.DEVICE_AVAILABLE)

