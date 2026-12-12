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
    PCI* = ref object of HardwareComponentInterface
        data*: string

converter jAsVideoInterface*(value: PCI): VideoInterface = cast[VideoInterface](value)
proc newPCI*(data: string): PCI
proc initPCI*(this: PCI, data: string)
method compareTo*(this: PCI, componentInterface: HardwareComponentInterface): bool {.discardable.}
method toString*(this: PCI): string {.discardable.}



# Java field initializers run after the base initializer
proc initFieldsPCI(this: PCI) =
    
    discard

proc initPCI*(this: PCI, data: string) =
        this.initFieldsPCI()
        this.data = data

proc newPCI*(data: string): PCI =
    result = jnewNamed(PCI(), "org.allbinary.logic.system.hardware.components.linux.PCI")
    initPCI(result, data)

method compareTo*(this: PCI, componentInterface: HardwareComponentInterface): bool {.discardable.} =
        return true

method toString*(this: PCI): string {.discardable.} =
        return this.data

