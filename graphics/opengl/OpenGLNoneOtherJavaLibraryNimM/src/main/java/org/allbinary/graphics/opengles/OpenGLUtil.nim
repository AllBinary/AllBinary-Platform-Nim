# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Runnable as RunnableModule
export RunnableModule
import javax/microedition/lcdui/Image as JQ_javax_microedition_lcdui_ImageModule
export JQ_javax_microedition_lcdui_ImageModule

type
    OpenGLUtil* = ref object of JObject

proc newOpenGLUtil*(): OpenGLUtil
proc getInstance*(t: typedesc[OpenGLUtil]): OpenGLUtil {.discardable.}
method addImage*(this: OpenGLUtil, image: JQ_javax_microedition_lcdui_ImageModule.Image): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.}
method clear*(this: OpenGLUtil) {.base.}
method addRunnable*(this: OpenGLUtil, runnable: Runnable) {.base.}


var OpenGLUtil_instanceValue: OpenGLUtil
var OpenGLUtil_instanceSet = false
var OpenGLUtil_instanceFailed = false
proc instance*(t: typedesc[OpenGLUtil]): OpenGLUtil =
    if not OpenGLUtil_instanceSet:
        OpenGLUtil_instanceSet = true
        try:
            OpenGLUtil_instanceValue = newOpenGLUtil()
        except JException:
            OpenGLUtil_instanceFailed = true
            raise
    elif OpenGLUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class OpenGLUtil")
    OpenGLUtil_instanceValue


proc initOpenGLUtil*(this: OpenGLUtil) =
    discard

proc newOpenGLUtil*(): OpenGLUtil =
    result = jnewNamed(OpenGLUtil(), "org.allbinary.graphics.opengles.OpenGLUtil")
    initOpenGLUtil(result)

proc getInstance*(t: typedesc[OpenGLUtil]): OpenGLUtil {.discardable.} =
        return OpenGLUtil.instance

method addImage*(this: OpenGLUtil, image: JQ_javax_microedition_lcdui_ImageModule.Image): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.} =
        return image

method clear*(this: OpenGLUtil) {.base.} =
        discard

method addRunnable*(this: OpenGLUtil, runnable: Runnable) {.base.} =
        discard

when defined(jStaticCheck):
    proc jStaticCheckOpenGLUtil() {.used.} =
        discard OpenGLUtil.getInstance()
        discard OpenGLUtil.instance


when defined(jClinits):
    proc jclinitOpenGLUtil*() =
        discard OpenGLUtil.instance


