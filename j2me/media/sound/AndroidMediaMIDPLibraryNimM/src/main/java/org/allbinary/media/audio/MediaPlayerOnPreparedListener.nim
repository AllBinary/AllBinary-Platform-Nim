# Generated Code Do Not Modify
# package org.allbinary.media.audio

{.warning[UnusedImport]: off.}
import allbinary_java
import android/media/MediaPlayer as MediaPlayerModule
export MediaPlayerModule
import org/allbinary/media/audio/AndroidMediaPlayerWrapperListener as AndroidMediaPlayerWrapperListenerModule

type
    MediaPlayerOnPreparedListener* = ref object of OnPreparedListener
        jouter*: AndroidMediaPlayerWrapperListener

proc newMediaPlayerOnPreparedListener*(jouter: AndroidMediaPlayerWrapperListener): MediaPlayerOnPreparedListener
method onPrepared*(this: MediaPlayerOnPreparedListener, mp: MediaPlayer)



proc initMediaPlayerOnPreparedListener*(this: MediaPlayerOnPreparedListener, jouter: AndroidMediaPlayerWrapperListener) =
    this.jouter = jouter

proc newMediaPlayerOnPreparedListener*(jouter: AndroidMediaPlayerWrapperListener): MediaPlayerOnPreparedListener =
    result = jnewNamed(MediaPlayerOnPreparedListener(), "org.allbinary.media.audio.MediaPlayerOnPreparedListener")
    initMediaPlayerOnPreparedListener(result, jouter)

method onPrepared*(this: MediaPlayerOnPreparedListener, mp: MediaPlayer) =
        discard

