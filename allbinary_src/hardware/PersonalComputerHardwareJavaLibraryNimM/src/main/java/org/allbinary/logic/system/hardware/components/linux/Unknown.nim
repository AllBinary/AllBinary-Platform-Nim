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

#import org.allbinary.logic.system.hardware.components.interfaces.MediaInterface;
type
    Unknown* = ref object of HardwareComponentInterface
        data*: string

proc newUnknown*(data: string): Unknown
proc initUnknown*(this: Unknown, data: string)
method compareTo*(this: Unknown, componentInterface: HardwareComponentInterface): bool {.discardable.}
method toString*(this: Unknown): string {.discardable.}



# Java field initializers run after the base initializer
proc initFieldsUnknown(this: Unknown) =
    
    discard

proc initUnknown*(this: Unknown, data: string) =
        this.initFieldsUnknown()
        this.data = data

proc newUnknown*(data: string): Unknown =
    result = jnewNamed(Unknown(), "org.allbinary.logic.system.hardware.components.linux.Unknown")
    initUnknown(result, data)

method compareTo*(this: Unknown, componentInterface: HardwareComponentInterface): bool {.discardable.} =
        return true

method toString*(this: Unknown): string {.discardable.} =
        return this.data

