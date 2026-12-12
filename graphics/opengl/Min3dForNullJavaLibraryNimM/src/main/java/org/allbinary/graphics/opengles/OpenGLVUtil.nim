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
# package org.allbinary.graphics.opengles

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/graphics/opengles/OpenGLVUtilBase as OpenGLVUtilBaseModule
export OpenGLVUtilBaseModule

type
    OpenGLVUtil* = ref object of OpenGLVUtilBase

proc newOpenGLVUtil*(): OpenGLVUtil
proc getInstance*(t: typedesc[OpenGLVUtil]): OpenGLVUtil {.discardable.}


var OpenGLVUtil_instanceValue: OpenGLVUtil
var OpenGLVUtil_instanceSet = false
var OpenGLVUtil_instanceFailed = false
proc instance*(t: typedesc[OpenGLVUtil]): OpenGLVUtil =
    if not OpenGLVUtil_instanceSet:
        OpenGLVUtil_instanceSet = true
        try:
            OpenGLVUtil_instanceValue = newOpenGLVUtil()
        except JException:
            OpenGLVUtil_instanceFailed = true
            raise
    elif OpenGLVUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class OpenGLVUtil")
    OpenGLVUtil_instanceValue


proc initOpenGLVUtil*(this: OpenGLVUtil) =
    initOpenGLVUtilBase(this)

proc newOpenGLVUtil*(): OpenGLVUtil =
    result = jnewNamed(OpenGLVUtil(), "org.allbinary.graphics.opengles.OpenGLVUtil")
    initOpenGLVUtil(result)

proc getInstance*(t: typedesc[OpenGLVUtil]): OpenGLVUtil {.discardable.} =
        return OpenGLVUtil.instance

when defined(jStaticCheck):
    proc jStaticCheckOpenGLVUtil() {.used.} =
        discard OpenGLVUtil.getInstance()
        discard OpenGLVUtil.instance


when defined(jClinits):
    proc jclinitOpenGLVUtil*() =
        discard OpenGLVUtil.instance


when declared(newOpenGLVUtilHook0):
    newOpenGLVUtilHook0 = proc (): OpenGLVUtilBase = newOpenGLVUtil()

