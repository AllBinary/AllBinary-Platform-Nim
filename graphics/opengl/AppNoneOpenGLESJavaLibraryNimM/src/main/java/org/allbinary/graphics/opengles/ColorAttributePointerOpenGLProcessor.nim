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
    ColorAttributePointerOpenGLProcessor* = ref object of ObjectThreedOpenGLProcessor

proc newColorAttributePointerOpenGLProcessor*(): ColorAttributePointerOpenGLProcessor
proc initColorAttributePointerOpenGLProcessor*(this: ColorAttributePointerOpenGLProcessor)
proc getInstance*(t: typedesc[ColorAttributePointerOpenGLProcessor]): ColorAttributePointerOpenGLProcessor {.discardable.}
method process*(this: ColorAttributePointerOpenGLProcessor, gl: GL10, anyType: JObject)


var ColorAttributePointerOpenGLProcessor_instanceValue: ColorAttributePointerOpenGLProcessor
var ColorAttributePointerOpenGLProcessor_instanceSet = false
proc instance*(t: typedesc[ColorAttributePointerOpenGLProcessor]): ColorAttributePointerOpenGLProcessor =
    if not ColorAttributePointerOpenGLProcessor_instanceSet:
        ColorAttributePointerOpenGLProcessor_instanceSet = true
        ColorAttributePointerOpenGLProcessor_instanceValue = newColorAttributePointerOpenGLProcessor()
    ColorAttributePointerOpenGLProcessor_instanceValue


proc getInstance*(t: typedesc[ColorAttributePointerOpenGLProcessor]): ColorAttributePointerOpenGLProcessor {.discardable.} =
        return ColorAttributePointerOpenGLProcessor.instance

proc initColorAttributePointerOpenGLProcessor*(this: ColorAttributePointerOpenGLProcessor) =
        when declared(initObjectThreedOpenGLProcessor): initObjectThreedOpenGLProcessor(this)
        discard
        discard

proc newColorAttributePointerOpenGLProcessor*(): ColorAttributePointerOpenGLProcessor =
    result = ColorAttributePointerOpenGLProcessor()
    initColorAttributePointerOpenGLProcessor(result)

method process*(this: ColorAttributePointerOpenGLProcessor, gl: GL10, anyType: JObject) =
        raise newJException("RuntimeException", "")

when defined(jStaticCheck):
    proc jStaticCheckColorAttributePointerOpenGLProcessor() {.used.} =
        discard ColorAttributePointerOpenGLProcessor.getInstance()
        discard ColorAttributePointerOpenGLProcessor.instance


when declared(newColorAttributePointerOpenGLProcessorHook0):
    newColorAttributePointerOpenGLProcessorHook0 = proc (): ObjectThreedOpenGLProcessor = newColorAttributePointerOpenGLProcessor()

