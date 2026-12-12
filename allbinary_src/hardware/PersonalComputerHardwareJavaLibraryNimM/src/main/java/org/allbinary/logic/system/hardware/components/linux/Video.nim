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
import org/allbinary/logic/system/hardware/components/interfaces/VideoInterface as VideoInterfaceModule
export VideoInterfaceModule

type
    Video* = ref object of HardwareComponentInterface
        data*: string

converter jAsVideoInterface*(value: Video): VideoInterface = cast[VideoInterface](value)
proc newVideo*(data: string): Video
proc initVideo*(this: Video, data: string)
method compareTo*(this: Video, componentInterface: HardwareComponentInterface): bool {.discardable.}
method toString*(this: Video): string {.discardable.}



# Java field initializers run after the base initializer
proc initFieldsVideo(this: Video) =
    
    discard

proc initVideo*(this: Video, data: string) =
        this.initFieldsVideo()
        this.data = data

proc newVideo*(data: string): Video =
    result = jnewNamed(Video(), "org.allbinary.logic.system.hardware.components.linux.Video")
    initVideo(result, data)

method compareTo*(this: Video, componentInterface: HardwareComponentInterface): bool {.discardable.} =
        return true

method toString*(this: Video): string {.discardable.} =
        return this.data

