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
    ColorAttributePointerVBOOpenGLProcessor* = ref object of ObjectThreedOpenGLProcessor

proc newColorAttributePointerVBOOpenGLProcessor*(): ColorAttributePointerVBOOpenGLProcessor
proc initColorAttributePointerVBOOpenGLProcessor*(this: ColorAttributePointerVBOOpenGLProcessor)
proc getInstance*(t: typedesc[ColorAttributePointerVBOOpenGLProcessor]): ColorAttributePointerVBOOpenGLProcessor {.discardable.}
method process*(this: ColorAttributePointerVBOOpenGLProcessor, gl: GL10, anyType: JObject)


var ColorAttributePointerVBOOpenGLProcessor_instanceValue: ColorAttributePointerVBOOpenGLProcessor
var ColorAttributePointerVBOOpenGLProcessor_instanceSet = false
var ColorAttributePointerVBOOpenGLProcessor_instanceFailed = false
proc instance*(t: typedesc[ColorAttributePointerVBOOpenGLProcessor]): ColorAttributePointerVBOOpenGLProcessor =
    if not ColorAttributePointerVBOOpenGLProcessor_instanceSet:
        ColorAttributePointerVBOOpenGLProcessor_instanceSet = true
        try:
            ColorAttributePointerVBOOpenGLProcessor_instanceValue = newColorAttributePointerVBOOpenGLProcessor()
        except JException:
            ColorAttributePointerVBOOpenGLProcessor_instanceFailed = true
            raise
    elif ColorAttributePointerVBOOpenGLProcessor_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ColorAttributePointerVBOOpenGLProcessor")
    ColorAttributePointerVBOOpenGLProcessor_instanceValue


proc getInstance*(t: typedesc[ColorAttributePointerVBOOpenGLProcessor]): ColorAttributePointerVBOOpenGLProcessor {.discardable.} =
        return ColorAttributePointerVBOOpenGLProcessor.instance

proc initColorAttributePointerVBOOpenGLProcessor*(this: ColorAttributePointerVBOOpenGLProcessor) =
        when declared(initObjectThreedOpenGLProcessor): initObjectThreedOpenGLProcessor(this)
        discard
        discard

proc newColorAttributePointerVBOOpenGLProcessor*(): ColorAttributePointerVBOOpenGLProcessor =
    result = jnewNamed(ColorAttributePointerVBOOpenGLProcessor(), "org.allbinary.graphics.opengles.vbo.ColorAttributePointerVBOOpenGLProcessor")
    initColorAttributePointerVBOOpenGLProcessor(result)

method process*(this: ColorAttributePointerVBOOpenGLProcessor, gl: GL10, anyType: JObject) =
        raise newJException("RuntimeException", "")

when defined(jStaticCheck):
    proc jStaticCheckColorAttributePointerVBOOpenGLProcessor() {.used.} =
        discard ColorAttributePointerVBOOpenGLProcessor.getInstance()
        discard ColorAttributePointerVBOOpenGLProcessor.instance


when defined(jClinits):
    proc jclinitColorAttributePointerVBOOpenGLProcessor*() =
        discard ColorAttributePointerVBOOpenGLProcessor.instance


when declared(newColorAttributePointerVBOOpenGLProcessorHook0):
    newColorAttributePointerVBOOpenGLProcessorHook0 = proc (): ObjectThreedOpenGLProcessor = newColorAttributePointerVBOOpenGLProcessor()

