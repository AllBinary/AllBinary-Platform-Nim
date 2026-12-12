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
import org/allbinary/logic/system/hardware/components/interfaces/EthernetInterface as EthernetInterfaceModule
export EthernetInterfaceModule
import org/allbinary/logic/system/hardware/components/interfaces/HardwareComponentInterface as HardwareComponentInterfaceModule
export HardwareComponentInterfaceModule

type
    Ethernet* = ref object of HardwareComponentInterface
        data*: string

converter jAsEthernetInterface*(value: Ethernet): EthernetInterface = cast[EthernetInterface](value)
proc newEthernet*(data: string): Ethernet
proc initEthernet*(this: Ethernet, data: string)
method compareTo*(this: Ethernet, componentInterface: HardwareComponentInterface): bool {.discardable.}
method toString*(this: Ethernet): string {.discardable.}



# Java field initializers run after the base initializer
proc initFieldsEthernet(this: Ethernet) =
    
    discard

proc initEthernet*(this: Ethernet, data: string) =
        this.initFieldsEthernet()
        this.data = data

proc newEthernet*(data: string): Ethernet =
    result = jnewNamed(Ethernet(), "org.allbinary.logic.system.hardware.components.linux.Ethernet")
    initEthernet(result, data)

method compareTo*(this: Ethernet, componentInterface: HardwareComponentInterface): bool {.discardable.} =
        return true

method toString*(this: Ethernet): string {.discardable.} =
        return this.data

