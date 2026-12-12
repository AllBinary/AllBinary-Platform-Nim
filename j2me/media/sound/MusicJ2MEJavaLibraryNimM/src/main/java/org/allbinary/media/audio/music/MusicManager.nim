# Generated Code Do Not Modify
# package org.allbinary.media.audio.music

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Thread as ThreadModule
export ThreadModule
import javax/microedition/media/PlayerListener as PlayerListenerModule
export PlayerListenerModule
import org/allbinary/media/audio/PlayerStateUtil as PlayerStateUtilModule
export PlayerStateUtilModule
import org/allbinary/media/audio/Sound as SoundModule
export SoundModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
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
import org/allbinary/media/audio/music/MusicManagerPlayerListener as MusicManagerPlayerListenerModule
export MusicManagerPlayerListenerModule

type
    MusicManager* = ref object of JObject
        commonStrings*: CommonStrings
        commonSeps*: CommonSeps
        basicArrayListUtil*: BasicArrayListUtil
        gameTickTimeDelayHelper*: GameTickTimeDelayHelper
        playerStateUtil*: PlayerStateUtil
        timeDelayHelper*: TimeDelayHelper
        playerListener*: PlayerListener
        PLAY*: string
        SONG*: string
        NEXT_SONG*: string
        STOPPING*: string
        ENDING*: string
        WAITING_FOR_MEDIA_TO_END*: string
        ALREADY_PLAYING*: string
        ALREADY_ENDED*: string
        songList*: BasicArrayList
        currentSongSound*: Sound
        nextSongSound*: Sound
        reset*: bool
        noDuration*: bool
        stopped*: bool

proc newMusicManager*(musicServiceClass: string, songList: BasicArrayList): MusicManager
proc initMusicManager*(this: MusicManager, musicServiceClass: string, songList: BasicArrayList)
method startNewSong*(this: MusicManager) {.base.}
method nextSong*(this: MusicManager, nextSongSound: Sound, leftVolume: int32, rightVolume: int32) {.base.}
method reset*(this: MusicManager) {.base.}
method process*(this: MusicManager) {.base.}
method waitForStateChange*(this: MusicManager, endingCurrentSongSound: Sound, startingCurrentSongSound: Sound) {.base.}
method stop*(this: MusicManager) {.base.}

import javax/microedition/media/Player as PlayerModule
export PlayerModule
import org/allbinary/AvianUtil as AvianUtilModule
export AvianUtilModule
import org/allbinary/logic/communication/log/PreLogUtil as PreLogUtilModule
export PreLogUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/media/audio/NoSound as NoSoundModule
export NoSoundModule
import org/allbinary/string/CommonLabels as CommonLabelsModule
export CommonLabelsModule
import org/allbinary/time/GameTickTimeDelayHelperFactory as GameTickTimeDelayHelperFactoryModule
export GameTickTimeDelayHelperFactoryModule


# Java field initializers run after the base initializer
proc initFieldsMusicManager(this: MusicManager) =
    this.commonStrings = CommonStrings.getInstance()
    this.commonSeps = CommonSeps.getInstance()
    this.basicArrayListUtil = BasicArrayListUtil.getInstance()
    this.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance()
    this.playerStateUtil = PlayerStateUtil.getInstance()
    this.timeDelayHelper = newTimeDelayHelper(0)
    this.playerListener = newMusicManagerPlayerListener(this, this)
    this.PLAY = "Play "
    this.SONG = " for: "
    this.NEXT_SONG = jstr(CommonLabels.getInstance().NEXT) & jstr(" Song: ")
    this.STOPPING = "Stopping Current Song: "
    this.ENDING = "Ending Current Song: "
    this.WAITING_FOR_MEDIA_TO_END = "Waiting for media to end"
    this.ALREADY_PLAYING = "Already Playing: "
    this.ALREADY_ENDED = "Last Song already ended: "
    
    this.currentSongSound = NoSound.getInstance()
    this.nextSongSound = NoSound.getInstance()
    this.reset = false
    this.noDuration = false
    this.stopped = true
    discard

proc initMusicManager*(this: MusicManager, musicServiceClass: string, songList: BasicArrayList) =
        this.initFieldsMusicManager()
        this.songList = songList

proc newMusicManager*(musicServiceClass: string, songList: BasicArrayList): MusicManager =
    result = jnewNamed(MusicManager(), "org.allbinary.media.audio.music.MusicManager")
    initMusicManager(result, musicServiceClass, songList)

method startNewSong*(this: MusicManager) {.base.} =
        if (jSame(this.nextSongSound, NoSound.getInstance())):
            let randomSongSound: Sound = Sound(JObject(this.basicArrayListUtil.getRandom(this.songList)))
            this.nextSong(randomSongSound, 0, 0)
        this.process()

method nextSong*(this: MusicManager, nextSongSound: Sound, leftVolume: int32, rightVolume: int32) {.base.} =
        PreLogUtil.put(newStringMaker().append(this.NEXT_SONG).append(nextSongSound.getResource()).toString(), this, this.commonStrings.PROCESS)
        this.nextSongSound = nextSongSound
        this.reset()
        this.stopped = false

method reset*(this: MusicManager) {.base.} =
        this.reset = true

