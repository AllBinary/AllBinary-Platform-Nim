# Generated Code Do Not Modify
# package org.allbinary.media.audio.music

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Thread as ThreadModule
export ThreadModule
import android/content/Intent as IntentModule
export IntentModule
import android/media/MediaPlayer as MediaPlayerModule
export MediaPlayerModule
import org/allbinary/thread/ARunnable as ARunnableModule
export ARunnableModule
import org/allbinary/media/audio/music/BaseMusicService as BaseMusicServiceModule
export BaseMusicServiceModule

#A member class instead of a local class using the method's player and intent since most of the converted languages do not have local classes.
type
    MusicRunnable* = ref object of ARunnable
        baseMusicService*: BaseMusicService
        player*: MediaPlayer
        intent*: Intent

proc newMusicRunnable*(baseMusicService: BaseMusicService, player: MediaPlayer, intent: Intent): MusicRunnable
proc initMusicRunnable*(this: MusicRunnable, baseMusicService: BaseMusicService, player: MediaPlayer, intent: Intent)
method run*(this: MusicRunnable)

import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStateStrings as CommonStateStringsModule
export CommonStateStringsModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/media/audio/music/BaseMusicService as BaseMusicServiceOuterModule


# Java field initializers run after the base initializer
proc initFieldsMusicRunnable(this: MusicRunnable) =
    
    
    
    discard

proc initMusicRunnable*(this: MusicRunnable, baseMusicService: BaseMusicService, player: MediaPlayer, intent: Intent) =
        initARunnable(this)
        this.initFieldsMusicRunnable()
        this.baseMusicService = baseMusicService
        this.player = player
        this.intent = intent

proc newMusicRunnable*(baseMusicService: BaseMusicService, player: MediaPlayer, intent: Intent): MusicRunnable =
    result = jnewNamed(MusicRunnable(), "org.allbinary.media.audio.music.MusicRunnable")
    initMusicRunnable(result, baseMusicService, player, intent)

method run*(this: MusicRunnable) =
        let logUtil: LogUtil = LogUtil.getInstance()
        let commonStrings: CommonStrings = CommonStrings.getInstance()
        let commonStateStrings: CommonStateStrings = CommonStateStrings.getInstance()
        try:
            while this.player.isPlaying():
                logUtil.putF(this.baseMusicService.WAITING_FOR_MUSIC_TO_END, this, commonStateStrings.ON_START_COMMAND)
                JThread.sleep(1200)
            this.baseMusicService.onStartCommandIntent(this.intent)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            logUtil.put(commonStrings.EXCEPTION, this, commonStateStrings.ON_START_COMMAND, e)

when declared(newMusicRunnableHook3):
    newMusicRunnableHook3 = proc (baseMusicService: BaseMusicService, player: MediaPlayer, intent: Intent): ARunnable = newMusicRunnable(baseMusicService, player, intent)

