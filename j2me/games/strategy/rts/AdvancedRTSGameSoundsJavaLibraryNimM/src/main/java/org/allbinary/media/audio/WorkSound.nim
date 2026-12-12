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
    WorkSound* = ref object of CompositeSound

proc newWorkSound*(): WorkSound
proc initWorkSound*(this: WorkSound)
proc getInstance*(t: typedesc[WorkSound]): Sound {.discardable.}


var WorkSound_soundInterfaceValue: Sound
var WorkSound_soundInterfaceSet = false
var WorkSound_soundInterfaceFailed = false
proc soundInterface*(t: typedesc[WorkSound]): Sound =
    if not WorkSound_soundInterfaceSet:
        WorkSound_soundInterfaceSet = true
        try:
            WorkSound_soundInterfaceValue = newWorkSound()
        except JException:
            WorkSound_soundInterfaceFailed = true
            raise
    elif WorkSound_soundInterfaceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class WorkSound")
    WorkSound_soundInterfaceValue
proc `soundInterface=`*(t: typedesc[WorkSound], value: Sound) =
    WorkSound_soundInterfaceSet = true
    WorkSound_soundInterfaceValue = value


proc initWorkSound*(this: WorkSound) =
        initCompositeSound(this, "resource:/wav/work.wav")

proc newWorkSound*(): WorkSound =
    result = jnewNamed(WorkSound(), "org.allbinary.media.audio.WorkSound")
    initWorkSound(result)

proc getInstance*(t: typedesc[WorkSound]): Sound {.discardable.} =
        return WorkSound.soundInterface

when defined(jStaticCheck):
    proc jStaticCheckWorkSound() {.used.} =
        discard WorkSound.getInstance()
        discard WorkSound.soundInterface


when defined(jClinits):
    proc jclinitWorkSound*() =
        discard WorkSound.soundInterface


when declared(newWorkSoundHook0):
    newWorkSoundHook0 = proc (): CompositeSound = newWorkSound()

