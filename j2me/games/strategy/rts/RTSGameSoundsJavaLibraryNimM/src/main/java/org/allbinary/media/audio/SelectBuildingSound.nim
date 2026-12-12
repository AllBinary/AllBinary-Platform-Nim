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
    SelectBuildingSound* = ref object of CompositeSound

proc newSelectBuildingSound*(): SelectBuildingSound
proc initSelectBuildingSound*(this: SelectBuildingSound)
proc getInstance*(t: typedesc[SelectBuildingSound]): Sound {.discardable.}


var SelectBuildingSound_soundInterfaceValue: Sound
var SelectBuildingSound_soundInterfaceSet = false
var SelectBuildingSound_soundInterfaceFailed = false
proc soundInterface*(t: typedesc[SelectBuildingSound]): Sound =
    if not SelectBuildingSound_soundInterfaceSet:
        SelectBuildingSound_soundInterfaceSet = true
        try:
            SelectBuildingSound_soundInterfaceValue = newSelectBuildingSound()
        except JException:
            SelectBuildingSound_soundInterfaceFailed = true
            raise
    elif SelectBuildingSound_soundInterfaceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class SelectBuildingSound")
    SelectBuildingSound_soundInterfaceValue
proc `soundInterface=`*(t: typedesc[SelectBuildingSound], value: Sound) =
    SelectBuildingSound_soundInterfaceSet = true
    SelectBuildingSound_soundInterfaceValue = value


proc initSelectBuildingSound*(this: SelectBuildingSound) =
        initCompositeSound(this, "resource:/wav/select_building.wav")

proc newSelectBuildingSound*(): SelectBuildingSound =
    result = jnewNamed(SelectBuildingSound(), "org.allbinary.media.audio.SelectBuildingSound")
    initSelectBuildingSound(result)

proc getInstance*(t: typedesc[SelectBuildingSound]): Sound {.discardable.} =
        return SelectBuildingSound.soundInterface

when defined(jStaticCheck):
    proc jStaticCheckSelectBuildingSound() {.used.} =
        discard SelectBuildingSound.getInstance()
        discard SelectBuildingSound.soundInterface


when defined(jClinits):
    proc jclinitSelectBuildingSound*() =
        discard SelectBuildingSound.soundInterface


when declared(newSelectBuildingSoundHook0):
    newSelectBuildingSoundHook0 = proc (): CompositeSound = newSelectBuildingSound()

