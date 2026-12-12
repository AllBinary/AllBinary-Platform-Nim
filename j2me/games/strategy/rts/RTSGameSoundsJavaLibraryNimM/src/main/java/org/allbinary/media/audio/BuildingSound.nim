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
    BuildingSound* = ref object of CompositeSound

proc newBuildingSound*(): BuildingSound
proc initBuildingSound*(this: BuildingSound)
proc getInstance*(t: typedesc[BuildingSound]): Sound {.discardable.}


var BuildingSound_soundInterfaceValue: Sound
var BuildingSound_soundInterfaceSet = false
var BuildingSound_soundInterfaceFailed = false
proc soundInterface*(t: typedesc[BuildingSound]): Sound =
    if not BuildingSound_soundInterfaceSet:
        BuildingSound_soundInterfaceSet = true
        try:
            BuildingSound_soundInterfaceValue = newBuildingSound()
        except JException:
            BuildingSound_soundInterfaceFailed = true
            raise
    elif BuildingSound_soundInterfaceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BuildingSound")
    BuildingSound_soundInterfaceValue
proc `soundInterface=`*(t: typedesc[BuildingSound], value: Sound) =
    BuildingSound_soundInterfaceSet = true
    BuildingSound_soundInterfaceValue = value


proc initBuildingSound*(this: BuildingSound) =
        initCompositeSound(this, "resource:/wav/building.wav")

proc newBuildingSound*(): BuildingSound =
    result = jnewNamed(BuildingSound(), "org.allbinary.media.audio.BuildingSound")
    initBuildingSound(result)

proc getInstance*(t: typedesc[BuildingSound]): Sound {.discardable.} =
        return BuildingSound.soundInterface

when defined(jStaticCheck):
    proc jStaticCheckBuildingSound() {.used.} =
        discard BuildingSound.getInstance()
        discard BuildingSound.soundInterface


when defined(jClinits):
    proc jclinitBuildingSound*() =
        discard BuildingSound.soundInterface


when declared(newBuildingSoundHook0):
    newBuildingSoundHook0 = proc (): CompositeSound = newBuildingSound()

