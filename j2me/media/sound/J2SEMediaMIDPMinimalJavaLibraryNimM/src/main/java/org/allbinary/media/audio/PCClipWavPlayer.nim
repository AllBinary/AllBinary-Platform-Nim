#[
 
  AllBinary Open License Version 1
  Copyright (c) 2011 AllBinary
  
  By agreeing to this license you and any business entity you represent are
  legally bound to the AllBinary Open License Version 1 legal agreement.
  
  You may obtain the AllBinary Open License Version 1 legal agreement from
  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
  
  Created By: Travis Berthelot
   
]#
# Generated Code Do Not Modify
# package org.allbinary.media.audio

{.warning[UnusedImport]: off.}
import allbinary_java
import java/io/ByteArrayInputStream as ByteArrayInputStreamModule
export ByteArrayInputStreamModule
import java/io/InputStream as InputStreamModule
export InputStreamModule
import javax/microedition/media/Control as ControlModule
export ControlModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/microemu/midp/media/BasicPlayer as BasicPlayerModule
export BasicPlayerModule

type
    PCClipWavPlayer* = ref object of BasicPlayer
        logUtil*: LogUtil
        audioInputStream*: AudioInputStream
        clip*: Clip

converter jAsLineListener*(value: PCClipWavPlayer): LineListener = cast[LineListener](value)
proc newPCClipWavPlayer*(inputStream: InputStream): PCClipWavPlayer
proc initPCClipWavPlayer*(this: PCClipWavPlayer, inputStream: InputStream)
method close*(this: PCClipWavPlayer)
method close2*(this: PCClipWavPlayer) {.base.}
method getContentType*(this: PCClipWavPlayer): string {.discardable.}
method start*(this: PCClipWavPlayer)
method start2*(this: PCClipWavPlayer) {.base.}
method create*(this: PCClipWavPlayer, audioInputStream: AudioInputStream): Clip {.base, discardable.}
method stop*(this: PCClipWavPlayer)
method stop2*(this: PCClipWavPlayer) {.base.}
method getControl*(this: PCClipWavPlayer, controlType: string): Control {.discardable.}
method getControls*(this: PCClipWavPlayer): JArray[Control] {.discardable.}
method setVolume*(this: PCClipWavPlayer, leftVolume: int32, rightVolume: int32)
method getVolume*(this: PCClipWavPlayer): float32 {.base, discardable.}
method setVolumeF*(this: PCClipWavPlayer, volume: float32) {.base.}
method getDuration*(this: PCClipWavPlayer): int64 {.discardable.}
method update*(this: PCClipWavPlayer, event: LineEvent)

import org/allbinary/thread/ARunnable as ARunnableModule
export ARunnableModule
import javax/microedition/media/MediaException as MediaExceptionModule
export MediaExceptionModule
import javax/microedition/media/PlayerListener as PlayerListenerModule
export PlayerListenerModule
import org/allbinary/logic/NullUtil as NullUtilModule
export NullUtilModule
import org/allbinary/logic/communication/log/PreLogUtil as PreLogUtilModule
export PreLogUtilModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/thread/MusicThreadPool as MusicThreadPoolModule
export MusicThreadPoolModule
import org/allbinary/media/audio/NullAudioFormat as NullAudioFormatModule
export NullAudioFormatModule
import org/allbinary/media/audio/NullClip as NullClipModule
export NullClipModule
import org/microemu/midp/media/NullControl as NullControlModule
export NullControlModule


# Java field initializers run after the base initializer
proc initFieldsPCClipWavPlayer(this: PCClipWavPlayer) =
    this.logUtil = LogUtil.getInstance()
    
    
    discard

proc initPCClipWavPlayer*(this: PCClipWavPlayer, inputStream: InputStream) =
        initBasicPlayer(this)
        this.initFieldsPCClipWavPlayer()
        var audioInputStream: AudioInputStream = newAudioInputStream(newByteArrayInputStream(NullUtil.getInstance().NULL_BYTE_ARRAY), NullAudioFormat.NULL_AUDIO_FORMATStatic, 0)
        var clip: Clip = newNullClip()
        try:
            audioInputStream = AudioSystem.getAudioInputStream(inputStream)
            clip = this.create(audioInputStream)
            if (jIsNil(clip)):
                this.logUtil.put("Clip was null", this, this.commonStrings.CONSTRUCTOR, newJException("Exception", ""))
                raise newJException("RuntimeException", "")
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e)
        this.audioInputStream = audioInputStream
        this.clip = clip

