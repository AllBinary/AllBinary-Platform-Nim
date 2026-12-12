# Generated Code Do Not Modify
# package org.allbinary.media.audio

{.warning[UnusedImport]: off.}
import allbinary_java
import android/media/MediaPlayer as MediaPlayerModule
export MediaPlayerModule
import org/allbinary/media/audio/AndroidMediaPlayerWrapperListener as AndroidMediaPlayerWrapperListenerModule

type
    MediaPlayerOnBufferingUpdateListener* = ref object of OnBufferingUpdateListener
        jouter*: AndroidMediaPlayerWrapperListener

proc newMediaPlayerOnBufferingUpdateListener*(jouter: AndroidMediaPlayerWrapperListener): MediaPlayerOnBufferingUpdateListener
method onBufferingUpdate*(this: MediaPlayerOnBufferingUpdateListener, mediaPlayer: MediaPlayer, i: int32)



proc initMediaPlayerOnBufferingUpdateListener*(this: MediaPlayerOnBufferingUpdateListener, jouter: AndroidMediaPlayerWrapperListener) =
    this.jouter = jouter

proc newMediaPlayerOnBufferingUpdateListener*(jouter: AndroidMediaPlayerWrapperListener): MediaPlayerOnBufferingUpdateListener =
    result = jnewNamed(MediaPlayerOnBufferingUpdateListener(), "org.allbinary.media.audio.MediaPlayerOnBufferingUpdateListener")
    initMediaPlayerOnBufferingUpdateListener(result, jouter)

method onBufferingUpdate*(this: MediaPlayerOnBufferingUpdateListener, mediaPlayer: MediaPlayer, i: int32) =
        discard

