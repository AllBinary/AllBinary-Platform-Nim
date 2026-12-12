# Generated Code Do Not Modify
# package org.allbinary.media.audio

{.warning[UnusedImport]: off.}
import allbinary_java
import android/media/MediaPlayer as MediaPlayerModule
export MediaPlayerModule
import org/allbinary/media/audio/MediaPlayerOnErrorListener as MediaPlayerOnErrorListenerModule
export MediaPlayerOnErrorListenerModule
import org/allbinary/media/audio/AndroidMediaPlayerWrapperListener as AndroidMediaPlayerWrapperListenerModule
export AndroidMediaPlayerWrapperListenerModule
import org/allbinary/media/audio/AndroidMediaPlayerWrapperListener as AndroidMediaPlayerWrapperListenerModule

type
    AndroidMediaPlayerOnErrorListener* = ref object of MediaPlayerOnErrorListener
        ON_ERROR*: string
        androidMediaPlayerWrapperListener*: AndroidMediaPlayerWrapperListener

proc newAndroidMediaPlayerOnErrorListener*(jouter: AndroidMediaPlayerWrapperListener, androidMediaPlayerWrapperListener: AndroidMediaPlayerWrapperListener): AndroidMediaPlayerOnErrorListener
proc initAndroidMediaPlayerOnErrorListener*(this: AndroidMediaPlayerOnErrorListener, jouter: AndroidMediaPlayerWrapperListener, androidMediaPlayerWrapperListener: AndroidMediaPlayerWrapperListener)
method onError*(this: AndroidMediaPlayerOnErrorListener, mp: MediaPlayer, what: int32, extra: int32): bool {.discardable.}

import javax/microedition/media/PlayerListener as PlayerListenerModule
export PlayerListenerModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/string/CommonLabels as CommonLabelsModule
export CommonLabelsModule
import org/allbinary/media/audio/AndroidMediaPlayerWrapperListener as AndroidMediaPlayerWrapperListenerOuterModule


# Java field initializers run after the base initializer
proc initFieldsAndroidMediaPlayerOnErrorListener(this: AndroidMediaPlayerOnErrorListener) =
    this.ON_ERROR = "onError()"
    
    discard

proc initAndroidMediaPlayerOnErrorListener*(this: AndroidMediaPlayerOnErrorListener, jouter: AndroidMediaPlayerWrapperListener, androidMediaPlayerWrapperListener: AndroidMediaPlayerWrapperListener) =
        this.jouter = jouter
        initMediaPlayerOnErrorListener(this, jouter)
        this.initFieldsAndroidMediaPlayerOnErrorListener()
        this.androidMediaPlayerWrapperListener = androidMediaPlayerWrapperListener

proc newAndroidMediaPlayerOnErrorListener*(jouter: AndroidMediaPlayerWrapperListener, androidMediaPlayerWrapperListener: AndroidMediaPlayerWrapperListener): AndroidMediaPlayerOnErrorListener =
    result = jnewNamed(AndroidMediaPlayerOnErrorListener(), "org.allbinary.media.audio.AndroidMediaPlayerOnErrorListener")
    initAndroidMediaPlayerOnErrorListener(result, jouter, androidMediaPlayerWrapperListener)

method onError*(this: AndroidMediaPlayerOnErrorListener, mp: MediaPlayer, what: int32, extra: int32): bool {.discardable.} =
        let logUtil: LogUtil = LogUtil.getInstance()
        logUtil.putF(newStringMaker().append(CommonLabels.getInstance().START_LABEL).append("What: ").appendint(what).append(" Extra: ").appendint(extra).toString(), this, this.ON_ERROR)
        this.androidMediaPlayerWrapperListener.androidMediaPlayerWrapper.update(PlayerListener.ERROR)
        return true

