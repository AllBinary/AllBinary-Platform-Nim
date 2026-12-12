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
# package org.allbinary.logic.java.exception

{.warning[UnusedImport]: off.}
import allbinary_java
import java/io/ByteArrayOutputStream as ByteArrayOutputStreamModule
export ByteArrayOutputStreamModule
import java/io/PrintStream as PrintStreamModule
export PrintStreamModule

#ActualPlatform
type
    ExceptionUtil* = ref object of JObject
        NONE*: string

proc newExceptionUtil*(): ExceptionUtil
proc initExceptionUtil*(this: ExceptionUtil)
proc getInstance*(t: typedesc[ExceptionUtil]): ExceptionUtil {.discardable.}
method getStackTrace*(this: ExceptionUtil, e: JException): string {.base, discardable.}


var ExceptionUtil_instanceValue: ExceptionUtil
var ExceptionUtil_instanceSet = false
var ExceptionUtil_instanceFailed = false
proc instance*(t: typedesc[ExceptionUtil]): ExceptionUtil =
    if not ExceptionUtil_instanceSet:
        ExceptionUtil_instanceSet = true
        try:
            ExceptionUtil_instanceValue = newExceptionUtil()
        except JException:
            ExceptionUtil_instanceFailed = true
            raise
    elif ExceptionUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ExceptionUtil")
    ExceptionUtil_instanceValue

var ExceptionUtil_PRETEND_EXCEPTIONValue: JException
var ExceptionUtil_PRETEND_EXCEPTIONSet = false
var ExceptionUtil_PRETEND_EXCEPTIONFailed = false
proc PRETEND_EXCEPTION*(t: typedesc[ExceptionUtil]): JException =
    if not ExceptionUtil_PRETEND_EXCEPTIONSet:
        ExceptionUtil_PRETEND_EXCEPTIONSet = true
        try:
            ExceptionUtil_PRETEND_EXCEPTIONValue = newJException("Exception", "Not Really An Exception")
        except JException:
            ExceptionUtil_PRETEND_EXCEPTIONFailed = true
            raise
    elif ExceptionUtil_PRETEND_EXCEPTIONFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ExceptionUtil")
    ExceptionUtil_PRETEND_EXCEPTIONValue


# Java field initializers run after the base initializer
proc initFieldsExceptionUtil(this: ExceptionUtil) =
    this.NONE = "No Stack Trace"
    discard

proc getInstance*(t: typedesc[ExceptionUtil]): ExceptionUtil {.discardable.} =
        return ExceptionUtil.instance

proc initExceptionUtil*(this: ExceptionUtil) =
        this.initFieldsExceptionUtil()
        discard

proc newExceptionUtil*(): ExceptionUtil =
    result = jnewNamed(ExceptionUtil(), "org.allbinary.logic.java.exception.ExceptionUtil")
    initExceptionUtil(result)

method getStackTrace*(this: ExceptionUtil, e: JException): string {.base, discardable.} =
        if (not jIsNil(e)):
            let byteArrayOutputStream: ByteArrayOutputStream = newByteArrayOutputStream()
            let printStream: PrintStream = newPrintStream(byteArrayOutputStream)
            e.printStackTrace(printStream)
            let output: string = byteArrayOutputStream.toString()
            return jNewString(output)
        return this.NONE

when defined(jStaticCheck):
    proc jStaticCheckExceptionUtil() {.used.} =
        discard ExceptionUtil.getInstance()
        discard ExceptionUtil.instance
        discard ExceptionUtil.PRETEND_EXCEPTION


when defined(jClinits):
    proc jclinitExceptionUtil*() =
        discard ExceptionUtil.instance
        discard ExceptionUtil.PRETEND_EXCEPTION


