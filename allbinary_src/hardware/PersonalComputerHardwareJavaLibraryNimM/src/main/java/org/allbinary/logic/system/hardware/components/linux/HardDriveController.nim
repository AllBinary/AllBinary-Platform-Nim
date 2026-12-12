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
import org/allbinary/logic/system/hardware/components/interfaces/HardDriveControllerInterface as HardDriveControllerInterfaceModule
export HardDriveControllerInterfaceModule
import org/allbinary/logic/system/hardware/components/interfaces/HardwareComponentInterface as HardwareComponentInterfaceModule
export HardwareComponentInterfaceModule

type
    HardDriveController* = ref object of HardwareComponentInterface
        data*: string

converter jAsHardDriveControllerInterface*(value: HardDriveController): HardDriveControllerInterface = cast[HardDriveControllerInterface](value)
proc newHardDriveController*(data: string): HardDriveController
proc initHardDriveController*(this: HardDriveController, data: string)
method compareTo*(this: HardDriveController, componentInterface: HardwareComponentInterface): bool {.discardable.}
method toString*(this: HardDriveController): string {.discardable.}



# Java field initializers run after the base initializer
proc initFieldsHardDriveController(this: HardDriveController) =
    
    discard

proc initHardDriveController*(this: HardDriveController, data: string) =
        this.initFieldsHardDriveController()
        this.data = data

proc newHardDriveController*(data: string): HardDriveController =
    result = jnewNamed(HardDriveController(), "org.allbinary.logic.system.hardware.components.linux.HardDriveController")
    initHardDriveController(result, data)

method compareTo*(this: HardDriveController, componentInterface: HardwareComponentInterface): bool {.discardable.} =
        return true

method toString*(this: HardDriveController): string {.discardable.} =
        return this.data

