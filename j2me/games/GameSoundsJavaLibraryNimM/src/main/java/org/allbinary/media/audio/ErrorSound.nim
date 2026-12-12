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
import org/allbinary/media/audio/CompositeSound as CompositeSoundModule
export CompositeSoundModule
import org/allbinary/media/audio/Sound as SoundModule
export SoundModule

type
    ErrorSound* = ref object of CompositeSound

proc newErrorSound*(): ErrorSound
proc initErrorSound*(this: ErrorSound)
proc getInstance*(t: typedesc[ErrorSound]): Sound {.discardable.}


var ErrorSound_soundInterfaceValue: Sound
var ErrorSound_soundInterfaceSet = false
var ErrorSound_soundInterfaceFailed = false
proc soundInterface*(t: typedesc[ErrorSound]): Sound =
    if not ErrorSound_soundInterfaceSet:
        ErrorSound_soundInterfaceSet = true
        try:
            ErrorSound_soundInterfaceValue = newErrorSound()
        except JException:
            ErrorSound_soundInterfaceFailed = true
            raise
    elif ErrorSound_soundInterfaceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ErrorSound")
    ErrorSound_soundInterfaceValue
proc `soundInterface=`*(t: typedesc[ErrorSound], value: Sound) =
    ErrorSound_soundInterfaceSet = true
    ErrorSound_soundInterfaceValue = value


proc initErrorSound*(this: ErrorSound) =
        initCompositeSound(this, "resource:/wav/error.wav")

proc newErrorSound*(): ErrorSound =
    result = jnewNamed(ErrorSound(), "org.allbinary.media.audio.ErrorSound")
    initErrorSound(result)

proc getInstance*(t: typedesc[ErrorSound]): Sound {.discardable.} =
        return ErrorSound.soundInterface

when defined(jStaticCheck):
    proc jStaticCheckErrorSound() {.used.} =
        discard ErrorSound.getInstance()
        discard ErrorSound.soundInterface


when defined(jClinits):
    proc jclinitErrorSound*() =
        discard ErrorSound.soundInterface


when declared(newErrorSoundHook0):
    newErrorSoundHook0 = proc (): CompositeSound = newErrorSound()

