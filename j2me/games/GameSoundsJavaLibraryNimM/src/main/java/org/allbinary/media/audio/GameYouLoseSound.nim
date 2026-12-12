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

#Use 8hz16bitmono for most J2ME
type
    GameYouLoseSound* = ref object of CompositeSound

proc newGameYouLoseSound*(): GameYouLoseSound
proc initGameYouLoseSound*(this: GameYouLoseSound)
proc getInstance*(t: typedesc[GameYouLoseSound]): Sound {.discardable.}


var GameYouLoseSound_soundInterfaceValue: Sound
var GameYouLoseSound_soundInterfaceSet = false
var GameYouLoseSound_soundInterfaceFailed = false
proc soundInterface*(t: typedesc[GameYouLoseSound]): Sound =
    if not GameYouLoseSound_soundInterfaceSet:
        GameYouLoseSound_soundInterfaceSet = true
        try:
            GameYouLoseSound_soundInterfaceValue = newGameYouLoseSound()
        except JException:
            GameYouLoseSound_soundInterfaceFailed = true
            raise
    elif GameYouLoseSound_soundInterfaceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GameYouLoseSound")
    GameYouLoseSound_soundInterfaceValue
proc `soundInterface=`*(t: typedesc[GameYouLoseSound], value: Sound) =
    GameYouLoseSound_soundInterfaceSet = true
    GameYouLoseSound_soundInterfaceValue = value


proc initGameYouLoseSound*(this: GameYouLoseSound) =
        initCompositeSound(this, "resource:/wav/youlose.wav")

proc newGameYouLoseSound*(): GameYouLoseSound =
    result = jnewNamed(GameYouLoseSound(), "org.allbinary.media.audio.GameYouLoseSound")
    initGameYouLoseSound(result)

proc getInstance*(t: typedesc[GameYouLoseSound]): Sound {.discardable.} =
        return GameYouLoseSound.soundInterface

when defined(jStaticCheck):
    proc jStaticCheckGameYouLoseSound() {.used.} =
        discard GameYouLoseSound.getInstance()
        discard GameYouLoseSound.soundInterface


when defined(jClinits):
    proc jclinitGameYouLoseSound*() =
        discard GameYouLoseSound.soundInterface


when declared(newGameYouLoseSoundHook0):
    newGameYouLoseSoundHook0 = proc (): CompositeSound = newGameYouLoseSound()

