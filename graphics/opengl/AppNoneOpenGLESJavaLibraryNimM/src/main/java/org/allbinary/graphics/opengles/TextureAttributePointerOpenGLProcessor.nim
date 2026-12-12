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
    TextureAttributePointerOpenGLProcessor* = ref object of ObjectThreedOpenGLProcessor

proc newTextureAttributePointerOpenGLProcessor*(): TextureAttributePointerOpenGLProcessor
proc initTextureAttributePointerOpenGLProcessor*(this: TextureAttributePointerOpenGLProcessor)
proc getInstance*(t: typedesc[TextureAttributePointerOpenGLProcessor]): TextureAttributePointerOpenGLProcessor {.discardable.}
method process*(this: TextureAttributePointerOpenGLProcessor, gl: GL10, anyType: JObject)


var TextureAttributePointerOpenGLProcessor_instanceValue: TextureAttributePointerOpenGLProcessor
var TextureAttributePointerOpenGLProcessor_instanceSet = false
var TextureAttributePointerOpenGLProcessor_instanceFailed = false
proc instance*(t: typedesc[TextureAttributePointerOpenGLProcessor]): TextureAttributePointerOpenGLProcessor =
    if not TextureAttributePointerOpenGLProcessor_instanceSet:
        TextureAttributePointerOpenGLProcessor_instanceSet = true
        try:
            TextureAttributePointerOpenGLProcessor_instanceValue = newTextureAttributePointerOpenGLProcessor()
        except JException:
            TextureAttributePointerOpenGLProcessor_instanceFailed = true
            raise
    elif TextureAttributePointerOpenGLProcessor_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class TextureAttributePointerOpenGLProcessor")
    TextureAttributePointerOpenGLProcessor_instanceValue


proc getInstance*(t: typedesc[TextureAttributePointerOpenGLProcessor]): TextureAttributePointerOpenGLProcessor {.discardable.} =
        return TextureAttributePointerOpenGLProcessor.instance

proc initTextureAttributePointerOpenGLProcessor*(this: TextureAttributePointerOpenGLProcessor) =
        when declared(initObjectThreedOpenGLProcessor): initObjectThreedOpenGLProcessor(this)
        discard
        discard

proc newTextureAttributePointerOpenGLProcessor*(): TextureAttributePointerOpenGLProcessor =
    result = jnewNamed(TextureAttributePointerOpenGLProcessor(), "org.allbinary.graphics.opengles.TextureAttributePointerOpenGLProcessor")
    initTextureAttributePointerOpenGLProcessor(result)

method process*(this: TextureAttributePointerOpenGLProcessor, gl: GL10, anyType: JObject) =
        raise newJException("RuntimeException", "")

when defined(jStaticCheck):
    proc jStaticCheckTextureAttributePointerOpenGLProcessor() {.used.} =
        discard TextureAttributePointerOpenGLProcessor.getInstance()
        discard TextureAttributePointerOpenGLProcessor.instance


when defined(jClinits):
    proc jclinitTextureAttributePointerOpenGLProcessor*() =
        discard TextureAttributePointerOpenGLProcessor.instance


when declared(newTextureAttributePointerOpenGLProcessorHook0):
    newTextureAttributePointerOpenGLProcessorHook0 = proc (): ObjectThreedOpenGLProcessor = newTextureAttributePointerOpenGLProcessor()

