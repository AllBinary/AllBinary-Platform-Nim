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
# package org.allbinary.logic.system.hardware.linux

{.warning[UnusedImport]: off.}
import allbinary_java
import java/io/FileReader as FileReaderModule
export FileReaderModule
import java/io/LineNumberReader as LineNumberReaderModule
export LineNumberReaderModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/system/hardware/HardwareInterface as HardwareInterfaceModule
export HardwareInterfaceModule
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
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/util/ABHashtable as ABHashtableModule
export ABHashtableModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule

type
    LinuxHardware* = ref object of HardwareInterface
        logUtil*: LogUtil
        commonStrings*: CommonStrings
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

proc newLinuxHardware*(path: string): LinuxHardware
proc newLinuxHardware*(): LinuxHardware
proc initLinuxHardware*(this: LinuxHardware, path: string)
proc initLinuxHardware*(this: LinuxHardware)
method init*(this: LinuxHardware, filePath: string) {.base.}
method init*(this: LinuxHardware, lineNumberReader: LineNumberReader, filePath: string) {.base.}
method getMultimedia*(this: LinuxHardware, index: int32): MediaInterface {.base, discardable.}
method getBridge*(this: LinuxHardware, index: int32): BridgeInterface {.base, discardable.}
method getCpu*(this: LinuxHardware, index: int32): CpuInterface {.base, discardable.}
method getEthernet*(this: LinuxHardware, index: int32): EthernetInterface {.base, discardable.}
method getFireWire*(this: LinuxHardware, index: int32): FireWireInterface {.base, discardable.}
method getHardDriveController*(this: LinuxHardware, index: int32): HardDriveControllerInterface {.base, discardable.}
method getHardDrive*(this: LinuxHardware, index: int32): HardDriveInterface {.base, discardable.}
method getMachineAccessControlAddress*(this: LinuxHardware, index: int32): MachineAccessControlAddressInterface {.base, discardable.}
method getMonitor*(this: LinuxHardware, index: int32): MonitorInterface {.base, discardable.}
method getUsb*(this: LinuxHardware, index: int32): UsbInterface {.base, discardable.}
method getVideo*(this: LinuxHardware, index: int32): VideoInterface {.base, discardable.}
method getComponent*(this: LinuxHardware, index: int32): HardwareComponentInterface {.discardable.}
method toString*(this: LinuxHardware): string {.discardable.}
method compareTo*(this: LinuxHardware, hardwareInterface: HardwareInterface): bool {.discardable.}
method difference*(this: LinuxHardware, hardwareInterface: HardwareInterface): ABHashtable {.discardable.}
method isNextHardware*(this: LinuxHardware, nextLine: string): bool {.base, discardable.}

var LinuxHardware_PCIFILEValue: string
var LinuxHardware_PCIFILESet = false
var LinuxHardware_PCIFILEFailed = false
proc PCIFILE*(t: typedesc[LinuxHardware]): string =
    if not LinuxHardware_PCIFILESet:
        LinuxHardware_PCIFILESet = true
        try:
            LinuxHardware_PCIFILEValue = "/proc/pci"
        except JException:
            LinuxHardware_PCIFILEFailed = true
            raise
    elif LinuxHardware_PCIFILEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class LinuxHardware")
    LinuxHardware_PCIFILEValue

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/logic/io/file/AbFile as AbFileModule
export AbFileModule
import org/allbinary/logic/io/file/FilePathData as FilePathDataModule
export FilePathDataModule
import org/allbinary/logic/io/file/directory/SubDirectory as SubDirectoryModule
export SubDirectoryModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/system/hardware/components/linux/Cpu as CpuModule
export CpuModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/allbinary/logic/system/hardware/linux/PCComponentFactory as PCComponentFactoryModule
export PCComponentFactoryModule


# Java field initializers run after the base initializer
proc initFieldsLinuxHardware(this: LinuxHardware) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    
    
    
    
    
    
    
    
    
    
    
    
    this.NAME = "Linux Hardware Profile"
    this.MINHARDWARE = 5
    discard

proc initLinuxHardware*(this: LinuxHardware, path: string) =
        this.initFieldsLinuxHardware()
        this.init(path)

proc newLinuxHardware*(path: string): LinuxHardware =
    result = jnewNamed(LinuxHardware(), "org.allbinary.logic.system.hardware.linux.LinuxHardware")
    initLinuxHardware(result, path)

proc initLinuxHardware*(this: LinuxHardware) =
        this.initFieldsLinuxHardware()
        this.init(LinuxHardware.PCIFILE)
        if this.componentInterfaceVector.size() < this.MINHARDWARE:
            raise newJException("Exception", "Not Enough Data For A Valid License On Linux")
        var cpu: Cpu = newCpu()
        if (not jIsNil(cpu)):
            this.cpuInterfaceVector.add(cpu)
            this.componentInterfaceVector.add(cpu)
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().OS):
            this.logUtil.putF(jstr("Hardware Data: ") & jstr(this.toString()), this, this.commonStrings.CONSTRUCTOR)

proc newLinuxHardware*(): LinuxHardware =
    result = jnewNamed(LinuxHardware(), "org.allbinary.logic.system.hardware.linux.LinuxHardware")
    initLinuxHardware(result)

method init*(this: LinuxHardware, filePath: string) {.base.} =
        var lineNumberReader: LineNumberReader = nil
        try:
            this.init(lineNumberReader, filePath)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().OS):
                this.logUtil.put(jstr("Hardware Data: ") & jstr(this.toString()), this, this.commonStrings.CONSTRUCTOR, e)
            raise e

