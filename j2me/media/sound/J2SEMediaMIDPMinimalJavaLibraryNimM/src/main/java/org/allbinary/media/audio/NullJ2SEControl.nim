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
import javax/sound/sampled/Control/Type as TypeModule
export TypeModule
import javax/sound/sampled/SampledControl as SampledControlModule
export SampledControlModule

type
    NullJ2SEControl* = ref object of SampledControl

proc newNullJ2SEControl*(`type`: Type): NullJ2SEControl
proc initNullJ2SEControl*(this: NullJ2SEControl, `type`: Type)



proc initNullJ2SEControl*(this: NullJ2SEControl, `type`: Type) =
        initSampledControl(this, `type`)

proc newNullJ2SEControl*(`type`: Type): NullJ2SEControl =
    result = jnewNamed(NullJ2SEControl(), "org.allbinary.media.audio.NullJ2SEControl")
    initNullJ2SEControl(result, `type`)

when declared(newNullJ2SEControlHook1):
    newNullJ2SEControlHook1 = proc (`type`: Type): SampledControl = newNullJ2SEControl(`type`)

