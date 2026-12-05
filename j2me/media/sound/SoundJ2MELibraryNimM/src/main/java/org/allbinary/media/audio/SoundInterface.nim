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
import javax/microedition/media/Player as PlayerModule
export PlayerModule

type
    SoundInterface* = ref object of JObject

proc newSoundInterface*(): SoundInterface = SoundInterface()



method getResource*(this: SoundInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getResource")

method getPlayerP*(this: SoundInterface): Player {.base, discardable.} =
        raise newJException("AbstractMethodError", "getPlayerP")

method init*(this: SoundInterface) {.base.} =
        raise newJException("AbstractMethodError", "init")

