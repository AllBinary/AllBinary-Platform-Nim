#[
 
  AllBinary Open License Version 1
  Copyright (c) 2022 AllBinary
  
  By agreeing to this license you and any business entity you represent are
  legally bound to the AllBinary Open License Version 1 legal agreement.
  
  You may obtain the AllBinary Open License Version 1 legal agreement from
  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
  
  Created By: Travis Berthelot
  
]#
# Generated Code Do Not Modify
# package org.allbinary.data.tree.dom

{.warning[UnusedImport]: off.}
import allbinary_java
import java/io/ByteArrayOutputStream as ByteArrayOutputStreamModule
export ByteArrayOutputStreamModule
import org/allbinary/logic/io/file/AbFile as AbFileModule
export AbFileModule
import org/allbinary/logic/io/path/AbPath as AbPathModule
export AbPathModule

type
    AbXslHelper* = ref object of JObject

proc newAbXslHelper*(): AbXslHelper
proc getInstance*(t: typedesc[AbXslHelper]): AbXslHelper {.discardable.}
method translate*(this: AbXslHelper, xslFile: AbFile, xmlFile: AbFile): string {.base, discardable.}
method translate*(this: AbXslHelper, xslPath: AbPath, xmlPath: AbPath): string {.base, discardable.}
method translate*(this: AbXslHelper, xsltFilePath: string, xmlFilePath: string): string {.base, discardable.}

import org/allbinary/data/tree/dom/XslHelper as XslHelperModule
export XslHelperModule

var AbXslHelper_instanceValue: AbXslHelper
var AbXslHelper_instanceSet = false
var AbXslHelper_instanceFailed = false
proc instance*(t: typedesc[AbXslHelper]): AbXslHelper =
    if not AbXslHelper_instanceSet:
        AbXslHelper_instanceSet = true
        try:
            AbXslHelper_instanceValue = newAbXslHelper()
        except JException:
            AbXslHelper_instanceFailed = true
            raise
    elif AbXslHelper_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AbXslHelper")
    AbXslHelper_instanceValue


proc initAbXslHelper*(this: AbXslHelper) =
    discard

proc newAbXslHelper*(): AbXslHelper =
    result = jnewNamed(AbXslHelper(), "org.allbinary.data.tree.dom.AbXslHelper")
    initAbXslHelper(result)

proc getInstance*(t: typedesc[AbXslHelper]): AbXslHelper {.discardable.} =
        return AbXslHelper.instance

method translate*(this: AbXslHelper, xslFile: AbFile, xmlFile: AbFile): string {.base, discardable.} =
        return this.translate(xslFile.getAbsolutePath(), xmlFile.getAbsolutePath())

method translate*(this: AbXslHelper, xslPath: AbPath, xmlPath: AbPath): string {.base, discardable.} =
        return this.translate(xslPath.getPath(), xmlPath.getPath())

method translate*(this: AbXslHelper, xsltFilePath: string, xmlFilePath: string): string {.base, discardable.} =
        try:
            let outputStream: ByteArrayOutputStream = newByteArrayOutputStream()
            return XslHelper.getInstance().translate(newStreamSource(xsltFilePath), newStreamSource(xmlFilePath), newStreamResult(outputStream)).toString()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            raise e

when defined(jStaticCheck):
    proc jStaticCheckAbXslHelper() {.used.} =
        discard AbXslHelper.getInstance()
        discard AbXslHelper.instance


when defined(jClinits):
    proc jclinitAbXslHelper*() =
        discard AbXslHelper.instance


