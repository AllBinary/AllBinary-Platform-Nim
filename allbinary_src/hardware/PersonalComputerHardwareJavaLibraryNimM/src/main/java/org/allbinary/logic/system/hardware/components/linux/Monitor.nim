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
import org/allbinary/logic/system/hardware/components/interfaces/MonitorInterface as MonitorInterfaceModule
export MonitorInterfaceModule

type
    Monitor* = ref object of HardwareComponentInterface
        data*: string

converter jAsMonitorInterface*(value: Monitor): MonitorInterface = cast[MonitorInterface](value)
proc newMonitor*(data: string): Monitor
proc initMonitor*(this: Monitor, data: string)
method compareTo*(this: Monitor, componentInterface: HardwareComponentInterface): bool {.discardable.}
method toString*(this: Monitor): string {.discardable.}



# Java field initializers run after the base initializer
proc initFieldsMonitor(this: Monitor) =
    
    discard

proc initMonitor*(this: Monitor, data: string) =
        this.initFieldsMonitor()
        this.data = data

proc newMonitor*(data: string): Monitor =
    result = jnewNamed(Monitor(), "org.allbinary.logic.system.hardware.components.linux.Monitor")
    initMonitor(result, data)

method compareTo*(this: Monitor, componentInterface: HardwareComponentInterface): bool {.discardable.} =
        return true

method toString*(this: Monitor): string {.discardable.} =
        return this.data

