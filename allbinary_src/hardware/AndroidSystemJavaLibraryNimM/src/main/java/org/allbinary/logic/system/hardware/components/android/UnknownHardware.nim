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
# package org.allbinary.logic.system.hardware.components.android

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/system/hardware/components/interfaces/HardwareComponentInterface as HardwareComponentInterfaceModule
export HardwareComponentInterfaceModule

type
    UnknownHardware* = ref object of HardwareComponentInterface
        data*: string

proc newUnknownHardware*(data: string): UnknownHardware
proc initUnknownHardware*(this: UnknownHardware, data: string)
method compareTo*(this: UnknownHardware, componentInterface: HardwareComponentInterface): bool {.discardable.}
method toString*(this: UnknownHardware): string {.discardable.}



# Java field initializers run after the base initializer
proc initFieldsUnknownHardware(this: UnknownHardware) =
    
    discard

proc initUnknownHardware*(this: UnknownHardware, data: string) =
        this.initFieldsUnknownHardware()
        this.data = data

proc newUnknownHardware*(data: string): UnknownHardware =
    result = jnewNamed(UnknownHardware(), "org.allbinary.logic.system.hardware.components.android.UnknownHardware")
    initUnknownHardware(result, data)

method compareTo*(this: UnknownHardware, componentInterface: HardwareComponentInterface): bool {.discardable.} =
        return true

method toString*(this: UnknownHardware): string {.discardable.} =
        return this.data