proc newPCClipWavPlayer*(inputStream: InputStream): PCClipWavPlayer =
    result = PCClipWavPlayer()
    initPCClipWavPlayer(result, inputStream)

method close*(this: PCClipWavPlayer) =
        MusicThreadPool.getInstance().runTask(newARunnable() #[ Java anonymous class body: implement it as a named subclass
            
method run*(this: PCClipWavPlayer) =
                try:
                    this.close2()
                except CatchableError as jcaught:
                    let e = jToException(jcaught)
                    PreLogUtil.putOE(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e) ]#)

method close2*(this: PCClipWavPlayer) {.base.} =
        this.clip.drain()
        this.clip.flush()
        this.clip.close()

method getContentType*(this: PCClipWavPlayer): string {.discardable.} =
        return StringUtil.getInstance().EMPTY_STRING

method start*(this: PCClipWavPlayer) =
        MusicThreadPool.getInstance().runTask(newARunnable() #[ Java anonymous class body: implement it as a named subclass
            
method run*(this: PCClipWavPlayer) =
                try:
                    this.start2()
                except CatchableError as jcaught:
                    let e = jToException(jcaught)
                    PreLogUtil.putOE(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e) ]#)

method start2*(this: PCClipWavPlayer) {.base.} =
        this.clip.setFramePosition(0)
        this.clip.loop(this.getLoopCount())
        this.clip.start()
        jSuperStatement(procCall BasicPlayer(this).start())

method create*(this: PCClipWavPlayer, audioInputStream: AudioInputStream): Clip {.base, discardable.} =
        let clip: Clip = AudioSystem.getClip()
        clip.addLineListener(this)
        clip.open(audioInputStream)
        return clip

method stop*(this: PCClipWavPlayer) =
        MusicThreadPool.getInstance().runTask(newARunnable() #[ Java anonymous class body: implement it as a named subclass
            
method run*(this: PCClipWavPlayer) =
                try:
                    this.stop2()
                except CatchableError as jcaught:
                    let e = jToException(jcaught)
                    PreLogUtil.putOE(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e) ]#)

method stop2*(this: PCClipWavPlayer) {.base.} =
        this.clip.stop()
        jSuperStatement(procCall BasicPlayer(this).stop())

method getControl*(this: PCClipWavPlayer, controlType: string): Control {.discardable.} =
        return newNullControl()

method getControls*(this: PCClipWavPlayer): JArray[Control] {.discardable.} =
        return newJArray[Control](0, default(Control))

method setVolume*(this: PCClipWavPlayer, leftVolume: int32, rightVolume: int32) =
        this.setVolumeF((float32(leftVolume)) / 100.0'f32)

method getVolume*(this: PCClipWavPlayer): float32 {.base, discardable.} =
        let masterGainFloatControl: FloatControl = FloatControl(JObject(this.clip.getControl(FloatControl.Type.MASTER_GAIN)))
        return float32(jpow(10.0'f32, masterGainFloatControl.getValue() / 20.0'f32))

method setVolumeF*(this: PCClipWavPlayer, volume: float32) {.base.} =
        if volume < 0.0'f32 or volume > 1.0'f32:
            raise newJException("IllegalArgumentException", jstr("Volume: ") & jstr(volume))
        let masterGainFloatControl: FloatControl = FloatControl(JObject(this.clip.getControl(FloatControl.Type.MASTER_GAIN)))
        masterGainFloatControl.setValue(20.0'f32 * float32(jlog10(volume)))

method getDuration*(this: PCClipWavPlayer): int64 {.discardable.} =
        return this.clip.getMicrosecondLength() div 1000'i64

method update*(this: PCClipWavPlayer, event: LineEvent) =
        if event.getType().equals(LineEvent.Type.STOP):
            let size: int32 = this.listenersList.size()
            block:
                var index: int32 = 0
                while index < size:
                    defer: index = index +% 1
                    var listener: PlayerListener = PlayerListener(JObject(this.listenersList.get(size)))
                    listener.playerUpdate(this, PlayerListener.END_OF_MEDIA, nil)

when declared(newPCClipWavPlayerHook1):
    newPCClipWavPlayerHook1 = proc (inputStream: InputStream): BasicPlayer = newPCClipWavPlayer(inputStream)

