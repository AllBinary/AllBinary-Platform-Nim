# Generated Code Do Not Modify
# package org.allbinary.media.audio

{.warning[UnusedImport]: off.}
import allbinary_java
import android/media/MediaPlayer as MediaPlayerModule
export MediaPlayerModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/media/audio/MediaPlayerOnBufferingUpdateListener as MediaPlayerOnBufferingUpdateListenerModule
export MediaPlayerOnBufferingUpdateListenerModule
import org/allbinary/media/audio/MediaPlayerOnPreparedListener as MediaPlayerOnPreparedListenerModule
export MediaPlayerOnPreparedListenerModule
import org/allbinary/media/audio/MediaPlayerOnErrorListener as MediaPlayerOnErrorListenerModule
export MediaPlayerOnErrorListenerModule
import org/allbinary/media/audio/MediaPlayerOnCompletionListener as MediaPlayerOnCompletionListenerModule
export MediaPlayerOnCompletionListenerModule
import org/allbinary/media/audio/AndroidMediaPlayerOnBufferingUpdateListener as AndroidMediaPlayerOnBufferingUpdateListenerModule
export AndroidMediaPlayerOnBufferingUpdateListenerModule
import org/allbinary/media/audio/AndroidMediaPlayerOnPreparedListener as AndroidMediaPlayerOnPreparedListenerModule
export AndroidMediaPlayerOnPreparedListenerModule
import org/allbinary/media/audio/AndroidMediaPlayerOnErrorListener as AndroidMediaPlayerOnErrorListenerModule
export AndroidMediaPlayerOnErrorListenerModule
import org/allbinary/media/audio/AndroidMediaPlayerOnCompletionListener as AndroidMediaPlayerOnCompletionListenerModule
export AndroidMediaPlayerOnCompletionListenerModule
import org/allbinary/media/audio/AndroidMediaPlayerWrapper as AndroidMediaPlayerWrapperModule
export AndroidMediaPlayerWrapperModule

type
    AndroidMediaPlayerWrapperListener* = ref object of JObject
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        androidMediaPlayerWrapper*: AndroidMediaPlayerWrapper
        mOnBufferingUpdateListener*: OnBufferingUpdateListener
        mOnPreparedListener*: OnPreparedListener
        mOnErrorListener*: OnErrorListener
        mOnCompletionListener*: OnCompletionListener

proc newAndroidMediaPlayerWrapperListener*(androidMediaPlayerWrapper: AndroidMediaPlayerWrapper): AndroidMediaPlayerWrapperListener
proc initAndroidMediaPlayerWrapperListener*(this: AndroidMediaPlayerWrapperListener, androidMediaPlayerWrapper: AndroidMediaPlayerWrapper)

import javax/microedition/media/PlayerListener as PlayerListenerModule
export PlayerListenerModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/string/CommonLabels as CommonLabelsModule
export CommonLabelsModule


# Java field initializers run after the base initializer
proc initFieldsAndroidMediaPlayerWrapperListener(this: AndroidMediaPlayerWrapperListener) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    this.androidMediaPlayerWrapper = AndroidMediaPlayerWrapper.NULL_ANDROID_MEDIA_PLAYER_WRAPPER
    this.mOnBufferingUpdateListener = newAndroidMediaPlayerOnBufferingUpdateListener(this, this)
    this.mOnPreparedListener = newAndroidMediaPlayerOnPreparedListener(this, this)
    this.mOnErrorListener = newAndroidMediaPlayerOnErrorListener(this, this)
    this.mOnCompletionListener = newAndroidMediaPlayerOnCompletionListener(this, this)
    discard

proc initAndroidMediaPlayerWrapperListener*(this: AndroidMediaPlayerWrapperListener, androidMediaPlayerWrapper: AndroidMediaPlayerWrapper) =
        this.initFieldsAndroidMediaPlayerWrapperListener()
        try:
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
            this.androidMediaPlayerWrapper = androidMediaPlayerWrapper
            let mediaPlayer: MediaPlayer = androidMediaPlayerWrapper.getMediaPlayer()
            mediaPlayer.setOnCompletionListener(this.mOnCompletionListener)
            mediaPlayer.setOnBufferingUpdateListener(this.mOnBufferingUpdateListener)
            mediaPlayer.setOnPreparedListener(this.mOnPreparedListener)
            mediaPlayer.setOnErrorListener(this.mOnErrorListener)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e)

proc newAndroidMediaPlayerWrapperListener*(androidMediaPlayerWrapper: AndroidMediaPlayerWrapper): AndroidMediaPlayerWrapperListener =
    result = jnewNamed(AndroidMediaPlayerWrapperListener(), "org.allbinary.media.audio.AndroidMediaPlayerWrapperListener")
    initAndroidMediaPlayerWrapperListener(result, androidMediaPlayerWrapper)

