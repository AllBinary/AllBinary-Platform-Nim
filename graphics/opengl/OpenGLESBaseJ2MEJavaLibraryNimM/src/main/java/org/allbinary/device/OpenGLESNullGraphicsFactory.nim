# Generated Code Do Not Modify
# package org.allbinary.device

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/device/OpenGLESGraphics as OpenGLESGraphicsModule
export OpenGLESGraphicsModule

type
    OpenGLESNullGraphicsFactory* = ref object of JObject

proc newOpenGLESNullGraphicsFactory*(): OpenGLESNullGraphicsFactory
proc getInstance*(t: typedesc[OpenGLESNullGraphicsFactory]): OpenGLESGraphics {.discardable.}


var OpenGLESNullGraphicsFactory_instanceValue: OpenGLESGraphics
var OpenGLESNullGraphicsFactory_instanceSet = false
var OpenGLESNullGraphicsFactory_instanceFailed = false
proc instance*(t: typedesc[OpenGLESNullGraphicsFactory]): OpenGLESGraphics =
    if not OpenGLESNullGraphicsFactory_instanceSet:
        OpenGLESNullGraphicsFactory_instanceSet = true
        try:
            OpenGLESNullGraphicsFactory_instanceValue = newOpenGLESGraphics()
        except JException:
            OpenGLESNullGraphicsFactory_instanceFailed = true
            raise
    elif OpenGLESNullGraphicsFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class OpenGLESNullGraphicsFactory")
    OpenGLESNullGraphicsFactory_instanceValue


proc initOpenGLESNullGraphicsFactory*(this: OpenGLESNullGraphicsFactory) =
    discard

proc newOpenGLESNullGraphicsFactory*(): OpenGLESNullGraphicsFactory =
    result = jnewNamed(OpenGLESNullGraphicsFactory(), "org.allbinary.device.OpenGLESNullGraphicsFactory")
    initOpenGLESNullGraphicsFactory(result)

proc getInstance*(t: typedesc[OpenGLESNullGraphicsFactory]): OpenGLESGraphics {.discardable.} =
        return OpenGLESNullGraphicsFactory.instance

when defined(jStaticCheck):
    proc jStaticCheckOpenGLESNullGraphicsFactory() {.used.} =
        discard OpenGLESNullGraphicsFactory.getInstance()
        discard OpenGLESNullGraphicsFactory.instance


when defined(jClinits):
    proc jclinitOpenGLESNullGraphicsFactory*() =
        discard OpenGLESNullGraphicsFactory.instance


