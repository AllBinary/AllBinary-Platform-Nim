#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2025 AllBinary 
   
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
import java/io/IOException as IOExceptionModule
export IOExceptionModule
import org/allbinary/media/audio/NullJ2SEControl as NullJ2SEControlModule
export NullJ2SEControlModule

type
    NullClip* = ref object of Clip

proc newNullClip*(): NullClip
method open*(this: NullClip, format: AudioFormat, data: JArray[int8], offset: int32, bufferSize: int32)
method open*(this: NullClip, stream: AudioInputStream)
method getFrameLength*(this: NullClip): int32 {.discardable.}
method getMicrosecondLength*(this: NullClip): int64 {.discardable.}
method setFramePosition*(this: NullClip, frames: int32)
method setMicrosecondPosition*(this: NullClip, microseconds: int64)
method setLoopPoints*(this: NullClip, start: int32, `end`: int32)
method loop*(this: NullClip, count: int32)
method drain*(this: NullClip)
method flush*(this: NullClip)
method start*(this: NullClip)
method stop*(this: NullClip)
method isRunning*(this: NullClip): bool {.discardable.}
method isActive*(this: NullClip): bool {.discardable.}
method getFormat*(this: NullClip): AudioFormat {.discardable.}
method getBufferSize*(this: NullClip): int32 {.discardable.}
method available*(this: NullClip): int32 {.discardable.}
method getFramePosition*(this: NullClip): int32 {.discardable.}
method getLongFramePosition*(this: NullClip): int64 {.discardable.}
method getMicrosecondPosition*(this: NullClip): int64 {.discardable.}
method getLevel*(this: NullClip): float32 {.discardable.}
method getLineInfo*(this: NullClip): Info {.discardable.}
method open*(this: NullClip)
method close*(this: NullClip)
method isOpen*(this: NullClip): bool {.discardable.}
method getControls*(this: NullClip): JArray[Control] {.discardable.}
method isControlSupported*(this: NullClip, control: Type): bool {.discardable.}
method getControl*(this: NullClip, control: Type): Control {.discardable.}
method addLineListener*(this: NullClip, listener: LineListener)
method removeLineListener*(this: NullClip, listener: LineListener)

import org/allbinary/media/audio/NullAudioFormat as NullAudioFormatModule
export NullAudioFormatModule

var NullClip_NULL_CONTROLValue: NullJ2SEControl
var NullClip_NULL_CONTROLSet = false
proc NULL_CONTROL*(t: typedesc[NullClip]): NullJ2SEControl =
    if not NullClip_NULL_CONTROLSet:
        NullClip_NULL_CONTROLSet = true
        NullClip_NULL_CONTROLValue = newNullJ2SEControl(BooleanControl.Type.MUTE)
    NullClip_NULL_CONTROLValue

proc initNullClip*(this: NullClip) =
    discard

proc newNullClip*(): NullClip =
    result = NullClip()
    initNullClip(result)

method open*(this: NullClip, format: AudioFormat, data: JArray[int8], offset: int32, bufferSize: int32) =
        discard

method open*(this: NullClip, stream: AudioInputStream) =
        discard

method getFrameLength*(this: NullClip): int32 {.discardable.} =
        return 0

method getMicrosecondLength*(this: NullClip): int64 {.discardable.} =
        return 0'i64

method setFramePosition*(this: NullClip, frames: int32) =
        discard

method setMicrosecondPosition*(this: NullClip, microseconds: int64) =
        discard

method setLoopPoints*(this: NullClip, start: int32, `end`: int32) =
        discard

method loop*(this: NullClip, count: int32) =
        discard

method drain*(this: NullClip) =
        discard

method flush*(this: NullClip) =
        discard

method start*(this: NullClip) =
        discard

method stop*(this: NullClip) =
        discard

method isRunning*(this: NullClip): bool {.discardable.} =
        return false

method isActive*(this: NullClip): bool {.discardable.} =
        return false

method getFormat*(this: NullClip): AudioFormat {.discardable.} =
        return NullAudioFormat.NULL_AUDIO_FORMATStatic

method getBufferSize*(this: NullClip): int32 {.discardable.} =
        return 0

method available*(this: NullClip): int32 {.discardable.} =
        return 0

method getFramePosition*(this: NullClip): int32 {.discardable.} =
        return 0

method getLongFramePosition*(this: NullClip): int64 {.discardable.} =
        return 0'i64

method getMicrosecondPosition*(this: NullClip): int64 {.discardable.} =
        return 0'i64

method getLevel*(this: NullClip): float32 {.discardable.} =
        return 0.0'f32

method getLineInfo*(this: NullClip): Info {.discardable.} =
        return newInfo(jClassName(this), NullAudioFormat.NULL_AUDIO_FORMATStatic)

method open*(this: NullClip) =
        discard

method close*(this: NullClip) =
        discard

method isOpen*(this: NullClip): bool {.discardable.} =
        return false

method getControls*(this: NullClip): JArray[Control] {.discardable.} =
        return newJArray[Control](0, default(Control))

method isControlSupported*(this: NullClip, control: Type): bool {.discardable.} =
        return false

method getControl*(this: NullClip, control: Type): Control {.discardable.} =
        return NullClip.NULL_CONTROL

method addLineListener*(this: NullClip, listener: LineListener) =
        discard

method removeLineListener*(this: NullClip, listener: LineListener) =
        discard

