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
import java/io/FileReader as FileReaderModule
export FileReaderModule
import java/io/LineNumberReader as LineNumberReaderModule
export LineNumberReaderModule
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/system/hardware/components/interfaces/CpuInterface as CpuInterfaceModule
export CpuInterfaceModule
import org/allbinary/logic/system/hardware/components/interfaces/HardwareComponentInterface as HardwareComponentInterfaceModule
export HardwareComponentInterfaceModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule

type
    Cpu* = ref object of CpuInterface
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        CPUFILE*: string
        cpuHashMap*: HashMap

converter jAsHardwareComponentInterface*(value: Cpu): HardwareComponentInterface = cast[HardwareComponentInterface](value)
proc newCpu*(filePath: string): Cpu
proc newCpu*(): Cpu
proc initCpu*(this: Cpu, filePath: string)
proc initCpu*(this: Cpu)
method init*(this: Cpu, filePath: string) {.base.}
method init*(this: Cpu, lineNumberReader: LineNumberReader, filePath: string) {.base.}
method getProcessor*(this: Cpu): string {.discardable.}
method getVendorId*(this: Cpu): string {.discardable.}
method getCpuFamily*(this: Cpu): string {.discardable.}
method getModel*(this: Cpu): string {.discardable.}
method getModelName*(this: Cpu): string {.discardable.}
method getStepping*(this: Cpu): string {.discardable.}
method getCpuSpeed*(this: Cpu): string {.discardable.}
method getCacheSize*(this: Cpu): string {.discardable.}
method compareTo*(this: Cpu, cpuInterface: CpuInterface): bool {.discardable.}
method compareTo*(this: Cpu, componentInterface: HardwareComponentInterface): bool {.discardable.}
method toString*(this: Cpu): string {.discardable.}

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
import org/allbinary/string/CommonLabels as CommonLabelsModule
export CommonLabelsModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/logic/system/hardware/components/linux/CpuInfo as CpuInfoModule
export CpuInfoModule


# Java field initializers run after the base initializer
proc initFieldsCpu(this: Cpu) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    this.CPUFILE = "/proc/cpuinfo"
    
    discard

proc initCpu*(this: Cpu, filePath: string) =
        this.initFieldsCpu()
        this.init(filePath)

proc newCpu*(filePath: string): Cpu =
    result = jnewNamed(Cpu(), "org.allbinary.logic.system.hardware.components.linux.Cpu")
    initCpu(result, filePath)

proc initCpu*(this: Cpu) =
        this.initFieldsCpu()
        this.init(this.CPUFILE)

proc newCpu*(): Cpu =
    result = jnewNamed(Cpu(), "org.allbinary.logic.system.hardware.components.linux.Cpu")
    initCpu(result)

method init*(this: Cpu, filePath: string) {.base.} =
        var lineNumberReader: LineNumberReader = nil
        try:
            this.init(lineNumberReader, filePath)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().OS):
                this.logUtil.put(newStringMaker().append("Cpu Data: ").append(this.toString()).toString(), this, this.commonStrings.CONSTRUCTOR, e)
            raise e

method init*(this: Cpu, lineNumberReader: LineNumberReader, filePath: string) {.base.} =
        var lineNumberReader = lineNumberReader
        try:
            var fileReader: FileReader = newFileReader(filePath)
            lineNumberReader = newLineNumberReader(fileReader)
            this.cpuHashMap = StdUtil.getInstance().createHashMap()
            if (jIsNil(lineNumberReader)):
                let fileVector: BasicArrayList = SubDirectory.getInstance().search(filePath, AbFile.createAbFile(FilePathData.getInstance().PATH_START))
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().OS):
                    this.logUtil.putF(newStringMaker().append("Cpu File BasicArrayList Size: ").appendint(fileVector.size()).toString(), this, this.commonStrings.CONSTRUCTOR)
                if (not fileVector.isEmpty()):
                    var file: AbFile = AbFile(JObject(fileVector.get(0)))
                    lineNumberReader = newLineNumberReader(newFileReader(file.getPath()))
            if (not jIsNil(lineNumberReader)):
                var nextLine: string = lineNumberReader.readLine()
                while (not jIsNil(nextLine)):
                    var index: int32 = jIndexOf(nextLine, uint16(ord(':')))
                    if index >= 0:
                        var key: string = jSubstring(nextLine, 0, index)
                        var valueIndex: int32 = index +% 1
                        var value: string = jSubstring(nextLine, valueIndex, jLength(nextLine))
                        if jIndexOf(key, CpuInfo.PROCESSOR.toString()) >= 0:
                            this.cpuHashMap.put(CpuInfo.PROCESSOR, value)
                        if jIndexOf(key, CpuInfo.VENDORID.toString()) >= 0:
                            this.cpuHashMap.put(CpuInfo.VENDORID, value)
                        if jIndexOf(key, CpuInfo.CPUFAMILY.toString()) >= 0:
                            this.cpuHashMap.put(CpuInfo.CPUFAMILY, value)
                        if jIndexOf(key, CpuInfo.MODEL.toString()) >= 0:
                            this.cpuHashMap.put(CpuInfo.MODEL, value)
                        if jIndexOf(key, CpuInfo.MODELNAME.toString()) >= 0:
                            this.cpuHashMap.put(CpuInfo.MODELNAME, value)
                        if jIndexOf(key, CpuInfo.STEPPING.toString()) >= 0:
                            this.cpuHashMap.put(CpuInfo.STEPPING, value)
                        if jIndexOf(key, CpuInfo.CPUMHZ.toString()) >= 0:
                            this.cpuHashMap.put(CpuInfo.CPUMHZ, value)
                        if jIndexOf(key, CpuInfo.CACHESIZE.toString()) >= 0:
                            this.cpuHashMap.put(CpuInfo.CACHESIZE, value)
                    nextLine = lineNumberReader.readLine()
        finally:
            if (not jIsNil(lineNumberReader)):
                lineNumberReader.close()

