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
import javax/microedition/khronos/opengles/GL10 as GL10Module
export GL10Module
import org/allbinary/graphics/threed/min3d/renderer/processor/ObjectThreedOpenGLProcessor as ObjectThreedOpenGLProcessorModule
export ObjectThreedOpenGLProcessorModule

type
    VertexAttributePointerOpenGLProcessor* = ref object of ObjectThreedOpenGLProcessor

proc newVertexAttributePointerOpenGLProcessor*(): VertexAttributePointerOpenGLProcessor
proc initVertexAttributePointerOpenGLProcessor*(this: VertexAttributePointerOpenGLProcessor)
proc getInstance*(t: typedesc[VertexAttributePointerOpenGLProcessor]): VertexAttributePointerOpenGLProcessor {.discardable.}
method process*(this: VertexAttributePointerOpenGLProcessor, gl: GL10, anyType: JObject)


var VertexAttributePointerOpenGLProcessor_instanceValue: VertexAttributePointerOpenGLProcessor
var VertexAttributePointerOpenGLProcessor_instanceSet = false
var VertexAttributePointerOpenGLProcessor_instanceFailed = false
proc instance*(t: typedesc[VertexAttributePointerOpenGLProcessor]): VertexAttributePointerOpenGLProcessor =
    if not VertexAttributePointerOpenGLProcessor_instanceSet:
        VertexAttributePointerOpenGLProcessor_instanceSet = true
        try:
            VertexAttributePointerOpenGLProcessor_instanceValue = newVertexAttributePointerOpenGLProcessor()
        except JException:
            VertexAttributePointerOpenGLProcessor_instanceFailed = true
            raise
    elif VertexAttributePointerOpenGLProcessor_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class VertexAttributePointerOpenGLProcessor")
    VertexAttributePointerOpenGLProcessor_instanceValue


proc getInstance*(t: typedesc[VertexAttributePointerOpenGLProcessor]): VertexAttributePointerOpenGLProcessor {.discardable.} =
        return VertexAttributePointerOpenGLProcessor.instance

proc initVertexAttributePointerOpenGLProcessor*(this: VertexAttributePointerOpenGLProcessor) =
        when declared(initObjectThreedOpenGLProcessor): initObjectThreedOpenGLProcessor(this)
        discard
        discard

proc newVertexAttributePointerOpenGLProcessor*(): VertexAttributePointerOpenGLProcessor =
    result = jnewNamed(VertexAttributePointerOpenGLProcessor(), "org.allbinary.graphics.opengles.VertexAttributePointerOpenGLProcessor")
    initVertexAttributePointerOpenGLProcessor(result)

method process*(this: VertexAttributePointerOpenGLProcessor, gl: GL10, anyType: JObject) =
        raise newJException("RuntimeException", "")

when defined(jStaticCheck):
    proc jStaticCheckVertexAttributePointerOpenGLProcessor() {.used.} =
        discard VertexAttributePointerOpenGLProcessor.getInstance()
        discard VertexAttributePointerOpenGLProcessor.instance


when defined(jClinits):
    proc jclinitVertexAttributePointerOpenGLProcessor*() =
        discard VertexAttributePointerOpenGLProcessor.instance


when declared(newVertexAttributePointerOpenGLProcessorHook0):
    newVertexAttributePointerOpenGLProcessorHook0 = proc (): ObjectThreedOpenGLProcessor = newVertexAttributePointerOpenGLProcessor()

