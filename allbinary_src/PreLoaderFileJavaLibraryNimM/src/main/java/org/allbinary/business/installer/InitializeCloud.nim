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
# package org.allbinary.business.installer

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule

type
    InitializeCloud* = ref object of JObject
        logUtil*: LogUtil

proc newInitializeCloud*(): InitializeCloud
proc initInitializeCloud*(this: InitializeCloud)
method initialize*(this: InitializeCloud, cloud: string, overwriteNewer: bool, overwriteAll: bool, current: int32, total: int32): bool {.base, discardable.}

var InitializeCloud_CLOUDValue: string
var InitializeCloud_CLOUDSet = false
var InitializeCloud_CLOUDFailed = false
proc CLOUD*(t: typedesc[InitializeCloud]): string =
    if not InitializeCloud_CLOUDSet:
        InitializeCloud_CLOUDSet = true
        try:
            InitializeCloud_CLOUDValue = "cloud/"
        except JException:
            InitializeCloud_CLOUDFailed = true
            raise
    elif InitializeCloud_CLOUDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class InitializeCloud")
    InitializeCloud_CLOUDValue

var InitializeCloud_CLOUD_UPDATEValue: string
var InitializeCloud_CLOUD_UPDATESet = false
var InitializeCloud_CLOUD_UPDATEFailed = false
proc CLOUD_UPDATE*(t: typedesc[InitializeCloud]): string =
    if not InitializeCloud_CLOUD_UPDATESet:
        InitializeCloud_CLOUD_UPDATESet = true
        try:
            InitializeCloud_CLOUD_UPDATEValue = "cloudupdate/"
        except JException:
            InitializeCloud_CLOUD_UPDATEFailed = true
            raise
    elif InitializeCloud_CLOUD_UPDATEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class InitializeCloud")
    InitializeCloud_CLOUD_UPDATEValue

import org/allbinary/globals/PATH_GLOBALS as PATH_GLOBALSModule
export PATH_GLOBALSModule
import org/allbinary/globals/URLGLOBALS as URLGLOBALSModule
export URLGLOBALSModule
import org/allbinary/logic/io/AbIOSystem as AbIOSystemModule
export AbIOSystemModule
import org/allbinary/logic/io/file/AbFile as AbFileModule
export AbFileModule
import org/allbinary/logic/io/file/FileUtil as FileUtilModule
export FileUtilModule
import org/allbinary/logic/io/file/directory/Directory as DirectoryModule
export DirectoryModule
import org/allbinary/logic/io/path/AbPath as AbPathModule
export AbPathModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule


# Java field initializers run after the base initializer
proc initFieldsInitializeCloud(this: InitializeCloud) =
    this.logUtil = LogUtil.getInstance()
    discard

proc initInitializeCloud*(this: InitializeCloud) =
        this.initFieldsInitializeCloud()
        discard

proc newInitializeCloud*(): InitializeCloud =
    result = jnewNamed(InitializeCloud(), "org.allbinary.business.installer.InitializeCloud")
    initInitializeCloud(result)

method initialize*(this: InitializeCloud, cloud: string, overwriteNewer: bool, overwriteAll: bool, current: int32, total: int32): bool {.base, discardable.} =
        try:
            if AbIOSystem.getInstance().isType("com.vobject.appengine.java.io"):
                let stringBuffer: StringMaker = newStringMaker()
                stringBuffer.append(URLGLOBALS.getWebappPath())
                stringBuffer.append(cloud)
                stringBuffer.append(PATH_GLOBALS.getInstance().DATA_PATH)
                let path: AbPath = newAbPath(stringBuffer.toString(), StringUtil.getInstance().EMPTY_STRING)
                stringBuffer.delete(0, stringBuffer.length())
                stringBuffer.append(URLGLOBALS.getWebappPath())
                let realPath: AbPath = newAbPath(stringBuffer.toString(), StringUtil.getInstance().EMPTY_STRING)
                let file: AbFile = AbFile.createAbFileFromAbPath(path)
                let fileBasicArrayList: BasicArrayList = Directory.getInstance().search(file, true)
                let size: int32 = fileBasicArrayList.size()
                stringBuffer.delete(0, stringBuffer.length())
                stringBuffer.append("Searched: ")
                stringBuffer.append(path.toFileSystemString())
                stringBuffer.append(" BasicArrayList: ")
                stringBuffer.appendint(size)
                let portion: int32 = size div total +% 1
                let start: int32 = portion *% current
                var `end`: int32 = start +% portion
                if `end` > size:
                    `end` = size
                stringBuffer.append(" Section: ")
                stringBuffer.appendint(start)
                stringBuffer.append(" - ")
                stringBuffer.appendint(`end`)
                this.logUtil.putF(stringBuffer.toString(), this, "initialize()")
                var nextFile: AbFile = nil
                block:
                    var index: int32 = start
                    while index < `end`:
                        defer: index = index +% 1
                        nextFile = AbFile(JObject(fileBasicArrayList.get(index)))
                        if nextFile.isDirectory():
                            discard
                        else:
                            FileUtil.getInstance().copyToCloud(nextFile, path, realPath, cloud, overwriteNewer, overwriteAll)
                this.logUtil.putF("Copied Files To Cloud", this, "initialize()")
            return true
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put("Unable to copy installer files into cloud", this, "initialize()", e)
            return false

