# Generated Code Do Not Modify
# package org.allbinary.media.audio.music

{.warning[UnusedImport]: off.}
import allbinary_java
import android/app/Activity as ActivityModule
export ActivityModule
import android/content/Intent as IntentModule
export IntentModule
import org/allbinary/android/AndroidServicesUtil as AndroidServicesUtilModule
export AndroidServicesUtilModule
import org/allbinary/data/resource/ResourceUtil as ResourceUtilModule
export ResourceUtilModule
import org/allbinary/media/audio/Sound as SoundModule
export SoundModule
import org/allbinary/string/CommonStateStrings as CommonStateStringsModule
export CommonStateStringsModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/time/GameTickTimeDelayHelper as GameTickTimeDelayHelperModule
export GameTickTimeDelayHelperModule
import org/allbinary/time/TimeDelayHelper as TimeDelayHelperModule
export TimeDelayHelperModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/util/BasicArrayListUtil as BasicArrayListUtilModule
export BasicArrayListUtilModule
import org/allbinary/media/audio/music/MusicStrings as MusicStringsModule
export MusicStringsModule

type
    MusicManager* = ref object of JObject
        PLAY*: string
        FOR*: string
        commonStrings*: CommonStrings
        musicStrings*: MusicStrings
        commonStateStrings*: CommonStateStrings
        basicArrayListUtil*: BasicArrayListUtil
        resourceUtil*: ResourceUtil
        androidServicesUtil*: AndroidServicesUtil
        gameTickTimeDelayHelper*: GameTickTimeDelayHelper
        timeDelayHelper*: TimeDelayHelper
        timeDelayHelper2*: TimeDelayHelper
        songList*: BasicArrayList
        currentSongSound*: Sound
        nextSongSound*: Sound
        leftVolume*: int32
        rightVolume*: int32
        musicServiceClass*: string
        currentIntent*: Intent

proc newMusicManager*(musicServiceClass: string, songList: BasicArrayList): MusicManager
proc initMusicManager*(this: MusicManager, musicServiceClass: string, songList: BasicArrayList)
method nextSong*(this: MusicManager, nextSongSound: Sound, leftVolume: int32, rightVolume: int32) {.base.}
method reset*(this: MusicManager) {.base.}
method process*(this: MusicManager) {.base.}
method show*(this: MusicManager) {.base.}
method startNewSong*(this: MusicManager) {.base.}
method stop*(this: MusicManager) {.base.}
proc pause*(t: typedesc[MusicManager], activity: Activity, musicServiceClass: string)
proc resume*(t: typedesc[MusicManager], activity: Activity, musicServiceClass: string)

import android/content/Context as ContextModule
export ContextModule
import org/allbinary/logic/communication/log/PreLogUtil as PreLogUtilModule
export PreLogUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/media/audio/NoSound as NoSoundModule
export NoSoundModule
import org/allbinary/time/GameTickTimeDelayHelperFactory as GameTickTimeDelayHelperFactoryModule
export GameTickTimeDelayHelperFactoryModule


# Java field initializers run after the base initializer
proc initFieldsMusicManager(this: MusicManager) =
    this.PLAY = "Play "
    this.FOR = " for: "
    this.commonStrings = CommonStrings.getInstance()
    this.musicStrings = MusicStrings.getInstance()
    this.commonStateStrings = CommonStateStrings.getInstance()
    this.basicArrayListUtil = BasicArrayListUtil.getInstance()
    this.resourceUtil = ResourceUtil.getInstance()
    this.androidServicesUtil = AndroidServicesUtil.getInstance()
    this.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance()
    this.timeDelayHelper = newTimeDelayHelper(0)
    this.timeDelayHelper2 = newTimeDelayHelper(1200)
    
    this.currentSongSound = NoSound.getInstance()
    this.nextSongSound = NoSound.getInstance()
    this.leftVolume = 100
    this.rightVolume = 100
    
    
    discard

proc initMusicManager*(this: MusicManager, musicServiceClass: string, songList: BasicArrayList) =
        this.initFieldsMusicManager()
        PreLogUtil.put(jstr(this.commonStateStrings.CONTEXT) & jstr(this.resourceUtil.getContext()), this, this.commonStrings.CONSTRUCTOR)
        this.musicServiceClass = musicServiceClass
        this.currentIntent = newIntent(this.resourceUtil.getContext(), musicServiceClass)
        this.songList = songList

