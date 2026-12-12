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
    WithNormalAttributePointerOpenGLProcessor* = ref object of ObjectThreedOpenGLProcessor

proc newWithNormalAttributePointerOpenGLProcessor*(): WithNormalAttributePointerOpenGLProcessor
proc initWithNormalAttributePointerOpenGLProcessor*(this: WithNormalAttributePointerOpenGLProcessor)
proc getInstance*(t: typedesc[WithNormalAttributePointerOpenGLProcessor]): WithNormalAttributePointerOpenGLProcessor {.discardable.}
method process*(this: WithNormalAttributePointerOpenGLProcessor, gl: GL10, aObject3d: JObject)


var WithNormalAttributePointerOpenGLProcessor_instanceValue: WithNormalAttributePointerOpenGLProcessor
var WithNormalAttributePointerOpenGLProcessor_instanceSet = false
var WithNormalAttributePointerOpenGLProcessor_instanceFailed = false
proc instance*(t: typedesc[WithNormalAttributePointerOpenGLProcessor]): WithNormalAttributePointerOpenGLProcessor =
    if not WithNormalAttributePointerOpenGLProcessor_instanceSet:
        WithNormalAttributePointerOpenGLProcessor_instanceSet = true
        try:
            WithNormalAttributePointerOpenGLProcessor_instanceValue = newWithNormalAttributePointerOpenGLProcessor()
        except JException:
            WithNormalAttributePointerOpenGLProcessor_instanceFailed = true
            raise
    elif WithNormalAttributePointerOpenGLProcessor_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class WithNormalAttributePointerOpenGLProcessor")
    WithNormalAttributePointerOpenGLProcessor_instanceValue


proc getInstance*(t: typedesc[WithNormalAttributePointerOpenGLProcessor]): WithNormalAttributePointerOpenGLProcessor {.discardable.} =
        return WithNormalAttributePointerOpenGLProcessor.instance

proc initWithNormalAttributePointerOpenGLProcessor*(this: WithNormalAttributePointerOpenGLProcessor) =
        when declared(initObjectThreedOpenGLProcessor): initObjectThreedOpenGLProcessor(this)
        discard
        discard

proc newWithNormalAttributePointerOpenGLProcessor*(): WithNormalAttributePointerOpenGLProcessor =
    result = jnewNamed(WithNormalAttributePointerOpenGLProcessor(), "org.allbinary.graphics.opengles.WithNormalAttributePointerOpenGLProcessor")
    initWithNormalAttributePointerOpenGLProcessor(result)

method process*(this: WithNormalAttributePointerOpenGLProcessor, gl: GL10, aObject3d: JObject) =
        raise newJException("RuntimeException", "")

when defined(jStaticCheck):
    proc jStaticCheckWithNormalAttributePointerOpenGLProcessor() {.used.} =
        discard WithNormalAttributePointerOpenGLProcessor.getInstance()
        discard WithNormalAttributePointerOpenGLProcessor.instance


when defined(jClinits):
    proc jclinitWithNormalAttributePointerOpenGLProcessor*() =
        discard WithNormalAttributePointerOpenGLProcessor.instance


when declared(newWithNormalAttributePointerOpenGLProcessorHook0):
    newWithNormalAttributePointerOpenGLProcessorHook0 = proc (): ObjectThreedOpenGLProcessor = newWithNormalAttributePointerOpenGLProcessor()

