#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2026 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary.logic.io.file

{.warning[UnusedImport]: off.}
import allbinary_java
import java/io/InputStream as InputStreamModule
export InputStreamModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule

#HTMLForJ2ME
type
    AbFileSystem* = ref object of JObject
        logUtil*: LogUtil
        commonStrings*: CommonStrings

proc newAbFileSystem*(): AbFileSystem
proc getInstance*(t: typedesc[AbFileSystem]): AbFileSystem {.discardable.}
method isDirectoryOrFile*(this: AbFileSystem, path: string): bool {.base, discardable.}
method isDirectory*(this: AbFileSystem, path: string): bool {.base, discardable.}
method getFilesAsStringArrayForPath*(this: AbFileSystem, currentDirPath: string): JArray[string] {.base, discardable.}
method readAsString*(this: AbFileSystem, fileName: string): string {.base, discardable.}
method readAsString*(this: AbFileSystem, fileName: string, bytes: JArray[int8]): string {.base, discardable.}
method close*(this: AbFileSystem, closeable: JObject): bool {.base, discardable.}

import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule

var AbFileSystem_instanceValue: AbFileSystem
var AbFileSystem_instanceSet = false
var AbFileSystem_instanceFailed = false
proc instance*(t: typedesc[AbFileSystem]): AbFileSystem =
    if not AbFileSystem_instanceSet:
        AbFileSystem_instanceSet = true
        try:
            AbFileSystem_instanceValue = newAbFileSystem()
        except JException:
            AbFileSystem_instanceFailed = true
            raise
    elif AbFileSystem_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AbFileSystem")
    AbFileSystem_instanceValue


# Java field initializers run after the base initializer
proc initFieldsAbFileSystem(this: AbFileSystem) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    discard

proc initAbFileSystem*(this: AbFileSystem) =
    this.initFieldsAbFileSystem()

proc newAbFileSystem*(): AbFileSystem =
    result = jnewNamed(AbFileSystem(), "org.allbinary.logic.io.file.AbFileSystem")
    initAbFileSystem(result)

proc getInstance*(t: typedesc[AbFileSystem]): AbFileSystem {.discardable.} =
        return AbFileSystem.instance

method isDirectoryOrFile*(this: AbFileSystem, path: string): bool {.base, discardable.} =
        return false

method isDirectory*(this: AbFileSystem, path: string): bool {.base, discardable.} =
        return false

method getFilesAsStringArrayForPath*(this: AbFileSystem, currentDirPath: string): JArray[string] {.base, discardable.} =
        return StringUtil.getInstance().getArrayInstance()

method readAsString*(this: AbFileSystem, fileName: string): string {.base, discardable.} =
        let bytes: JArray[int8] = newJArray[int8](1000000, default(int8))
        return this.readAsString(fileName, bytes)

method readAsString*(this: AbFileSystem, fileName: string, bytes: JArray[int8]): string {.base, discardable.} =
        return StringUtil.getInstance().EMPTY_STRING

method close*(this: AbFileSystem, closeable: JObject): bool {.base, discardable.} =
        try:
            if (not jIsNil(closeable)):
                let inputStream: InputStream = (InputStream(JObject(closeable)))
                inputStream.close()
            return true
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CLOSE, e)
            return false

when defined(jStaticCheck):
    proc jStaticCheckAbFileSystem() {.used.} =
        discard AbFileSystem.getInstance()
        discard AbFileSystem.instance


when defined(jClinits):
    proc jclinitAbFileSystem*() =
        discard AbFileSystem.instance


