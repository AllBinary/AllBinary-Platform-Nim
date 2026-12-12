# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/graphics/opengles/OpenGLProcessor as OpenGLProcessorModule
export OpenGLProcessorModule

type
    NullOpenGLProcessorFactory* = ref object of JObject

proc newNullOpenGLProcessorFactory*(): NullOpenGLProcessorFactory
proc getInstance*(t: typedesc[NullOpenGLProcessorFactory]): OpenGLProcessor {.discardable.}


var NullOpenGLProcessorFactory_instanceValue: OpenGLProcessor
var NullOpenGLProcessorFactory_instanceSet = false
var NullOpenGLProcessorFactory_instanceFailed = false
proc instance*(t: typedesc[NullOpenGLProcessorFactory]): OpenGLProcessor =
    if not NullOpenGLProcessorFactory_instanceSet:
        NullOpenGLProcessorFactory_instanceSet = true
        try:
            NullOpenGLProcessorFactory_instanceValue = newOpenGLProcessor()
        except JException:
            NullOpenGLProcessorFactory_instanceFailed = true
            raise
    elif NullOpenGLProcessorFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class NullOpenGLProcessorFactory")
    NullOpenGLProcessorFactory_instanceValue


proc initNullOpenGLProcessorFactory*(this: NullOpenGLProcessorFactory) =
    discard

proc newNullOpenGLProcessorFactory*(): NullOpenGLProcessorFactory =
    result = jnewNamed(NullOpenGLProcessorFactory(), "org.allbinary.graphics.opengles.NullOpenGLProcessorFactory")
    initNullOpenGLProcessorFactory(result)

proc getInstance*(t: typedesc[NullOpenGLProcessorFactory]): OpenGLProcessor {.discardable.} =
        return NullOpenGLProcessorFactory.instance

when defined(jStaticCheck):
    proc jStaticCheckNullOpenGLProcessorFactory() {.used.} =
        discard NullOpenGLProcessorFactory.getInstance()
        discard NullOpenGLProcessorFactory.instance


when defined(jClinits):
    proc jclinitNullOpenGLProcessorFactory*() =
        discard NullOpenGLProcessorFactory.instance


