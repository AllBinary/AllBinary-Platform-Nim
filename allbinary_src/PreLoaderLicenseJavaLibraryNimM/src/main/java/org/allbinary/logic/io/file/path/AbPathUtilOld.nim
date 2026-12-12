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
# package org.allbinary.logic.io.file.path

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/io/file/FilePathData as FilePathDataModule
export FilePathDataModule
import org/allbinary/logic/io/path/AbFilePath as AbFilePathModule
export AbFilePathModule
import org/allbinary/logic/io/path/AbPath as AbPathModule
export AbPathModule
import org/allbinary/logic/io/path/AbPathData as AbPathDataModule
export AbPathDataModule

#Used to correct user input for paths
type
    AbPathUtilOld* = ref object of JObject
        logUtil*: LogUtil
        abPathData*: AbPathData
        filePathData*: FilePathData

proc newAbPathUtilOld*(): AbPathUtilOld
proc initAbPathUtilOld*(this: AbPathUtilOld)
proc getInstance*(t: typedesc[AbPathUtilOld]): AbPathUtilOld {.discardable.}
method getExtension*(this: AbPathUtilOld, abFilePath: AbFilePath): string {.base, discardable.}
method getExtension*(this: AbPathUtilOld, abPath: AbPath): string {.base, discardable.}
method getExtension*(this: AbPathUtilOld, filePath: string): string {.base, discardable.}
method getWithoutExtension*(this: AbPathUtilOld, abFilePath: AbFilePath): string {.base, discardable.}
method getWithoutExtension*(this: AbPathUtilOld, abPath: AbPath): string {.base, discardable.}
method getWithoutExtension*(this: AbPathUtilOld, filePath: string): string {.base, discardable.}
method isValid*(this: AbPathUtilOld, path: string): bool {.base, discardable.}
method isValidStart*(this: AbPathUtilOld, path: string): bool {.base, discardable.}
method isValidEnd*(this: AbPathUtilOld, path: string): bool {.base, discardable.}
method adjustStart*(this: AbPathUtilOld, path: string): string {.base, discardable.}
method adjustEnd*(this: AbPathUtilOld, path: string): string {.base, discardable.}
method adjust*(this: AbPathUtilOld, path: string): string {.base, discardable.}
method getNameFromPath*(this: AbPathUtilOld, categoryPath: string): string {.base, discardable.}
method removeNameFromPath*(this: AbPathUtilOld, categoryPath: string): AbPath {.base, discardable.}

var AbPathUtilOld_MINValue: int32
var AbPathUtilOld_MINSet = false
var AbPathUtilOld_MINFailed = false
proc MIN*(t: typedesc[AbPathUtilOld]): int32 =
    if not AbPathUtilOld_MINSet:
        AbPathUtilOld_MINSet = true
        try:
            AbPathUtilOld_MINValue = 4
        except JException:
            AbPathUtilOld_MINFailed = true
            raise
    elif AbPathUtilOld_MINFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AbPathUtilOld")
    AbPathUtilOld_MINValue

import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/logic/string/StringValidationUtil as StringValidationUtilModule
export StringValidationUtilModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule

var AbPathUtilOld_instanceValue: AbPathUtilOld
var AbPathUtilOld_instanceSet = false
var AbPathUtilOld_instanceFailed = false
proc instance*(t: typedesc[AbPathUtilOld]): AbPathUtilOld =
    if not AbPathUtilOld_instanceSet:
        AbPathUtilOld_instanceSet = true
        try:
            AbPathUtilOld_instanceValue = newAbPathUtilOld()
        except JException:
            AbPathUtilOld_instanceFailed = true
            raise
    elif AbPathUtilOld_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AbPathUtilOld")
    AbPathUtilOld_instanceValue


# Java field initializers run after the base initializer
proc initFieldsAbPathUtilOld(this: AbPathUtilOld) =
    this.logUtil = LogUtil.getInstance()
    this.abPathData = AbPathData.getInstance()
    this.filePathData = FilePathData.getInstance()
    discard

proc getInstance*(t: typedesc[AbPathUtilOld]): AbPathUtilOld {.discardable.} =
        return AbPathUtilOld.instance

proc initAbPathUtilOld*(this: AbPathUtilOld) =
        this.initFieldsAbPathUtilOld()
        discard

proc newAbPathUtilOld*(): AbPathUtilOld =
    result = jnewNamed(AbPathUtilOld(), "org.allbinary.logic.io.file.path.AbPathUtilOld")
    initAbPathUtilOld(result)

method getExtension*(this: AbPathUtilOld, abFilePath: AbFilePath): string {.base, discardable.} =
        return this.getExtension(abFilePath.toString())

method getExtension*(this: AbPathUtilOld, abPath: AbPath): string {.base, discardable.} =
        return this.getExtension(abPath.toString())

