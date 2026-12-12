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
# package org.allbinary.logic.communication.http.file.upload

{.warning[UnusedImport]: off.}
import allbinary_java

type
    FileUploadData* = ref object of JObject
        FILE*: string
        UPLOAD_TO_FILE_PATH*: string
        FILE_DATA*: string

proc newFileUploadData*(): FileUploadData
proc getInstance*(t: typedesc[FileUploadData]): FileUploadData {.discardable.}


var FileUploadData_instanceValue: FileUploadData
var FileUploadData_instanceSet = false
var FileUploadData_instanceFailed = false
proc instance*(t: typedesc[FileUploadData]): FileUploadData =
    if not FileUploadData_instanceSet:
        FileUploadData_instanceSet = true
        try:
            FileUploadData_instanceValue = newFileUploadData()
        except JException:
            FileUploadData_instanceFailed = true
            raise
    elif FileUploadData_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class FileUploadData")
    FileUploadData_instanceValue


# Java field initializers run after the base initializer
proc initFieldsFileUploadData(this: FileUploadData) =
    this.FILE = "download_file_permissions.xml"
    this.UPLOAD_TO_FILE_PATH = "FILE_UPLOAD_UPLOAD_TO_FILE_PATH"
    this.FILE_DATA = "FILE_UPLOAD_FILE_DATA"
    discard

proc initFileUploadData*(this: FileUploadData) =
    this.initFieldsFileUploadData()

proc newFileUploadData*(): FileUploadData =
    result = jnewNamed(FileUploadData(), "org.allbinary.logic.communication.http.file.upload.FileUploadData")
    initFileUploadData(result)

proc getInstance*(t: typedesc[FileUploadData]): FileUploadData {.discardable.} =
        return FileUploadData.instance

when defined(jStaticCheck):
    proc jStaticCheckFileUploadData() {.used.} =
        discard FileUploadData.getInstance()
        discard FileUploadData.instance


when defined(jClinits):
    proc jclinitFileUploadData*() =
        discard FileUploadData.instance


