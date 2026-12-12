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
    UpgradeSound* = ref object of CompositeSound

proc newUpgradeSound*(): UpgradeSound
proc initUpgradeSound*(this: UpgradeSound)
proc getInstance*(t: typedesc[UpgradeSound]): Sound {.discardable.}


var UpgradeSound_soundInterfaceValue: Sound
var UpgradeSound_soundInterfaceSet = false
var UpgradeSound_soundInterfaceFailed = false
proc soundInterface*(t: typedesc[UpgradeSound]): Sound =
    if not UpgradeSound_soundInterfaceSet:
        UpgradeSound_soundInterfaceSet = true
        try:
            UpgradeSound_soundInterfaceValue = newUpgradeSound()
        except JException:
            UpgradeSound_soundInterfaceFailed = true
            raise
    elif UpgradeSound_soundInterfaceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UpgradeSound")
    UpgradeSound_soundInterfaceValue
proc `soundInterface=`*(t: typedesc[UpgradeSound], value: Sound) =
    UpgradeSound_soundInterfaceSet = true
    UpgradeSound_soundInterfaceValue = value


proc initUpgradeSound*(this: UpgradeSound) =
        initCompositeSound(this, "resource:/wav/upgrade.wav")

proc newUpgradeSound*(): UpgradeSound =
    result = jnewNamed(UpgradeSound(), "org.allbinary.media.audio.UpgradeSound")
    initUpgradeSound(result)

proc getInstance*(t: typedesc[UpgradeSound]): Sound {.discardable.} =
        return UpgradeSound.soundInterface

when defined(jStaticCheck):
    proc jStaticCheckUpgradeSound() {.used.} =
        discard UpgradeSound.getInstance()
        discard UpgradeSound.soundInterface


when defined(jClinits):
    proc jclinitUpgradeSound*() =
        discard UpgradeSound.soundInterface


when declared(newUpgradeSoundHook0):
    newUpgradeSoundHook0 = proc (): CompositeSound = newUpgradeSound()

