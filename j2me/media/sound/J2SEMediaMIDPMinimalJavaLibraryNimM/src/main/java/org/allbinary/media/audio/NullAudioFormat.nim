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
import javax/sound/sampled/AudioFormat as AudioFormatModule
export AudioFormatModule

type
    NullAudioFormat* = ref object of JObject

proc newNullAudioFormat*(): NullAudioFormat


var NullAudioFormat_NULL_AUDIO_FORMATStaticValue: AudioFormat
var NullAudioFormat_NULL_AUDIO_FORMATStaticSet = false
var NullAudioFormat_NULL_AUDIO_FORMATStaticFailed = false
proc NULL_AUDIO_FORMATStatic*(t: typedesc[NullAudioFormat]): AudioFormat =
    if not NullAudioFormat_NULL_AUDIO_FORMATStaticSet:
        NullAudioFormat_NULL_AUDIO_FORMATStaticSet = true
        try:
            NullAudioFormat_NULL_AUDIO_FORMATStaticValue = newAudioFormat(AudioFormatEncoding.PCM_UNSIGNED, 0.0'f32, 0, 0, 0, 0.0'f32, false)
        except JException:
            NullAudioFormat_NULL_AUDIO_FORMATStaticFailed = true
            raise
    elif NullAudioFormat_NULL_AUDIO_FORMATStaticFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class NullAudioFormat")
    NullAudioFormat_NULL_AUDIO_FORMATStaticValue


proc initNullAudioFormat*(this: NullAudioFormat) =
    discard

proc newNullAudioFormat*(): NullAudioFormat =
    result = jnewNamed(NullAudioFormat(), "org.allbinary.media.audio.NullAudioFormat")
    initNullAudioFormat(result)

when defined(jStaticCheck):
    proc jStaticCheckNullAudioFormat() {.used.} =
        discard NullAudioFormat.NULL_AUDIO_FORMATStatic


when defined(jClinits):
    proc jclinitNullAudioFormat*() =
        discard NullAudioFormat.NULL_AUDIO_FORMATStatic


