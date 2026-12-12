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
# package org.allbinary.graphics.opengles.vbo

{.warning[UnusedImport]: off.}
import allbinary_java
import javax/microedition/khronos/opengles/GL10 as GL10Module
export GL10Module
import org/allbinary/graphics/threed/min3d/renderer/processor/ObjectThreedOpenGLProcessor as ObjectThreedOpenGLProcessorModule
export ObjectThreedOpenGLProcessorModule

type
    VertexAttributePointerVBOOpenGLProcessor* = ref object of ObjectThreedOpenGLProcessor

proc newVertexAttributePointerVBOOpenGLProcessor*(): VertexAttributePointerVBOOpenGLProcessor
proc initVertexAttributePointerVBOOpenGLProcessor*(this: VertexAttributePointerVBOOpenGLProcessor)
proc getInstance*(t: typedesc[VertexAttributePointerVBOOpenGLProcessor]): VertexAttributePointerVBOOpenGLProcessor {.discardable.}
method process*(this: VertexAttributePointerVBOOpenGLProcessor, gl: GL10, anyType: JObject)


var VertexAttributePointerVBOOpenGLProcessor_instanceValue: VertexAttributePointerVBOOpenGLProcessor
var VertexAttributePointerVBOOpenGLProcessor_instanceSet = false
var VertexAttributePointerVBOOpenGLProcessor_instanceFailed = false
proc instance*(t: typedesc[VertexAttributePointerVBOOpenGLProcessor]): VertexAttributePointerVBOOpenGLProcessor =
    if not VertexAttributePointerVBOOpenGLProcessor_instanceSet:
        VertexAttributePointerVBOOpenGLProcessor_instanceSet = true
        try:
            VertexAttributePointerVBOOpenGLProcessor_instanceValue = newVertexAttributePointerVBOOpenGLProcessor()
        except JException:
            VertexAttributePointerVBOOpenGLProcessor_instanceFailed = true
            raise
    elif VertexAttributePointerVBOOpenGLProcessor_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class VertexAttributePointerVBOOpenGLProcessor")
    VertexAttributePointerVBOOpenGLProcessor_instanceValue


proc getInstance*(t: typedesc[VertexAttributePointerVBOOpenGLProcessor]): VertexAttributePointerVBOOpenGLProcessor {.discardable.} =
        return VertexAttributePointerVBOOpenGLProcessor.instance

proc initVertexAttributePointerVBOOpenGLProcessor*(this: VertexAttributePointerVBOOpenGLProcessor) =
        when declared(initObjectThreedOpenGLProcessor): initObjectThreedOpenGLProcessor(this)
        discard
        discard

proc newVertexAttributePointerVBOOpenGLProcessor*(): VertexAttributePointerVBOOpenGLProcessor =
    result = jnewNamed(VertexAttributePointerVBOOpenGLProcessor(), "org.allbinary.graphics.opengles.vbo.VertexAttributePointerVBOOpenGLProcessor")
    initVertexAttributePointerVBOOpenGLProcessor(result)

method process*(this: VertexAttributePointerVBOOpenGLProcessor, gl: GL10, anyType: JObject) =
        raise newJException("RuntimeException", "")

when defined(jStaticCheck):
    proc jStaticCheckVertexAttributePointerVBOOpenGLProcessor() {.used.} =
        discard VertexAttributePointerVBOOpenGLProcessor.getInstance()
        discard VertexAttributePointerVBOOpenGLProcessor.instance


when defined(jClinits):
    proc jclinitVertexAttributePointerVBOOpenGLProcessor*() =
        discard VertexAttributePointerVBOOpenGLProcessor.instance


when declared(newVertexAttributePointerVBOOpenGLProcessorHook0):
    newVertexAttributePointerVBOOpenGLProcessorHook0 = proc (): ObjectThreedOpenGLProcessor = newVertexAttributePointerVBOOpenGLProcessor()

