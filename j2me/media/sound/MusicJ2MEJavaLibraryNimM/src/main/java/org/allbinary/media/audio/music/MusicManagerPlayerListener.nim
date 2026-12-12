# Generated Code Do Not Modify
# package org.allbinary.media.audio.music

{.warning[UnusedImport]: off.}
import allbinary_java
import javax/microedition/media/Player as PlayerModule
export PlayerModule
import javax/microedition/media/PlayerListener as PlayerListenerModule
export PlayerListenerModule
import org/allbinary/media/audio/music/MusicManager as MusicManagerModule
export MusicManagerModule
import org/allbinary/media/audio/music/MusicManager as MusicManagerModule

#Handle Media ending for Avian
type
    MusicManagerPlayerListener* = ref object of PlayerListener
        jouter*: MusicManager
        musicManager*: MusicManager

proc newMusicManagerPlayerListener*(jouter: MusicManager, musicManager: MusicManager): MusicManagerPlayerListener
proc initMusicManagerPlayerListener*(this: MusicManagerPlayerListener, jouter: MusicManager, musicManager: MusicManager)
method playerUpdate*(this: MusicManagerPlayerListener, player: Player, event: string, eventData: JObject)

import org/allbinary/logic/communication/log/PreLogUtil as PreLogUtilModule
export PreLogUtilModule
import org/allbinary/media/audio/music/MusicManager as MusicManagerOuterModule


# Java field initializers run after the base initializer
proc initFieldsMusicManagerPlayerListener(this: MusicManagerPlayerListener) =
    
    discard

proc initMusicManagerPlayerListener*(this: MusicManagerPlayerListener, jouter: MusicManager, musicManager: MusicManager) =
        this.jouter = jouter
        this.initFieldsMusicManagerPlayerListener()
        this.musicManager = musicManager

proc newMusicManagerPlayerListener*(jouter: MusicManager, musicManager: MusicManager): MusicManagerPlayerListener =
    result = jnewNamed(MusicManagerPlayerListener(), "org.allbinary.media.audio.music.MusicManagerPlayerListener")
    initMusicManagerPlayerListener(result, jouter, musicManager)

method playerUpdate*(this: MusicManagerPlayerListener, player: Player, event: string, eventData: JObject) =
        PreLogUtil.put(event, this, this.musicManager.commonStrings.PROCESS)
        if event == PlayerListener.END_OF_MEDIA or event == PlayerListener.STOPPED or event == PlayerListener.CLOSED:
            this.musicManager.reset()

