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
# package org.allbinary.logic.io.file

{.warning[UnusedImport]: off.}
import allbinary_java
import java/nio/channels/FileChannel as FileChannelModule
export FileChannelModule
import java/nio/channels/FileLock as FileLockModule
export FileLockModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/io/AbFileOutputStream as AbFileOutputStreamModule
export AbFileOutputStreamModule
import org/allbinary/logic/io/file/AbFile as AbFileModule
export AbFileModule

type
    FileLockUtil* = ref object of JObject
        logUtil*: LogUtil

proc newFileLockUtil*(): FileLockUtil
proc initFileLockUtil*(this: FileLockUtil)
proc getInstance*(t: typedesc[FileLockUtil]): FileLockUtil {.discardable.}
method getAll*(this: FileLockUtil, vector: BasicArrayList, isReturnOnFailure: bool): BasicArrayList {.base, discardable.}
method getAllPossible*(this: FileLockUtil, vector: BasicArrayList): BasicArrayList {.base, discardable.}
method getAllOrNone*(this: FileLockUtil, vector: BasicArrayList): BasicArrayList {.base, discardable.}
method getLock*(this: FileLockUtil, file: AbFile): FileLock {.base, discardable.}
method getLock*(this: FileLockUtil, fileOutputStream: AbFileOutputStream): FileLock {.base, discardable.}
method getLock*(this: FileLockUtil, fileChannel: FileChannel): FileLock {.base, discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/logic/io/StreamUtil as StreamUtilModule
export StreamUtilModule

var FileLockUtil_instanceValue: FileLockUtil
var FileLockUtil_instanceSet = false
var FileLockUtil_instanceFailed = false
proc instance*(t: typedesc[FileLockUtil]): FileLockUtil =
    if not FileLockUtil_instanceSet:
        FileLockUtil_instanceSet = true
        try:
            FileLockUtil_instanceValue = newFileLockUtil()
        except JException:
            FileLockUtil_instanceFailed = true
            raise
    elif FileLockUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class FileLockUtil")
    FileLockUtil_instanceValue


# Java field initializers run after the base initializer
proc initFieldsFileLockUtil(this: FileLockUtil) =
    this.logUtil = LogUtil.getInstance()
    discard

proc getInstance*(t: typedesc[FileLockUtil]): FileLockUtil {.discardable.} =
        return FileLockUtil.instance

proc initFileLockUtil*(this: FileLockUtil) =
        this.initFieldsFileLockUtil()
        discard

proc newFileLockUtil*(): FileLockUtil =
    result = jnewNamed(FileLockUtil(), "org.allbinary.logic.io.file.FileLockUtil")
    initFileLockUtil(result)

method getAll*(this: FileLockUtil, vector: BasicArrayList, isReturnOnFailure: bool): BasicArrayList {.base, discardable.} =
        var fileLockVector: BasicArrayList = newBasicArrayListD()
        let size: int32 = vector.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var file: AbFile = AbFile(JObject(vector.get(index)))
                var fileLock: FileLock = this.getLock(file)
                if (not jIsNil(fileLock)):
                    this.logUtil.putF(jstr("File Lock Obtained: ") & jstr(file.getAbsolutePath()), this, "getAll")
                    fileLockVector.add(fileLock)
                    discard
                elif isReturnOnFailure:
                    this.logUtil.putF(jstr("Total Locks Obtained: ") & jstr(fileLockVector.size()), this, "getAll")
                    return fileLockVector
        this.logUtil.putF(jstr("Total Locks Obtained: ") & jstr(fileLockVector.size()), this, "getAll")
        return fileLockVector

method getAllPossible*(this: FileLockUtil, vector: BasicArrayList): BasicArrayList {.base, discardable.} =
        return this.getAll(vector, false)

method getAllOrNone*(this: FileLockUtil, vector: BasicArrayList): BasicArrayList {.base, discardable.} =
        var fileLockVector: BasicArrayList = this.getAll(vector, true)
        if vector.size() != fileLockVector.size():
            return newBasicArrayListD()
        else:
            return fileLockVector

method getLock*(this: FileLockUtil, file: AbFile): FileLock {.base, discardable.} =
        try:
            return this.getLock(AbFileOutputStream.createFromAbFileAppend(file, true))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put("Exception returns null", this, "getLock", e)
            return nil
        finally:
            discard

method getLock*(this: FileLockUtil, fileOutputStream: AbFileOutputStream): FileLock {.base, discardable.} =
        try:
            var fileLock: FileLock = this.getLock(fileOutputStream.getChannel())
            return fileLock
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put("Exception returns null", this, "getLock", e)
            return nil
        finally:
            this.logUtil.putF("Finally - Closing FileOutputStream", this, "getLock")
            StreamUtil.getInstance().close(fileOutputStream)

method getLock*(this: FileLockUtil, fileChannel: FileChannel): FileLock {.base, discardable.} =
        try:
            var fileLock: FileLock = fileChannel.tryLock()
            return fileLock
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put("Exception returns null", this, "getLock", e)
            return nil
        finally:
            this.logUtil.putF("Finally - Closing FileChannel", this, "getLock")
            fileChannel.close()

when defined(jStaticCheck):
    proc jStaticCheckFileLockUtil() {.used.} =
        discard FileLockUtil.getInstance()
        discard FileLockUtil.instance


when defined(jClinits):
    proc jclinitFileLockUtil*() =
        discard FileLockUtil.instance


