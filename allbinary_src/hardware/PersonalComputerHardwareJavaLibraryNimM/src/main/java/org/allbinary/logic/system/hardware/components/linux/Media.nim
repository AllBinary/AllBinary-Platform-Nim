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
# package org.allbinary.logic.system.hardware.components.linux

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/system/hardware/components/interfaces/HardwareComponentInterface as HardwareComponentInterfaceModule
export HardwareComponentInterfaceModule
import org/allbinary/logic/system/hardware/components/interfaces/MediaInterface as MediaInterfaceModule
export MediaInterfaceModule

type
    Media* = ref object of HardwareComponentInterface
        data*: string

converter jAsMediaInterface*(value: Media): MediaInterface = cast[MediaInterface](value)
proc newMedia*(data: string): Media
proc initMedia*(this: Media, data: string)
method compareTo*(this: Media, componentInterface: HardwareComponentInterface): bool {.discardable.}
method toString*(this: Media): string {.discardable.}



# Java field initializers run after the base initializer
proc initFieldsMedia(this: Media) =
    
    discard

proc initMedia*(this: Media, data: string) =
        this.initFieldsMedia()
        this.data = data

proc newMedia*(data: string): Media =
    result = jnewNamed(Media(), "org.allbinary.logic.system.hardware.components.linux.Media")
    initMedia(result, data)

method compareTo*(this: Media, componentInterface: HardwareComponentInterface): bool {.discardable.} =
        return true

method toString*(this: Media): string {.discardable.} =
        return this.data

