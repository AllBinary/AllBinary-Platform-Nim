# Generated Code Do Not Modify
# package org.allbinary.media.audio

{.warning[UnusedImport]: off.}
import allbinary_java
import android/media/MediaPlayer as MediaPlayerModule
export MediaPlayerModule
import org/allbinary/media/audio/AndroidMediaPlayerWrapperListener as AndroidMediaPlayerWrapperListenerModule

type
    MediaPlayerOnCompletionListener* = ref object of OnCompletionListener
        jouter*: AndroidMediaPlayerWrapperListener

proc newMediaPlayerOnCompletionListener*(jouter: AndroidMediaPlayerWrapperListener): MediaPlayerOnCompletionListener
method onCompletion*(this: MediaPlayerOnCompletionListener, mp: MediaPlayer)



proc initMediaPlayerOnCompletionListener*(this: MediaPlayerOnCompletionListener, jouter: AndroidMediaPlayerWrapperListener) =
    this.jouter = jouter

proc newMediaPlayerOnCompletionListener*(jouter: AndroidMediaPlayerWrapperListener): MediaPlayerOnCompletionListener =
    result = jnewNamed(MediaPlayerOnCompletionListener(), "org.allbinary.media.audio.MediaPlayerOnCompletionListener")
    initMediaPlayerOnCompletionListener(result, jouter)

method onCompletion*(this: MediaPlayerOnCompletionListener, mp: MediaPlayer) =
        discard

