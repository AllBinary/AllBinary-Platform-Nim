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
# package org.allbinary.logic.system.hardware.windows

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/logic/system/hardware/HardwareInterface as HardwareInterfaceModule
export HardwareInterfaceModule
import org/allbinary/logic/system/hardware/components/ComponentFactory as ComponentFactoryModule
export ComponentFactoryModule
import org/allbinary/logic/system/hardware/components/interfaces/BridgeInterface as BridgeInterfaceModule
export BridgeInterfaceModule
import org/allbinary/logic/system/hardware/components/interfaces/CpuInterface as CpuInterfaceModule
export CpuInterfaceModule
import org/allbinary/logic/system/hardware/components/interfaces/EthernetInterface as EthernetInterfaceModule
export EthernetInterfaceModule
import org/allbinary/logic/system/hardware/components/interfaces/FireWireInterface as FireWireInterfaceModule
export FireWireInterfaceModule
import org/allbinary/logic/system/hardware/components/interfaces/HardDriveControllerInterface as HardDriveControllerInterfaceModule
export HardDriveControllerInterfaceModule
import org/allbinary/logic/system/hardware/components/interfaces/HardDriveInterface as HardDriveInterfaceModule
export HardDriveInterfaceModule
import org/allbinary/logic/system/hardware/components/interfaces/HardwareComponentInterface as HardwareComponentInterfaceModule
export HardwareComponentInterfaceModule
import org/allbinary/logic/system/hardware/components/interfaces/MachineAccessControlAddressInterface as MachineAccessControlAddressInterfaceModule
export MachineAccessControlAddressInterfaceModule
import org/allbinary/logic/system/hardware/components/interfaces/MediaInterface as MediaInterfaceModule
export MediaInterfaceModule
import org/allbinary/logic/system/hardware/components/interfaces/MonitorInterface as MonitorInterfaceModule
export MonitorInterfaceModule
import org/allbinary/logic/system/hardware/components/interfaces/UsbInterface as UsbInterfaceModule
export UsbInterfaceModule
import org/allbinary/logic/system/hardware/components/interfaces/VideoInterface as VideoInterfaceModule
export VideoInterfaceModule
import org/allbinary/util/ABHashtable as ABHashtableModule
export ABHashtableModule

type
    WindowsHardware* = ref object of HardwareInterface
        componentInterfaceVector*: BasicArrayList
        videoInterfaceVector*: BasicArrayList
        hardDriveControllerInterfaceVector*: BasicArrayList
        cpuInterfaceVector*: BasicArrayList
        usbInterfaceVector*: BasicArrayList
        ethernetInterfaceVector*: BasicArrayList
        multimediaInterfaceVector*: BasicArrayList
        fireWireInterfaceVector*: BasicArrayList
        bridgeInterfaceVector*: BasicArrayList
        hardDriveInterfaceVector*: BasicArrayList
        macInterfaceVector*: BasicArrayList
        monitorInterfaceVector*: BasicArrayList
        NAME*: string
        MINHARDWARE*: int32
        componentFactory*: ComponentFactory

