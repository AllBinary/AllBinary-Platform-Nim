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

type
    FileData* = ref object of JObject
        NAME*: string
        ISFILE*: string
        ISDIRECTORY*: string
        ISHIDDEN*: string
        ISABSOLUTE*: string
        ROOT_NAME*: string
        PATH*: string
        ABSOLUTE_PATH*: string
        CANONICAL_PATH*: string
        PARENT*: string
        MINLEN*: int32
        MAXLEN*: int32
        MAXIMAGEFILESIZE*: int32
        MINIMAGEFILESIZE*: int32
        MAXDOWNLOADABLEFILESIZE*: int32
        MINDOWNLOADABLEFILESIZE*: int32

proc newFileData*(): FileData
proc initFileData*(this: FileData)
proc getInstance*(t: typedesc[FileData]): FileData {.discardable.}


var FileData_instanceValue: FileData
var FileData_instanceSet = false
var FileData_instanceFailed = false
proc instance*(t: typedesc[FileData]): FileData =
    if not FileData_instanceSet:
        FileData_instanceSet = true
        try:
            FileData_instanceValue = newFileData()
        except JException:
            FileData_instanceFailed = true
            raise
    elif FileData_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class FileData")
    FileData_instanceValue


# Java field initializers run after the base initializer
proc initFieldsFileData(this: FileData) =
    this.NAME = "FILE_NAME"
    this.ISFILE = "FILE_ISFILE"
    this.ISDIRECTORY = "FILE_ISDIRECTORY"
    this.ISHIDDEN = "FILE_ISHIDDEN"
    this.ISABSOLUTE = "FILE_ISABSOLUTE"
    this.ROOT_NAME = "FILE_ROOT_NAME"
    this.PATH = "FILE_PATH"
    this.ABSOLUTE_PATH = "FILE_ABSOLUTE_PATH"
    this.CANONICAL_PATH = "FILE_CANONICAL_PATH"
    this.PARENT = "FILE_PARENT"
    this.MINLEN = 1
    this.MAXLEN = 120
    this.MAXIMAGEFILESIZE = 1048576
    this.MINIMAGEFILESIZE = 32
    this.MAXDOWNLOADABLEFILESIZE = 1048576 * 20
    this.MINDOWNLOADABLEFILESIZE = 1
    discard

proc getInstance*(t: typedesc[FileData]): FileData {.discardable.} =
        return FileData.instance

proc initFileData*(this: FileData) =
        this.initFieldsFileData()
        discard

proc newFileData*(): FileData =
    result = jnewNamed(FileData(), "org.allbinary.logic.io.file.FileData")
    initFileData(result)

when defined(jStaticCheck):
    proc jStaticCheckFileData() {.used.} =
        discard FileData.getInstance()
        discard FileData.instance


when defined(jClinits):
    proc jclinitFileData*() =
        discard FileData.instance


