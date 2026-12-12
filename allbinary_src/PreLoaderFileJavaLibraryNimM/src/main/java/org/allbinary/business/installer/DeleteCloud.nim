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
    DeleteCloud* = ref object of JObject
        logUtil*: LogUtil

proc newDeleteCloud*(): DeleteCloud
proc initDeleteCloud*(this: DeleteCloud)
method delete*(this: DeleteCloud, prePath: string, current: int32, total: int32): bool {.base, discardable.}

import org/allbinary/globals/URLGLOBALS as URLGLOBALSModule
export URLGLOBALSModule
import org/allbinary/logic/communication/http/file/upload/FileUploadData as FileUploadDataModule
export FileUploadDataModule
import org/allbinary/logic/io/AbIOSystem as AbIOSystemModule
export AbIOSystemModule
import org/allbinary/logic/io/file/AbFile as AbFileModule
export AbFileModule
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
proc initFieldsDeleteCloud(this: DeleteCloud) =
    this.logUtil = LogUtil.getInstance()
    discard

proc initDeleteCloud*(this: DeleteCloud) =
        this.initFieldsDeleteCloud()
        discard

proc newDeleteCloud*(): DeleteCloud =
    result = jnewNamed(DeleteCloud(), "org.allbinary.business.installer.DeleteCloud")
    initDeleteCloud(result)

method delete*(this: DeleteCloud, prePath: string, current: int32, total: int32): bool {.base, discardable.} =
        try:
            if AbIOSystem.getInstance().isType("com.vobject.appengine.java.io"):
                let stringBuffer: StringMaker = newStringMaker()
                stringBuffer.append(URLGLOBALS.getWebappPath())
                stringBuffer.append(prePath)
                let path: AbPath = newAbPath(stringBuffer.toString(), StringUtil.getInstance().EMPTY_STRING)
                let file: AbFile = AbFile.createAbFileFromAbPath(path)
                let fileBasicArrayList: BasicArrayList = Directory.getInstance().search(file, true)
                var size: int32 = fileBasicArrayList.size()
                stringBuffer.delete(0, stringBuffer.length())
                stringBuffer.append("Searched: ")
                stringBuffer.append(path.toFileSystemString())
                stringBuffer.append(" BasicArrayList: ")
                stringBuffer.appendint(size)
                var portion: int32 = size div total +% 1
                var start: int32 = portion *% current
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
                        try:
                            if nextFile.getPath().indexOf(FileUploadData.getInstance().FILE) < 0:
                                nextFile.delete()
                        except CatchableError as jcaught:
                            discard
                this.logUtil.putF("Deleted Files From Cloud", this, "initialize()")
            return true
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put("Unable to copy installer files into cloud", this, "initialize()", e)
            return false

