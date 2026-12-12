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
import org/allbinary/logic/io/path/AbPath as AbPathModule
export AbPathModule

type
    HttpFilePermissionsUtil* = ref object of JObject

proc newHttpFilePermissionsUtil*(): HttpFilePermissionsUtil
proc getInstance*(t: typedesc[HttpFilePermissionsUtil]): HttpFilePermissionsUtil {.discardable.}
method create*(this: HttpFilePermissionsUtil, path: AbPath) {.base.}

import org/allbinary/logic/io/file/AbFile as AbFileModule
export AbFileModule

var HttpFilePermissionsUtil_instanceValue: HttpFilePermissionsUtil
var HttpFilePermissionsUtil_instanceSet = false
var HttpFilePermissionsUtil_instanceFailed = false
proc instance*(t: typedesc[HttpFilePermissionsUtil]): HttpFilePermissionsUtil =
    if not HttpFilePermissionsUtil_instanceSet:
        HttpFilePermissionsUtil_instanceSet = true
        try:
            HttpFilePermissionsUtil_instanceValue = newHttpFilePermissionsUtil()
        except JException:
            HttpFilePermissionsUtil_instanceFailed = true
            raise
    elif HttpFilePermissionsUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class HttpFilePermissionsUtil")
    HttpFilePermissionsUtil_instanceValue


proc initHttpFilePermissionsUtil*(this: HttpFilePermissionsUtil) =
    discard

proc newHttpFilePermissionsUtil*(): HttpFilePermissionsUtil =
    result = jnewNamed(HttpFilePermissionsUtil(), "org.allbinary.logic.communication.http.file.upload.HttpFilePermissionsUtil")
    initHttpFilePermissionsUtil(result)

proc getInstance*(t: typedesc[HttpFilePermissionsUtil]): HttpFilePermissionsUtil {.discardable.} =
        return HttpFilePermissionsUtil.instance

method create*(this: HttpFilePermissionsUtil, path: AbPath) {.base.} =
        var file: AbFile = AbFile.createAbFileFromAbPath(path)
        if (not file.isFile()):
            file.createNewFile()

when defined(jStaticCheck):
    proc jStaticCheckHttpFilePermissionsUtil() {.used.} =
        discard HttpFilePermissionsUtil.getInstance()
        discard HttpFilePermissionsUtil.instance


when defined(jClinits):
    proc jclinitHttpFilePermissionsUtil*() =
        discard HttpFilePermissionsUtil.instance


