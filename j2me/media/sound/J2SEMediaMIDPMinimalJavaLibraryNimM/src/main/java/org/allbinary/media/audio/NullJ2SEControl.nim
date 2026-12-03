#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2025 AllBinary 
   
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
import org/allbinary/media/audio/Type as TypeModule
export TypeModule

type
    NullJ2SEControl* = ref object of Control

proc newNullJ2SEControl*(`type`: Type): NullJ2SEControl
proc initNullJ2SEControl*(this: NullJ2SEControl, `type`: Type)



proc initNullJ2SEControl*(this: NullJ2SEControl, `type`: Type) =
        initControl(this, `type`)

proc newNullJ2SEControl*(`type`: Type): NullJ2SEControl =
    result = NullJ2SEControl()
    initNullJ2SEControl(result, `type`)

when declared(newNullJ2SEControlHook1):
    newNullJ2SEControlHook1 = proc (`type`: Type): Control = newNullJ2SEControl(`type`)

