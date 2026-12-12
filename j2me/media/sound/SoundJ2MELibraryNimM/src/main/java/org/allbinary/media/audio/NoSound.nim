#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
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
import org/allbinary/media/audio/Sound as SoundModule
export SoundModule

type
    NoSound* = ref object of Sound

proc newNoSound*(): NoSound
proc initNoSound*(this: NoSound)
proc getInstance*(t: typedesc[NoSound]): NoSound {.discardable.}

import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/media/audio/NoPlayer as NoPlayerModule
export NoPlayerModule

var NoSound_instanceValue: NoSound
var NoSound_instanceSet = false
var NoSound_instanceFailed = false
proc instance*(t: typedesc[NoSound]): NoSound =
    if not NoSound_instanceSet:
        NoSound_instanceSet = true
        try:
            NoSound_instanceValue = newNoSound()
        except JException:
            NoSound_instanceFailed = true
            raise
    elif NoSound_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class NoSound")
    NoSound_instanceValue


proc getInstance*(t: typedesc[NoSound]): NoSound {.discardable.} =
        return NoSound.instance

proc initNoSound*(this: NoSound) =
        initSound(this, StringUtil.getInstance().EMPTY_STRING)
        this.setPlayerP(NoPlayer.NO_PLAYERStatic)

proc newNoSound*(): NoSound =
    result = jnewNamed(NoSound(), "org.allbinary.media.audio.NoSound")
    initNoSound(result)

when defined(jStaticCheck):
    proc jStaticCheckNoSound() {.used.} =
        discard NoSound.getInstance()
        discard NoSound.instance


when defined(jClinits):
    proc jclinitNoSound*() =
        discard NoSound.instance


when declared(newNoSoundHook0):
    newNoSoundHook0 = proc (): Sound = newNoSound()

