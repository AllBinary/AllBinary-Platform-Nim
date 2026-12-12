# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles

{.warning[UnusedImport]: off.}
import allbinary_java
import javax/microedition/khronos/opengles/GL10 as GL10Module
export GL10Module
import org/allbinary/graphics/threed/min3d/renderer/processor/ObjectThreedOpenGLProcessor as ObjectThreedOpenGLProcessorModule
export ObjectThreedOpenGLProcessorModule

type
    EnableFacesShaderOpenGLProcessor* = ref object of ObjectThreedOpenGLProcessor

proc newEnableFacesShaderOpenGLProcessor*(): EnableFacesShaderOpenGLProcessor
proc initEnableFacesShaderOpenGLProcessor*(this: EnableFacesShaderOpenGLProcessor)
proc getInstance*(t: typedesc[EnableFacesShaderOpenGLProcessor]): EnableFacesShaderOpenGLProcessor {.discardable.}
method process*(this: EnableFacesShaderOpenGLProcessor, gl: GL10, anyType: JObject)


var EnableFacesShaderOpenGLProcessor_instanceValue: EnableFacesShaderOpenGLProcessor
var EnableFacesShaderOpenGLProcessor_instanceSet = false
var EnableFacesShaderOpenGLProcessor_instanceFailed = false
proc instance*(t: typedesc[EnableFacesShaderOpenGLProcessor]): EnableFacesShaderOpenGLProcessor =
    if not EnableFacesShaderOpenGLProcessor_instanceSet:
        EnableFacesShaderOpenGLProcessor_instanceSet = true
        try:
            EnableFacesShaderOpenGLProcessor_instanceValue = newEnableFacesShaderOpenGLProcessor()
        except JException:
            EnableFacesShaderOpenGLProcessor_instanceFailed = true
            raise
    elif EnableFacesShaderOpenGLProcessor_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EnableFacesShaderOpenGLProcessor")
    EnableFacesShaderOpenGLProcessor_instanceValue


proc getInstance*(t: typedesc[EnableFacesShaderOpenGLProcessor]): EnableFacesShaderOpenGLProcessor {.discardable.} =
        return EnableFacesShaderOpenGLProcessor.instance

proc initEnableFacesShaderOpenGLProcessor*(this: EnableFacesShaderOpenGLProcessor) =
        when declared(initObjectThreedOpenGLProcessor): initObjectThreedOpenGLProcessor(this)
        discard
        discard

proc newEnableFacesShaderOpenGLProcessor*(): EnableFacesShaderOpenGLProcessor =
    result = jnewNamed(EnableFacesShaderOpenGLProcessor(), "org.allbinary.graphics.opengles.EnableFacesShaderOpenGLProcessor")
    initEnableFacesShaderOpenGLProcessor(result)

method process*(this: EnableFacesShaderOpenGLProcessor, gl: GL10, anyType: JObject) =
        discard

when defined(jStaticCheck):
    proc jStaticCheckEnableFacesShaderOpenGLProcessor() {.used.} =
        discard EnableFacesShaderOpenGLProcessor.getInstance()
        discard EnableFacesShaderOpenGLProcessor.instance


when defined(jClinits):
    proc jclinitEnableFacesShaderOpenGLProcessor*() =
        discard EnableFacesShaderOpenGLProcessor.instance


when declared(newEnableFacesShaderOpenGLProcessorHook0):
    newEnableFacesShaderOpenGLProcessorHook0 = proc (): ObjectThreedOpenGLProcessor = newEnableFacesShaderOpenGLProcessor()

