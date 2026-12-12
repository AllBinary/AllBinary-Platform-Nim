#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2025 AllBinary 
   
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
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule

type
    FileUnamedUtil* = ref object of JObject
        commonSeps*: CommonSeps

proc newFileUnamedUtil*(): FileUnamedUtil
proc getInstance*(t: typedesc[FileUnamedUtil]): FileUnamedUtil {.discardable.}
method process*(this: FileUnamedUtil, string: string): string {.base, discardable.}


var FileUnamedUtil_instanceValue: FileUnamedUtil
var FileUnamedUtil_instanceSet = false
var FileUnamedUtil_instanceFailed = false
proc instance*(t: typedesc[FileUnamedUtil]): FileUnamedUtil =
    if not FileUnamedUtil_instanceSet:
        FileUnamedUtil_instanceSet = true
        try:
            FileUnamedUtil_instanceValue = newFileUnamedUtil()
        except JException:
            FileUnamedUtil_instanceFailed = true
            raise
    elif FileUnamedUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class FileUnamedUtil")
    FileUnamedUtil_instanceValue


# Java field initializers run after the base initializer
proc initFieldsFileUnamedUtil(this: FileUnamedUtil) =
    this.commonSeps = CommonSeps.getInstance()
    discard

proc initFileUnamedUtil*(this: FileUnamedUtil) =
    this.initFieldsFileUnamedUtil()

proc newFileUnamedUtil*(): FileUnamedUtil =
    result = jnewNamed(FileUnamedUtil(), "org.allbinary.logic.io.file.FileUnamedUtil")
    initFileUnamedUtil(result)

proc getInstance*(t: typedesc[FileUnamedUtil]): FileUnamedUtil {.discardable.} =
        return FileUnamedUtil.instance

method process*(this: FileUnamedUtil, string: string): string {.base, discardable.} =
        var simplifiedString: string = jToLowerCase(string)
        simplifiedString = jReplace(simplifiedString, this.commonSeps.SPACE, this.commonSeps.UNDERSCORE)
        simplifiedString = jReplace(simplifiedString, this.commonSeps.DASH, this.commonSeps.UNDERSCORE)
        return simplifiedString

when defined(jStaticCheck):
    proc jStaticCheckFileUnamedUtil() {.used.} =
        discard FileUnamedUtil.getInstance()
        discard FileUnamedUtil.instance


when defined(jClinits):
    proc jclinitFileUnamedUtil*() =
        discard FileUnamedUtil.instance