proc newWindowsHardware*(): WindowsHardware
proc initWindowsHardware*(this: WindowsHardware)
method getComponentType*(this: WindowsHardware, component: string): string {.base, discardable.}
method getMultimedia*(this: WindowsHardware, index: int32): MediaInterface {.base, discardable.}
method getBridge*(this: WindowsHardware, index: int32): BridgeInterface {.base, discardable.}
method getCpu*(this: WindowsHardware, index: int32): CpuInterface {.base, discardable.}
method getEthernet*(this: WindowsHardware, index: int32): EthernetInterface {.base, discardable.}
method getFireWire*(this: WindowsHardware, index: int32): FireWireInterface {.base, discardable.}
method getHardDriveController*(this: WindowsHardware, index: int32): HardDriveControllerInterface {.base, discardable.}
method getHardDrive*(this: WindowsHardware, index: int32): HardDriveInterface {.base, discardable.}
method getMachineAccessControlAddress*(this: WindowsHardware, index: int32): MachineAccessControlAddressInterface {.base, discardable.}
method getMonitor*(this: WindowsHardware, index: int32): MonitorInterface {.base, discardable.}
method getUsb*(this: WindowsHardware, index: int32): UsbInterface {.base, discardable.}
method getVideo*(this: WindowsHardware, index: int32): VideoInterface {.base, discardable.}
method getComponent*(this: WindowsHardware, index: int32): HardwareComponentInterface {.discardable.}
method toString*(this: WindowsHardware): string {.discardable.}
method compareTo*(this: WindowsHardware, hardwareInterface: HardwareInterface): bool {.discardable.}
method difference*(this: WindowsHardware, hardwareInterface: HardwareInterface): ABHashtable {.discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule


# Java field initializers run after the base initializer
proc initFieldsWindowsHardware(this: WindowsHardware) =
    
    
    
    
    
    
    
    
    
    
    
    
    this.NAME = "Windows Hardware Profile"
    this.MINHARDWARE = 0
    this.componentFactory = ComponentFactory.getInstance()
    discard

proc initWindowsHardware*(this: WindowsHardware) =
        this.initFieldsWindowsHardware()
        try:
            this.componentInterfaceVector = newBasicArrayListD()
            this.videoInterfaceVector = newBasicArrayListD()
            this.hardDriveControllerInterfaceVector = newBasicArrayListD()
            this.cpuInterfaceVector = newBasicArrayListD()
            this.usbInterfaceVector = newBasicArrayListD()
            this.ethernetInterfaceVector = newBasicArrayListD()
            this.multimediaInterfaceVector = newBasicArrayListD()
            this.fireWireInterfaceVector = newBasicArrayListD()
            this.bridgeInterfaceVector = newBasicArrayListD()
            this.hardDriveInterfaceVector = newBasicArrayListD()
            this.macInterfaceVector = newBasicArrayListD()
            this.monitorInterfaceVector = newBasicArrayListD()
            if this.componentInterfaceVector.size() < this.MINHARDWARE:
                raise newJException("Exception", "Not Enough Data For A Valid License On Windows")
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            raise e

proc newWindowsHardware*(): WindowsHardware =
    result = jnewNamed(WindowsHardware(), "org.allbinary.logic.system.hardware.windows.WindowsHardware")
    initWindowsHardware(result)

method getComponentType*(this: WindowsHardware, component: string): string {.base, discardable.} =
        if jIndexOf(component, this.componentFactory.ETHERNET.toString()) >= 0:
            return this.componentFactory.ETHERNET.toString()
        elif jIndexOf(component, this.componentFactory.BRIDGE.toString()) >= 0:
            return this.componentFactory.BRIDGE.toString()
        elif jIndexOf(component, this.componentFactory.IDE.toString()) >= 0:
            return this.componentFactory.IDE.toString()
        elif jIndexOf(component, this.componentFactory.MULTIMEDIA.toString()) >= 0:
            return this.componentFactory.MULTIMEDIA.toString()
        elif jIndexOf(component, this.componentFactory.SCSI.toString()) >= 0:
            return this.componentFactory.SCSI.toString()
        elif jIndexOf(component, this.componentFactory.USB.toString()) >= 0:
            return this.componentFactory.USB.toString()
        elif jIndexOf(component, this.componentFactory.VGA.toString()) >= 0:
            return this.componentFactory.VGA.toString()
        else:
            return ""

method getMultimedia*(this: WindowsHardware, index: int32): MediaInterface {.base, discardable.} =
        return MediaInterface(JObject(this.multimediaInterfaceVector.get(index)))

method getBridge*(this: WindowsHardware, index: int32): BridgeInterface {.base, discardable.} =
        return BridgeInterface(JObject(this.bridgeInterfaceVector.get(index)))

method getCpu*(this: WindowsHardware, index: int32): CpuInterface {.base, discardable.} =
        return CpuInterface(JObject(this.cpuInterfaceVector.get(index)))

method getEthernet*(this: WindowsHardware, index: int32): EthernetInterface {.base, discardable.} =
        return EthernetInterface(JObject(this.ethernetInterfaceVector.get(index)))

method getFireWire*(this: WindowsHardware, index: int32): FireWireInterface {.base, discardable.} =
        return FireWireInterface(JObject(this.fireWireInterfaceVector.get(index)))

method getHardDriveController*(this: WindowsHardware, index: int32): HardDriveControllerInterface {.base, discardable.} =
        return HardDriveControllerInterface(JObject(this.hardDriveControllerInterfaceVector.get(index)))

method getHardDrive*(this: WindowsHardware, index: int32): HardDriveInterface {.base, discardable.} =
        return HardDriveInterface(JObject(this.hardDriveInterfaceVector.get(index)))

method getMachineAccessControlAddress*(this: WindowsHardware, index: int32): MachineAccessControlAddressInterface {.base, discardable.} =
        return MachineAccessControlAddressInterface(JObject(this.macInterfaceVector.get(index)))

method getMonitor*(this: WindowsHardware, index: int32): MonitorInterface {.base, discardable.} =
        return MonitorInterface(JObject(this.monitorInterfaceVector.get(index)))

method getUsb*(this: WindowsHardware, index: int32): UsbInterface {.base, discardable.} =
        return UsbInterface(JObject(this.usbInterfaceVector.get(index)))

method getVideo*(this: WindowsHardware, index: int32): VideoInterface {.base, discardable.} =
        return VideoInterface(JObject(this.videoInterfaceVector.get(index)))

method getComponent*(this: WindowsHardware, index: int32): HardwareComponentInterface {.discardable.} =
        return HardwareComponentInterface(JObject(this.componentInterfaceVector.get(index)))

method toString*(this: WindowsHardware): string {.discardable.} =
        let hardwareBuffer: StringMaker = newStringMaker()
        let size: int32 = this.componentInterfaceVector.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var componentInterface: HardwareComponentInterface = HardwareComponentInterface(JObject(this.componentInterfaceVector.get(index)))
                hardwareBuffer.append(componentInterface.toString())
                hardwareBuffer.append(CommonSeps.getInstance().NEW_LINE)
        return hardwareBuffer.toString()

method compareTo*(this: WindowsHardware, hardwareInterface: HardwareInterface): bool {.discardable.} =
        return true

method difference*(this: WindowsHardware, hardwareInterface: HardwareInterface): ABHashtable {.discardable.} =
        return StdUtil.getInstance().NULL_TABLE