method getExtension*(this: AbPathUtilOld, filePath: string): string {.base, discardable.} =
        if jLength(filePath) < AbPathUtilOld.MIN:
            raise newJException("Exception", "Could not be a file path since its less that 4 characters")
        var beginIndex: int32 = jLength(filePath) -% AbPathUtilOld.MIN
        var extension: string = jSubstring(filePath, beginIndex +% 1)
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            this.logUtil.putF(jstr("FileExtension: ") & jstr(extension), this, "getExtension()")
        return extension

method getWithoutExtension*(this: AbPathUtilOld, abFilePath: AbFilePath): string {.base, discardable.} =
        return this.getWithoutExtension(abFilePath.toString())

method getWithoutExtension*(this: AbPathUtilOld, abPath: AbPath): string {.base, discardable.} =
        return this.getWithoutExtension(abPath.toString())

method getWithoutExtension*(this: AbPathUtilOld, filePath: string): string {.base, discardable.} =
        if jLength(filePath) < AbPathUtilOld.MIN:
            raise newJException("Exception", "Could not be a file path since its less that 4 characters")
        var endIndex: int32 = jLength(filePath) -% AbPathUtilOld.MIN
        var pathWithoutExtension: string = jSubstring(filePath, 0, endIndex)
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            this.logUtil.putF(jstr("FileWithoutExtension: ") & jstr(pathWithoutExtension), this, "getWithoutExtension()")
        return pathWithoutExtension

method isValid*(this: AbPathUtilOld, path: string): bool {.base, discardable.} =
        if this.isValidStart(path):
            if this.isValidEnd(path):
                return true
        return false

method isValidStart*(this: AbPathUtilOld, path: string): bool {.base, discardable.} =
        if jCharAt(path, 0) == this.abPathData.SEPARATORCHAR:
            return true
        else:
            return false

method isValidEnd*(this: AbPathUtilOld, path: string): bool {.base, discardable.} =
        if StringValidationUtil.getInstance().isEmpty(path):
            return false
        if jCharAt(path, jLength(path) -% 1) == this.abPathData.SEPARATORCHAR:
            return true
        else:
            return false

method adjustStart*(this: AbPathUtilOld, path: string): string {.base, discardable.} =
        var path = path
        if (not this.isValidStart(path)):
            path = jstr(this.abPathData.SEPARATOR) & jstr(path)
        return path

method adjustEnd*(this: AbPathUtilOld, path: string): string {.base, discardable.} =
        var path = path
        if (not this.isValidEnd(path)):
            path = jstr(path) & jstr(this.abPathData.SEPARATOR)
        return path

method adjust*(this: AbPathUtilOld, path: string): string {.base, discardable.} =
        var path = path
        if StringValidationUtil.getInstance().isEmpty(path):
            return this.abPathData.SEPARATOR
        if jIndexOf(path, "\\") >= 0:
            path = jReplace(path, uint16(ord('\\')), this.abPathData.SEPARATORCHAR)
        return path

method getNameFromPath*(this: AbPathUtilOld, categoryPath: string): string {.base, discardable.} =
        var endIndex: int32 = jLastIndexOf(categoryPath, this.abPathData.SEPARATOR)
        if endIndex < 0:
            endIndex = jLastIndexOf(categoryPath, this.filePathData.SEPARATORCHAR)
        if endIndex < 0:
            return categoryPath
        if jLength(categoryPath) == endIndex +% 1:
            var categoryName: string = jSubstring(categoryPath, 0, endIndex)
            return this.getNameFromPath(categoryName)
        else:
            var categoryName: string = jSubstring(categoryPath, endIndex +% 1)
            return categoryName

method removeNameFromPath*(this: AbPathUtilOld, categoryPath: string): AbPath {.base, discardable.} =
        var endIndex: int32 = jLastIndexOf(categoryPath, this.abPathData.SEPARATOR)
        if endIndex < 0:
            endIndex = jLastIndexOf(categoryPath, this.filePathData.SEPARATORCHAR)
        if endIndex < 0:
            return AbPath.createAbPath()
        if jLength(categoryPath) == endIndex +% 1:
            return this.removeNameFromPath(jSubstring(categoryPath, 0, endIndex -% 1))
        else:
            var categoryName: string = jSubstring(categoryPath, 0, endIndex)
            return newAbPath(categoryName, StringUtil.getInstance().EMPTY_STRING)

when defined(jStaticCheck):
    proc jStaticCheckAbPathUtilOld() {.used.} =
        discard AbPathUtilOld.getInstance()
        discard AbPathUtilOld.instance


when defined(jClinits):
    proc jclinitAbPathUtilOld*() =
        discard AbPathUtilOld.instance


