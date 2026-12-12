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
    AttackSound* = ref object of CompositeSound

proc newAttackSound*(): AttackSound
proc initAttackSound*(this: AttackSound)
proc getInstance*(t: typedesc[AttackSound]): Sound {.discardable.}


var AttackSound_soundInterfaceValue: Sound
var AttackSound_soundInterfaceSet = false
var AttackSound_soundInterfaceFailed = false
proc soundInterface*(t: typedesc[AttackSound]): Sound =
    if not AttackSound_soundInterfaceSet:
        AttackSound_soundInterfaceSet = true
        try:
            AttackSound_soundInterfaceValue = newAttackSound()
        except JException:
            AttackSound_soundInterfaceFailed = true
            raise
    elif AttackSound_soundInterfaceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AttackSound")
    AttackSound_soundInterfaceValue
proc `soundInterface=`*(t: typedesc[AttackSound], value: Sound) =
    AttackSound_soundInterfaceSet = true
    AttackSound_soundInterfaceValue = value


proc initAttackSound*(this: AttackSound) =
        initCompositeSound(this, "resource:/wav/attack.wav")

proc newAttackSound*(): AttackSound =
    result = jnewNamed(AttackSound(), "org.allbinary.media.audio.AttackSound")
    initAttackSound(result)

proc getInstance*(t: typedesc[AttackSound]): Sound {.discardable.} =
        return AttackSound.soundInterface

when defined(jStaticCheck):
    proc jStaticCheckAttackSound() {.used.} =
        discard AttackSound.getInstance()
        discard AttackSound.soundInterface


when defined(jClinits):
    proc jclinitAttackSound*() =
        discard AttackSound.soundInterface


when declared(newAttackSoundHook0):
    newAttackSoundHook0 = proc (): CompositeSound = newAttackSound()

