# Generated Code Do Not Modify
# package org.allbinary.media.audio.music

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/System as SystemModule
export SystemModule
import java/lang/Thread as ThreadModule
export ThreadModule
import java/lang/Runnable as RunnableModule
export RunnableModule
import android/app/Service as ServiceModule
export ServiceModule
import android/content/Intent as IntentModule
export IntentModule
import android/media/MediaPlayer as MediaPlayerModule
export MediaPlayerModule
import android/os/IBinder as IBinderModule
export IBinderModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStateStrings as CommonStateStringsModule
export CommonStateStringsModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/media/audio/music/MusicRunnable as MusicRunnableModule
export MusicRunnableModule

type
    BaseMusicService* = ref object of Service
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        commonStateStrings*: CommonStateStrings
        ALREADY_PLAYING*: string
        WAITING_FOR_MUSIC_TO_END*: string
        player*: MediaPlayer
        songId*: int32
        leftVolume*: int32
        rightVolume*: int32

proc newBaseMusicService*(): BaseMusicService
method onBind*(this: BaseMusicService, intent: Intent): IBinder {.discardable.}
method onCreate*(this: BaseMusicService)
method onDestroy*(this: BaseMusicService)
method pause*(this: BaseMusicService)
method resume*(this: BaseMusicService)
method start*(this: BaseMusicService)
method onStart*(this: BaseMusicService, intent: Intent, startid: int32)
method onStartCommand*(this: BaseMusicService, intent: Intent, flags: int32, startId: int32): int32 {.discardable.}
method onStartCommandIntent*(this: BaseMusicService, intent: Intent)

import org/allbinary/android/NullAndroidCanvas as NullAndroidCanvasModule
export NullAndroidCanvasModule
import org/allbinary/string/CommonLabels as CommonLabelsModule
export CommonLabelsModule
import org/allbinary/thread/ARunnable as ARunnableModule
export ARunnableModule
import org/allbinary/media/audio/music/MusicStrings as MusicStringsModule
export MusicStringsModule


# Java field initializers run after the base initializer
proc initFieldsBaseMusicService(this: BaseMusicService) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    this.commonStateStrings = CommonStateStrings.getInstance()
    this.ALREADY_PLAYING = "This is one song per music service"
    this.WAITING_FOR_MUSIC_TO_END = "Waiting for music to end"
    this.player = NullAndroidCanvas.NULL_MEDIA_PLAYER
    this.songId = -1
    this.leftVolume = -1
    this.rightVolume = -1
    discard

proc initBaseMusicService*(this: BaseMusicService) =
    when declared(initService): initService(this)
    this.initFieldsBaseMusicService()

proc newBaseMusicService*(): BaseMusicService =
    result = jnewNamed(BaseMusicService(), "org.allbinary.media.audio.music.BaseMusicService")
    initBaseMusicService(result)

method onBind*(this: BaseMusicService, intent: Intent): IBinder {.discardable.} =
        this.logUtil.putF(this.commonStrings.START, this, this.commonStateStrings.BIND)
        return nil

method onCreate*(this: BaseMusicService) =
        this.logUtil.putF(this.commonStrings.START, this, this.commonStateStrings.CREATE)

method onDestroy*(this: BaseMusicService) =
        this.logUtil.putF(this.commonStrings.START, this, this.commonStateStrings.DESTROY)
        if (not jSame(this.player, NullAndroidCanvas.NULL_MEDIA_PLAYER)):
            this.logUtil.putF(this.commonStrings.START, this, this.commonStateStrings.PAUSE)
            this.player.stop()
            this.player.reset()
            this.player.release()

method pause*(this: BaseMusicService) =
        if (not jSame(this.player, NullAndroidCanvas.NULL_MEDIA_PLAYER)):
            this.logUtil.putF(this.commonStrings.START, this, this.commonStateStrings.PAUSE)
            this.player.pause()

method resume*(this: BaseMusicService) =
        if (not jSame(this.player, NullAndroidCanvas.NULL_MEDIA_PLAYER)) and (not this.player.isPlaying()):
            this.logUtil.putF(this.commonStrings.START, this, this.commonStateStrings.RESUME)
            this.player.start()

method start*(this: BaseMusicService) =
        this.player = MediaPlayer.create(this, this.songId)
        this.player.setVolume((float32(this.leftVolume)) / 100.0'f32, (float32(this.rightVolume)) / 100.0'f32)
        this.player.setLooping(false)
        this.player.start()

method onStart*(this: BaseMusicService, intent: Intent, startid: int32) =
        this.onStartCommandIntent(intent)
        this.logUtil.putF(this.commonStrings.START, this, this.commonStateStrings.START)

method onStartCommand*(this: BaseMusicService, intent: Intent, flags: int32, startId: int32): int32 {.discardable.} =
        this.onStartCommandIntent(intent)
        return Service.START_STICKY

method onStartCommandIntent*(this: BaseMusicService, intent: Intent) =
        this.logUtil.putF(this.commonStrings.START, this, this.commonStateStrings.ON_START_COMMAND)
        let musicStrings: MusicStrings = MusicStrings.getInstance()
        if (not jIsNil(intent)):
            let command: int32 = intent.getIntExtra(this.commonStateStrings.ON_START_COMMAND, -1)
            this.logUtil.putF(jstr(CommonLabels.getInstance().COMMAND_LABEL) & jstr(command), this, this.commonStateStrings.ON_START_COMMAND)
            if command == 1:
                this.pause()
                return
            elif command == 2:
                this.resume()
                return
            else:
                this.songId = intent.getIntExtra(musicStrings.SONG_EXTRA, -1)
                this.leftVolume = intent.getIntExtra(musicStrings.LEFT_VOLUME, -1)
                this.rightVolume = intent.getIntExtra(musicStrings.RIGHT_VOLUME, -1)
        else:
            raise newJException("RuntimeException", "Started service without intent")
        if this.songId != -1:
            System.gc()
            if (not jSame(this.player, NullAndroidCanvas.NULL_MEDIA_PLAYER)) and this.player.isPlaying():
                let player: MediaPlayer = this.player
                this.logUtil.putF(this.ALREADY_PLAYING, this, this.commonStateStrings.ON_START_COMMAND)
                let runnable: Runnable = newMusicRunnable(this, player, intent)
                let thread: JThread = newJThread(runnable)
                thread.start()
                return
            this.start()

when declared(newBaseMusicServiceHook0):
    newBaseMusicServiceHook0 = proc (): Service = newBaseMusicService()

