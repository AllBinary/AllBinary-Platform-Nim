# Generated Code Do Not Modify
# package org.allbinary.media.audio

{.warning[UnusedImport]: off.}
import allbinary_java
import android/media/MediaPlayer as MediaPlayerModule
export MediaPlayerModule
import org/allbinary/media/audio/MediaPlayerOnCompletionListener as MediaPlayerOnCompletionListenerModule
export MediaPlayerOnCompletionListenerModule
import org/allbinary/media/audio/AndroidMediaPlayerWrapperListener as AndroidMediaPlayerWrapperListenerModule
export AndroidMediaPlayerWrapperListenerModule
import org/allbinary/media/audio/AndroidMediaPlayerWrapperListener as AndroidMediaPlayerWrapperListenerModule

type
    AndroidMediaPlayerOnCompletionListener* = ref object of MediaPlayerOnCompletionListener
        ON_COMPLETE*: string
        androidMediaPlayerWrapperListener*: AndroidMediaPlayerWrapperListener

proc newAndroidMediaPlayerOnCompletionListener*(jouter: AndroidMediaPlayerWrapperListener, androidMediaPlayerWrapperListener: AndroidMediaPlayerWrapperListener): AndroidMediaPlayerOnCompletionListener
proc initAndroidMediaPlayerOnCompletionListener*(this: AndroidMediaPlayerOnCompletionListener, jouter: AndroidMediaPlayerWrapperListener, androidMediaPlayerWrapperListener: AndroidMediaPlayerWrapperListener)
method onCompletion*(this: AndroidMediaPlayerOnCompletionListener, mp: MediaPlayer)

import javax/microedition/media/PlayerListener as PlayerListenerModule
export PlayerListenerModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/media/audio/AndroidMediaPlayerWrapperListener as AndroidMediaPlayerWrapperListenerOuterModule


# Java field initializers run after the base initializer
proc initFieldsAndroidMediaPlayerOnCompletionListener(this: AndroidMediaPlayerOnCompletionListener) =
    this.ON_COMPLETE = "onComplete()"
    
    discard

proc initAndroidMediaPlayerOnCompletionListener*(this: AndroidMediaPlayerOnCompletionListener, jouter: AndroidMediaPlayerWrapperListener, androidMediaPlayerWrapperListener: AndroidMediaPlayerWrapperListener) =
        this.jouter = jouter
        initMediaPlayerOnCompletionListener(this, jouter)
        this.initFieldsAndroidMediaPlayerOnCompletionListener()
        this.androidMediaPlayerWrapperListener = androidMediaPlayerWrapperListener

proc newAndroidMediaPlayerOnCompletionListener*(jouter: AndroidMediaPlayerWrapperListener, androidMediaPlayerWrapperListener: AndroidMediaPlayerWrapperListener): AndroidMediaPlayerOnCompletionListener =
    result = jnewNamed(AndroidMediaPlayerOnCompletionListener(), "org.allbinary.media.audio.AndroidMediaPlayerOnCompletionListener")
    initAndroidMediaPlayerOnCompletionListener(result, jouter, androidMediaPlayerWrapperListener)

method onCompletion*(this: AndroidMediaPlayerOnCompletionListener, mp: MediaPlayer) =
        let logUtil: LogUtil = LogUtil.getInstance()
        let commonStrings: CommonStrings = CommonStrings.getInstance()
        logUtil.putF(commonStrings.START, this, this.ON_COMPLETE)
        this.androidMediaPlayerWrapperListener.androidMediaPlayerWrapper.update(PlayerListener.END_OF_MEDIA)

