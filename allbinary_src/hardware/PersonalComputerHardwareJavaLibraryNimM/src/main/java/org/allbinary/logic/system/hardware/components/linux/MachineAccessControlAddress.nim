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
import org/allbinary/logic/system/hardware/components/interfaces/MachineAccessControlAddressInterface as MachineAccessControlAddressInterfaceModule
export MachineAccessControlAddressInterfaceModule

type
    MachineAccessControlAddress* = ref object of HardwareComponentInterface

converter jAsMachineAccessControlAddressInterface*(value: MachineAccessControlAddress): MachineAccessControlAddressInterface = cast[MachineAccessControlAddressInterface](value)
proc newMachineAccessControlAddress*(): MachineAccessControlAddress
proc initMachineAccessControlAddress*(this: MachineAccessControlAddress)
method compareTo*(this: MachineAccessControlAddress, componentInterface: HardwareComponentInterface): bool {.discardable.}
method toString*(this: MachineAccessControlAddress): string {.discardable.}

import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule


proc initMachineAccessControlAddress*(this: MachineAccessControlAddress) =
        discard
        discard

proc newMachineAccessControlAddress*(): MachineAccessControlAddress =
    result = jnewNamed(MachineAccessControlAddress(), "org.allbinary.logic.system.hardware.components.linux.MachineAccessControlAddress")
    initMachineAccessControlAddress(result)

method compareTo*(this: MachineAccessControlAddress, componentInterface: HardwareComponentInterface): bool {.discardable.} =
        return true

method toString*(this: MachineAccessControlAddress): string {.discardable.} =
        return StringUtil.getInstance().EMPTY_STRING

