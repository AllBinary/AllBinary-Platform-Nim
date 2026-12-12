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
# package org.allbinary.logic.system.hardware.android

{.warning[UnusedImport]: off.}
import allbinary_java
import java/io/Closeable as CloseableModule
export CloseableModule
import java/io/FileReader as FileReaderModule
export FileReaderModule
import java/io/LineNumberReader as LineNumberReaderModule
export LineNumberReaderModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/system/hardware/HardwareInterface as HardwareInterfaceModule
export HardwareInterfaceModule
import org/allbinary/logic/system/hardware/components/interfaces/HardwareComponentInterface as HardwareComponentInterfaceModule
export HardwareComponentInterfaceModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/util/ABHashtable as ABHashtableModule
export ABHashtableModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule

type
    AndroidHardware* = ref object of HardwareInterface
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        componentInterfaceVector*: BasicArrayList
        PROC_BUS_INPUT_DIRECTORY*: string
        DEVICES*: string
        MINHARDWARE*: int32

proc newAndroidHardware*(): AndroidHardware
proc initAndroidHardware*(this: AndroidHardware)
method init*(this: AndroidHardware, filePath: string) {.base.}
method get*(this: AndroidHardware, filePath: string): LineNumberReader {.base, discardable.}
method getComponent*(this: AndroidHardware, index: int32): HardwareComponentInterface {.discardable.}
method toString*(this: AndroidHardware): string {.discardable.}
method compareTo*(this: AndroidHardware, hardwareInterface: HardwareInterface): bool {.discardable.}
method difference*(this: AndroidHardware, hardwareInterface: HardwareInterface): ABHashtable {.discardable.}

import org/allbinary/logic/io/NullCloseable as NullCloseableModule
export NullCloseableModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/system/hardware/components/android/UnknownHardware as UnknownHardwareModule
export UnknownHardwareModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule


# Java field initializers run after the base initializer
proc initFieldsAndroidHardware(this: AndroidHardware) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    this.componentInterfaceVector = newBasicArrayListD()
    this.PROC_BUS_INPUT_DIRECTORY = "/proc/bus/input/"
    this.DEVICES = jstr(this.PROC_BUS_INPUT_DIRECTORY) & jstr("devices/")
    this.MINHARDWARE = 3
    discard

proc initAndroidHardware*(this: AndroidHardware) =
        this.initFieldsAndroidHardware()
        this.init(this.DEVICES)
        let size: int32 = this.componentInterfaceVector.size()
        if size < this.MINHARDWARE:
            raise newJException("Exception", "Not Enough Data For A Valid License On Linux")

proc newAndroidHardware*(): AndroidHardware =
    result = jnewNamed(AndroidHardware(), "org.allbinary.logic.system.hardware.android.AndroidHardware")
    initAndroidHardware(result)

method init*(this: AndroidHardware, filePath: string) {.base.} =
        var lineNumberReader: Closeable = NullCloseable.NULL_CLOSEABLEStatic
        try:
            lineNumberReader = this.get(filePath)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(jstr("Hardware Data: ") & jstr(this.toString()), this, this.commonStrings.INIT, e)
            raise e
        finally:
            if (not jIsNil(lineNumberReader)):
                lineNumberReader.close()

method get*(this: AndroidHardware, filePath: string): LineNumberReader {.base, discardable.} =
        this.componentInterfaceVector = newBasicArrayListD()
        let pciFile: FileReader = newFileReader(filePath)
        let lineNumberReader: LineNumberReader = newLineNumberReader(pciFile)
        this.logUtil.putF("File Found", this, this.commonStrings.CONSTRUCTOR)
        var nextLine: string = lineNumberReader.readLine()
        while (not jIsNil(nextLine)):
            nextLine = lineNumberReader.readLine()
            this.componentInterfaceVector.add(newUnknownHardware(nextLine))
        return lineNumberReader

method getComponent*(this: AndroidHardware, index: int32): HardwareComponentInterface {.discardable.} =
        return HardwareComponentInterface(JObject(this.componentInterfaceVector.get(index)))

method toString*(this: AndroidHardware): string {.discardable.} =
        let stringBuilder: StringMaker = newStringMaker()
        let size: int32 = this.componentInterfaceVector.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var componentInterface: HardwareComponentInterface = HardwareComponentInterface(JObject(this.componentInterfaceVector.get(index)))
                stringBuilder.append(componentInterface.toString())
                stringBuilder.append(CommonSeps.getInstance().NEW_LINE)
        return stringBuilder.toString()

method compareTo*(this: AndroidHardware, hardwareInterface: HardwareInterface): bool {.discardable.} =
        return true

method difference*(this: AndroidHardware, hardwareInterface: HardwareInterface): ABHashtable {.discardable.} =
        return StdUtil.getInstance().NULL_TABLE