proc newMusicManager*(musicServiceClass: string, songList: BasicArrayList): MusicManager =
    result = jnewNamed(MusicManager(), "org.allbinary.media.audio.music.MusicManager")
    initMusicManager(result, musicServiceClass, songList)

method nextSong*(this: MusicManager, nextSongSound: Sound, leftVolume: int32, rightVolume: int32) {.base.} =
        var nextSongSound = nextSongSound
        if (jIsNil(nextSongSound)):
            nextSongSound = NoSound.getInstance()
        this.nextSongSound = nextSongSound
        this.leftVolume = leftVolume
        this.rightVolume = rightVolume
        this.reset()

method reset*(this: MusicManager) {.base.} =
        this.timeDelayHelper.delay = 0

method process*(this: MusicManager) {.base.} =
        if this.songList.size() == 0:
            return
        if this.timeDelayHelper.isTime(this.gameTickTimeDelayHelper.startTime):
            this.startNewSong()
            return
        if this.timeDelayHelper2.isTime(this.gameTickTimeDelayHelper.startTime):
            if this.androidServicesUtil.isServiceRunning(this.musicServiceClass):
                discard
            else:
                this.startNewSong()

method show*(this: MusicManager) {.base.} =
        block:
            var index: int32 = this.songList.size()
            while jPreDecrement(index) >= 0:
                let sound: Sound = Sound(JObject(this.songList.get(index)))
                let duration: int64 = int64(sound.getDuration())
                PreLogUtil.put(newStringMaker().append(this.PLAY).append(sound.getResource()).append(this.FOR).appendlong(duration).toString(), this, this.commonStrings.PROCESS)

method startNewSong*(this: MusicManager) {.base.} =
        try:
            this.resourceUtil.getContext().stopService(this.currentIntent)
            if (jSame(this.nextSongSound, NoSound.getInstance())):
                this.currentSongSound = Sound(JObject(this.basicArrayListUtil.getRandom(this.songList)))
                discard
            else:
                this.currentSongSound = this.nextSongSound
                this.nextSongSound = NoSound.getInstance()
            let duration: int64 = int64(this.currentSongSound.getDuration())
            PreLogUtil.put(newStringMaker().append(this.PLAY).append(this.currentSongSound.getResource()).append(this.FOR).appendlong(duration).toString(), this, this.commonStrings.PROCESS)
            this.timeDelayHelper.delay = jToInt32(duration)
            this.currentIntent.putExtra(this.musicStrings.SONG_EXTRA, this.resourceUtil.getResourceId(this.currentSongSound.getResource()).intValue())
            this.currentIntent.putExtra(this.musicStrings.LEFT_VOLUME, this.leftVolume)
            this.currentIntent.putExtra(this.musicStrings.RIGHT_VOLUME, this.rightVolume)
            this.resourceUtil.getContext().startService(this.currentIntent)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var resource: string = StringUtil.getInstance().EMPTY_STRING
            if (not jIsNil(this.currentSongSound)):
                resource = this.currentSongSound.getResource()
            PreLogUtil.putOE(jstr(this.commonStrings.EXCEPTION_LABEL) & jstr(resource), this, this.commonStrings.PROCESS, e)

method stop*(this: MusicManager) {.base.} =
        this.resourceUtil.getContext().stopService(this.currentIntent)

proc pause*(t: typedesc[MusicManager], activity: Activity, musicServiceClass: string) =
        let commonStateStrings: CommonStateStrings = CommonStateStrings.getInstance()
        let musicPauseIntent: Intent = newIntent(Context(JObject(activity)), musicServiceClass)
        musicPauseIntent.putExtra(commonStateStrings.ON_START_COMMAND, 1)
        activity.startService(musicPauseIntent)

proc resume*(t: typedesc[MusicManager], activity: Activity, musicServiceClass: string) =
        if AndroidServicesUtil.getInstance().isServiceRunning(musicServiceClass):
            let commonStateStrings: CommonStateStrings = CommonStateStrings.getInstance()
            let musicResumeIntent: Intent = newIntent(activity, musicServiceClass)
            musicResumeIntent.putExtra(commonStateStrings.ON_START_COMMAND, 2)
            activity.startService(musicResumeIntent)

when defined(jStaticCheck):
    proc jStaticCheckMusicManager() {.used.} =
        MusicManager.pause(default(Activity), default(string))
        MusicManager.resume(default(Activity), default(string))