method init*(this: LinuxHardware, lineNumberReader: LineNumberReader, filePath: string) {.base.} =
        var lineNumberReader = lineNumberReader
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
            var pciFile: FileReader = newFileReader(filePath)
            lineNumberReader = newLineNumberReader(pciFile)
            if (jIsNil(lineNumberReader)):
                let fileVector: BasicArrayList = SubDirectory.getInstance().search(filePath, AbFile.createAbFile(FilePathData.getInstance().PATH_START))
                if (not fileVector.isEmpty()):
                    let file: AbFile = AbFile(JObject(fileVector.get(0)))
                    lineNumberReader = newLineNumberReader(newFileReader(file.getPath()))
                if (jIsNil(lineNumberReader)):
                    raise newJException("Exception", "No Linux File Data")
            if (not jIsNil(lineNumberReader)):
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().OS):
                    this.logUtil.putF("PCI File Found", this, this.commonStrings.CONSTRUCTOR)
                var nextLine: string = lineNumberReader.readLine()
                while (not jIsNil(nextLine)):
                    if this.isNextHardware(nextLine):
                        break
                    nextLine = lineNumberReader.readLine()
                while this.isNextHardware(nextLine):
                    var componentData: StringMaker = newStringMaker()
                    if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().OS):
                        this.logUtil.putF(jstr("Found Hardware Device: ") & jstr(this.componentInterfaceVector.size()), this, this.commonStrings.CONSTRUCTOR)
                    componentData.append(nextLine)
                    componentData.append(CommonSeps.getInstance().NEW_LINE)
                    nextLine = lineNumberReader.readLine()
                    var componentType: string = PCComponentFactory.getInstance().getComponentType(nextLine)
                    while true:
                        componentData.append(nextLine)
                        componentData.append(CommonSeps.getInstance().NEW_LINE)
                        nextLine = lineNumberReader.readLine()
                        if (jIsNil(nextLine)) or this.isNextHardware(nextLine):
                            break
                    var componentInterface: HardwareComponentInterface = PCComponentFactory.getInstance().getInstance(componentType, componentData.toString())
                    if (not jIsNil(componentInterface)):
                        this.componentInterfaceVector.add(componentInterface)
            else:
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().OS):
                    this.logUtil.putF("Could not load PCI File", this, this.commonStrings.CONSTRUCTOR)
            lineNumberReader.close()
        finally:
            if (not jIsNil(lineNumberReader)):
                lineNumberReader.close()

method getMultimedia*(this: LinuxHardware, index: int32): MediaInterface {.base, discardable.} =
        return MediaInterface(JObject(this.multimediaInterfaceVector.get(index)))

method getBridge*(this: LinuxHardware, index: int32): BridgeInterface {.base, discardable.} =
        return BridgeInterface(JObject(this.bridgeInterfaceVector.get(index)))

method getCpu*(this: LinuxHardware, index: int32): CpuInterface {.base, discardable.} =
        return CpuInterface(JObject(this.cpuInterfaceVector.get(index)))

method getEthernet*(this: LinuxHardware, index: int32): EthernetInterface {.base, discardable.} =
        return EthernetInterface(JObject(this.ethernetInterfaceVector.get(index)))

method getFireWire*(this: LinuxHardware, index: int32): FireWireInterface {.base, discardable.} =
        return FireWireInterface(JObject(this.fireWireInterfaceVector.get(index)))

method getHardDriveController*(this: LinuxHardware, index: int32): HardDriveControllerInterface {.base, discardable.} =
        return HardDriveControllerInterface(JObject(this.hardDriveControllerInterfaceVector.get(index)))

method getHardDrive*(this: LinuxHardware, index: int32): HardDriveInterface {.base, discardable.} =
        return HardDriveInterface(JObject(this.hardDriveInterfaceVector.get(index)))

method getMachineAccessControlAddress*(this: LinuxHardware, index: int32): MachineAccessControlAddressInterface {.base, discardable.} =
        return MachineAccessControlAddressInterface(JObject(this.macInterfaceVector.get(index)))

method getMonitor*(this: LinuxHardware, index: int32): MonitorInterface {.base, discardable.} =
        return MonitorInterface(JObject(this.monitorInterfaceVector.get(index)))

method getUsb*(this: LinuxHardware, index: int32): UsbInterface {.base, discardable.} =
        return UsbInterface(JObject(this.usbInterfaceVector.get(index)))

method getVideo*(this: LinuxHardware, index: int32): VideoInterface {.base, discardable.} =
        return VideoInterface(JObject(this.videoInterfaceVector.get(index)))

method getComponent*(this: LinuxHardware, index: int32): HardwareComponentInterface {.discardable.} =
        return HardwareComponentInterface(JObject(this.componentInterfaceVector.get(index)))

method toString*(this: LinuxHardware): string {.discardable.} =
        let hardwareBuffer: StringMaker = newStringMaker()
        let size: int32 = this.componentInterfaceVector.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var componentInterface: HardwareComponentInterface = HardwareComponentInterface(JObject(this.componentInterfaceVector.get(index)))
                hardwareBuffer.append("Component ")
                hardwareBuffer.appendint(index)
                hardwareBuffer.append(": \n")
                hardwareBuffer.append(componentInterface.toString())
                hardwareBuffer.append(CommonSeps.getInstance().NEW_LINE)
        return hardwareBuffer.toString()

method compareTo*(this: LinuxHardware, hardwareInterface: HardwareInterface): bool {.discardable.} =
        return true

method difference*(this: LinuxHardware, hardwareInterface: HardwareInterface): ABHashtable {.discardable.} =
        return StdUtil.getInstance().NULL_TABLE

method isNextHardware*(this: LinuxHardware, nextLine: string): bool {.base, discardable.} =
        if (not jIsNil(nextLine)):
            var index: int32 = jIndexOf(nextLine, "Bus")
            if index >= 0 and index < 4:
                return true
        return false