method process*(this: MusicManager) {.base.} =
        try:
            if this.stopped:
                return
            if this.songList.size() == 0:
                return
            if (this.timeDelayHelper.isTime(this.gameTickTimeDelayHelper.startTime) and (not this.noDuration)) or this.reset:
                this.reset = false
                this.noDuration = false
                let endingCurrentSongSound: Sound = this.currentSongSound
                let nextSongSound: Sound = this.nextSongSound
                this.nextSongSound = NoSound.getInstance()
                if (jSame(nextSongSound, NoSound.getInstance())):
                    this.currentSongSound = Sound(JObject(BasicArrayListUtil.getInstance().getRandom(this.songList)))
                    discard
                else:
                    this.currentSongSound = nextSongSound
                let startingCurrentSongSound: Sound = this.currentSongSound
                let duration: int64 = int64(this.currentSongSound.getDuration())
                this.timeDelayHelper.delay = jToInt32(duration)
                if duration <= 0'i64:
                    let NO_DURATION_FOR: string = "No Duration for: "
                    PreLogUtil.put(newStringMaker().append(NO_DURATION_FOR).append(this.currentSongSound.getResource()).toString(), this, this.commonStrings.PROCESS)
                    this.currentSongSound.getPlayerP().addPlayerListener(this.playerListener)
                    this.noDuration = true
                if (not jSame(endingCurrentSongSound, NoSound.getInstance())):
                    if endingCurrentSongSound == startingCurrentSongSound and endingCurrentSongSound.getPlayerP().getState() == Player.STARTED:
                        PreLogUtil.put(newStringMaker().append(this.ALREADY_PLAYING).append(endingCurrentSongSound.getResource()).toString(), this, this.commonStrings.PROCESS)
                        PreLogUtil.put(newStringMaker().append(this.STOPPING).append(endingCurrentSongSound.getResource()).append(this.SONG).appendlong(duration).toString(), this, this.commonStrings.PROCESS)
                        endingCurrentSongSound.getPlayerP().stop()
                        this.waitForStateChange(endingCurrentSongSound, startingCurrentSongSound)
                        discard
                    else:
                        if endingCurrentSongSound.getPlayerP().getState() == Player.STARTED:
                            PreLogUtil.put(newStringMaker().append(this.STOPPING).append(endingCurrentSongSound.getResource()).append(this.SONG).appendlong(duration).toString(), this, this.commonStrings.PROCESS)
                            endingCurrentSongSound.getPlayerP().stop()
                            this.waitForStateChange(endingCurrentSongSound, startingCurrentSongSound)
                            discard
                        else:
                            PreLogUtil.put(newStringMaker().append(this.ALREADY_ENDED).append(this.PLAY).append(startingCurrentSongSound.getResource()).toString(), this, this.commonStrings.PROCESS)
                            if AvianUtil.isAvian():
                                endingCurrentSongSound.getPlayerP().stop()
                                startingCurrentSongSound.getPlayerP().stop()
                            startingCurrentSongSound.getPlayerP().start()
                else:
                    PreLogUtil.put(newStringMaker().append(this.PLAY).append(this.currentSongSound.getResource()).append(this.SONG).appendlong(duration).toString(), this, this.commonStrings.PROCESS)
                    this.currentSongSound.getPlayerP().start()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var resource: string = StringUtil.getInstance().EMPTY_STRING
            if (not jSame(this.currentSongSound, NoSound.getInstance())):
                resource = this.currentSongSound.getResource()
            PreLogUtil.putOE(jstr(this.commonStrings.EXCEPTION_LABEL) & jstr(resource), this, this.commonStrings.PROCESS, e)

method waitForStateChange*(this: MusicManager, endingCurrentSongSound: Sound, startingCurrentSongSound: Sound) {.base.} =
        while endingCurrentSongSound.getPlayerP().getState() == Player.STARTED:
            PreLogUtil.put(this.WAITING_FOR_MEDIA_TO_END, this, this.commonStrings.PROCESS)
            JThread.sleep(100)
        PreLogUtil.put(newStringMaker().append(this.playerStateUtil.convert(endingCurrentSongSound.getPlayerP().getState())).append(this.commonSeps.SPACE).append(this.PLAY).append(startingCurrentSongSound.getResource()).toString(), this, this.commonStrings.PROCESS)
        startingCurrentSongSound.getPlayerP().start()

method stop*(this: MusicManager) {.base.} =
        try:
            let currentSongSound: Sound = this.currentSongSound
            if (not jSame(currentSongSound, NoSound.getInstance())):
                this.stopped = true
                PreLogUtil.put(newStringMaker().append(this.ENDING).append(currentSongSound.getResource()).toString(), this, this.commonStrings.PROCESS)
                currentSongSound.getPlayerP().stop()
            this.timeDelayHelper.setStartTime(0)
            PreLogUtil.put(newStringMaker().append(this.commonStrings.END).append(StringUtil.getInstance().toString(currentSongSound)).toString(), this, this.commonStrings.END)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var resource: string = StringUtil.getInstance().EMPTY_STRING
            if (not jSame(this.currentSongSound, NoSound.getInstance())):
                resource = this.currentSongSound.getResource()
            PreLogUtil.putOE(jstr(this.commonStrings.EXCEPTION_LABEL) & jstr(resource), this, this.commonStrings.END, e)

