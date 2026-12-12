# Generated Code Do Not Modify
# package org.platform.graphics

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/image/opengles/OpenGLImageUtilBase as OpenGLImageUtilBaseModule
export OpenGLImageUtilBaseModule

type
    OpenGLImageUtil* = ref object of OpenGLImageUtilBase

proc newOpenGLImageUtil*(): OpenGLImageUtil
proc getInstance*(t: typedesc[OpenGLImageUtil]): OpenGLImageUtil {.discardable.}


var OpenGLImageUtil_instanceValue: OpenGLImageUtil
var OpenGLImageUtil_instanceSet = false
var OpenGLImageUtil_instanceFailed = false
proc instance*(t: typedesc[OpenGLImageUtil]): OpenGLImageUtil =
    if not OpenGLImageUtil_instanceSet:
        OpenGLImageUtil_instanceSet = true
        try:
            OpenGLImageUtil_instanceValue = newOpenGLImageUtil()
        except JException:
            OpenGLImageUtil_instanceFailed = true
            raise
    elif OpenGLImageUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class OpenGLImageUtil")
    OpenGLImageUtil_instanceValue


proc initOpenGLImageUtil*(this: OpenGLImageUtil) =
    initOpenGLImageUtilBase(this)

proc newOpenGLImageUtil*(): OpenGLImageUtil =
    result = jnewNamed(OpenGLImageUtil(), "org.platform.graphics.OpenGLImageUtil")
    initOpenGLImageUtil(result)

proc getInstance*(t: typedesc[OpenGLImageUtil]): OpenGLImageUtil {.discardable.} =
        return OpenGLImageUtil.instance

when defined(jStaticCheck):
    proc jStaticCheckOpenGLImageUtil() {.used.} =
        discard OpenGLImageUtil.getInstance()
        discard OpenGLImageUtil.instance


when defined(jClinits):
    proc jclinitOpenGLImageUtil*() =
        discard OpenGLImageUtil.instance


when declared(newOpenGLImageUtilHook0):
    newOpenGLImageUtilHook0 = proc (): OpenGLImageUtilBase = newOpenGLImageUtil()

