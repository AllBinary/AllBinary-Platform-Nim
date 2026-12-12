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
import org/allbinary/logic/system/hardware/components/interfaces/UsbInterface as UsbInterfaceModule
export UsbInterfaceModule

type
    Usb* = ref object of HardwareComponentInterface
        data*: string

converter jAsUsbInterface*(value: Usb): UsbInterface = cast[UsbInterface](value)
proc newUsb*(data: string): Usb
proc initUsb*(this: Usb, data: string)
method compareTo*(this: Usb, componentInterface: HardwareComponentInterface): bool {.discardable.}
method toString*(this: Usb): string {.discardable.}



# Java field initializers run after the base initializer
proc initFieldsUsb(this: Usb) =
    
    discard

proc initUsb*(this: Usb, data: string) =
        this.initFieldsUsb()
        this.data = data

proc newUsb*(data: string): Usb =
    result = jnewNamed(Usb(), "org.allbinary.logic.system.hardware.components.linux.Usb")
    initUsb(result, data)

method compareTo*(this: Usb, componentInterface: HardwareComponentInterface): bool {.discardable.} =
        return true

method toString*(this: Usb): string {.discardable.} =
        return this.data

