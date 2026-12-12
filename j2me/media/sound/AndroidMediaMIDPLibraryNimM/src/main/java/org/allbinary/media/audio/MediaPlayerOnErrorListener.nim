# Generated Code Do Not Modify
# package org.allbinary.media.audio

{.warning[UnusedImport]: off.}
import allbinary_java
import android/media/MediaPlayer as MediaPlayerModule
export MediaPlayerModule
import org/allbinary/media/audio/AndroidMediaPlayerWrapperListener as AndroidMediaPlayerWrapperListenerModule

type
    MediaPlayerOnErrorListener* = ref object of OnErrorListener
        jouter*: AndroidMediaPlayerWrapperListener

proc newMediaPlayerOnErrorListener*(jouter: AndroidMediaPlayerWrapperListener): MediaPlayerOnErrorListener
method onError*(this: MediaPlayerOnErrorListener, mp: MediaPlayer, what: int32, extra: int32): bool {.discardable.}



proc initMediaPlayerOnErrorListener*(this: MediaPlayerOnErrorListener, jouter: AndroidMediaPlayerWrapperListener) =
    this.jouter = jouter

proc newMediaPlayerOnErrorListener*(jouter: AndroidMediaPlayerWrapperListener): MediaPlayerOnErrorListener =
    result = jnewNamed(MediaPlayerOnErrorListener(), "org.allbinary.media.audio.MediaPlayerOnErrorListener")
    initMediaPlayerOnErrorListener(result, jouter)

method onError*(this: MediaPlayerOnErrorListener, mp: MediaPlayer, what: int32, extra: int32): bool {.discardable.} =
        return false