method getProcessor*(this: Cpu): string {.discardable.} =
        return jCastString(this.cpuHashMap.get(CpuInfo.PROCESSOR))

method getVendorId*(this: Cpu): string {.discardable.} =
        return jCastString(this.cpuHashMap.get(CpuInfo.VENDORID))

method getCpuFamily*(this: Cpu): string {.discardable.} =
        return jCastString(this.cpuHashMap.get(CpuInfo.CPUFAMILY))

method getModel*(this: Cpu): string {.discardable.} =
        return jCastString(this.cpuHashMap.get(CpuInfo.MODEL))

method getModelName*(this: Cpu): string {.discardable.} =
        return jCastString(this.cpuHashMap.get(CpuInfo.MODELNAME))

method getStepping*(this: Cpu): string {.discardable.} =
        return jCastString(this.cpuHashMap.get(CpuInfo.STEPPING))

method getCpuSpeed*(this: Cpu): string {.discardable.} =
        return jCastString(this.cpuHashMap.get(CpuInfo.CPUMHZ))

method getCacheSize*(this: Cpu): string {.discardable.} =
        return jCastString(this.cpuHashMap.get(CpuInfo.CACHESIZE))

method compareTo*(this: Cpu, cpuInterface: CpuInterface): bool {.discardable.} =
        return true

method compareTo*(this: Cpu, componentInterface: HardwareComponentInterface): bool {.discardable.} =
        return true

method toString*(this: Cpu): string {.discardable.} =
        let commonLabels: CommonLabels = CommonLabels.getInstance()
        let commonSeps: CommonSeps = CommonSeps.getInstance()
        let stringMaker: StringMaker = newStringMaker()
        stringMaker.append(CpuInfo.PROCESSOR.toString()).append(commonLabels.COLON_SEP).append(this.getProcessor())
        stringMaker.append(commonSeps.NEW_LINE)
        stringMaker.append(CpuInfo.VENDORID.toString()).append(commonLabels.COLON_SEP).append(this.getVendorId())
        stringMaker.append(commonSeps.NEW_LINE)
        stringMaker.append(CpuInfo.CPUFAMILY.toString()).append(commonLabels.COLON_SEP).append(this.getCpuFamily())
        stringMaker.append(commonSeps.NEW_LINE)
        stringMaker.append(CpuInfo.MODEL.toString()).append(commonLabels.COLON_SEP).append(this.getModel())
        stringMaker.append(commonSeps.NEW_LINE)
        stringMaker.append(CpuInfo.MODELNAME.toString()).append(commonLabels.COLON_SEP).append(this.getModelName())
        stringMaker.append(commonSeps.NEW_LINE)
        stringMaker.append(CpuInfo.STEPPING.toString()).append(commonLabels.COLON_SEP).append(this.getStepping())
        stringMaker.append(commonSeps.NEW_LINE)
        stringMaker.append(CpuInfo.CPUMHZ.toString()).append(commonLabels.COLON_SEP).append(this.getCpuSpeed())
        stringMaker.append(commonSeps.NEW_LINE)
        stringMaker.append(CpuInfo.CACHESIZE.toString()).append(commonLabels.COLON_SEP).append(this.getCacheSize())
        return stringMaker.toString()

