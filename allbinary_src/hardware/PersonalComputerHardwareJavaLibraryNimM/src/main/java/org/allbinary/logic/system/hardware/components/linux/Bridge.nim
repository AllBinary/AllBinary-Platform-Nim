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
import org/allbinary/logic/system/hardware/components/interfaces/BridgeInterface as BridgeInterfaceModule
export BridgeInterfaceModule
import org/allbinary/logic/system/hardware/components/interfaces/HardwareComponentInterface as HardwareComponentInterfaceModule
export HardwareComponentInterfaceModule

type
    Bridge* = ref object of HardwareComponentInterface
        data*: string

converter jAsBridgeInterface*(value: Bridge): BridgeInterface = cast[BridgeInterface](value)
proc newBridge*(data: string): Bridge
proc initBridge*(this: Bridge, data: string)
method compareTo*(this: Bridge, componentInterface: HardwareComponentInterface): bool {.discardable.}
method toString*(this: Bridge): string {.discardable.}



# Java field initializers run after the base initializer
proc initFieldsBridge(this: Bridge) =
    
    discard

proc initBridge*(this: Bridge, data: string) =
        this.initFieldsBridge()
        this.data = data

proc newBridge*(data: string): Bridge =
    result = jnewNamed(Bridge(), "org.allbinary.logic.system.hardware.components.linux.Bridge")
    initBridge(result, data)

method compareTo*(this: Bridge, componentInterface: HardwareComponentInterface): bool {.discardable.} =
        return true

method toString*(this: Bridge): string {.discardable.} =
        return this.data

