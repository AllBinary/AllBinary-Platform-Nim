#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2002 AllBinary 
   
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
    DowngradeSound* = ref object of CompositeSound

proc newDowngradeSound*(): DowngradeSound
proc initDowngradeSound*(this: DowngradeSound)
proc getInstance*(t: typedesc[DowngradeSound]): Sound {.discardable.}


var DowngradeSound_soundInterfaceValue: Sound
var DowngradeSound_soundInterfaceSet = false
var DowngradeSound_soundInterfaceFailed = false
proc soundInterface*(t: typedesc[DowngradeSound]): Sound =
    if not DowngradeSound_soundInterfaceSet:
        DowngradeSound_soundInterfaceSet = true
        try:
            DowngradeSound_soundInterfaceValue = newDowngradeSound()
        except JException:
            DowngradeSound_soundInterfaceFailed = true
            raise
    elif DowngradeSound_soundInterfaceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class DowngradeSound")
    DowngradeSound_soundInterfaceValue
proc `soundInterface=`*(t: typedesc[DowngradeSound], value: Sound) =
    DowngradeSound_soundInterfaceSet = true
    DowngradeSound_soundInterfaceValue = value


proc initDowngradeSound*(this: DowngradeSound) =
        initCompositeSound(this, "resource:/wav/downgrade.wav")

proc newDowngradeSound*(): DowngradeSound =
    result = jnewNamed(DowngradeSound(), "org.allbinary.media.audio.DowngradeSound")
    initDowngradeSound(result)

proc getInstance*(t: typedesc[DowngradeSound]): Sound {.discardable.} =
        return DowngradeSound.soundInterface

when defined(jStaticCheck):
    proc jStaticCheckDowngradeSound() {.used.} =
        discard DowngradeSound.getInstance()
        discard DowngradeSound.soundInterface


when defined(jClinits):
    proc jclinitDowngradeSound*() =
        discard DowngradeSound.soundInterface


when declared(newDowngradeSoundHook0):
    newDowngradeSoundHook0 = proc (): CompositeSound = newDowngradeSound()

