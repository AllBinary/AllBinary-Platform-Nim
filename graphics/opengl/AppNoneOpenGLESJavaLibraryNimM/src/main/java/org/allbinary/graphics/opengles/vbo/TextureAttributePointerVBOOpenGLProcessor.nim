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
    TextureAttributePointerVBOOpenGLProcessor* = ref object of ObjectThreedOpenGLProcessor

proc newTextureAttributePointerVBOOpenGLProcessor*(): TextureAttributePointerVBOOpenGLProcessor
proc initTextureAttributePointerVBOOpenGLProcessor*(this: TextureAttributePointerVBOOpenGLProcessor)
proc getInstance*(t: typedesc[TextureAttributePointerVBOOpenGLProcessor]): TextureAttributePointerVBOOpenGLProcessor {.discardable.}
method process*(this: TextureAttributePointerVBOOpenGLProcessor, gl: GL10, anyType: JObject)


var TextureAttributePointerVBOOpenGLProcessor_instanceValue: TextureAttributePointerVBOOpenGLProcessor
var TextureAttributePointerVBOOpenGLProcessor_instanceSet = false
var TextureAttributePointerVBOOpenGLProcessor_instanceFailed = false
proc instance*(t: typedesc[TextureAttributePointerVBOOpenGLProcessor]): TextureAttributePointerVBOOpenGLProcessor =
    if not TextureAttributePointerVBOOpenGLProcessor_instanceSet:
        TextureAttributePointerVBOOpenGLProcessor_instanceSet = true
        try:
            TextureAttributePointerVBOOpenGLProcessor_instanceValue = newTextureAttributePointerVBOOpenGLProcessor()
        except JException:
            TextureAttributePointerVBOOpenGLProcessor_instanceFailed = true
            raise
    elif TextureAttributePointerVBOOpenGLProcessor_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class TextureAttributePointerVBOOpenGLProcessor")
    TextureAttributePointerVBOOpenGLProcessor_instanceValue


proc getInstance*(t: typedesc[TextureAttributePointerVBOOpenGLProcessor]): TextureAttributePointerVBOOpenGLProcessor {.discardable.} =
        return TextureAttributePointerVBOOpenGLProcessor.instance

proc initTextureAttributePointerVBOOpenGLProcessor*(this: TextureAttributePointerVBOOpenGLProcessor) =
        when declared(initObjectThreedOpenGLProcessor): initObjectThreedOpenGLProcessor(this)
        discard
        discard

proc newTextureAttributePointerVBOOpenGLProcessor*(): TextureAttributePointerVBOOpenGLProcessor =
    result = jnewNamed(TextureAttributePointerVBOOpenGLProcessor(), "org.allbinary.graphics.opengles.vbo.TextureAttributePointerVBOOpenGLProcessor")
    initTextureAttributePointerVBOOpenGLProcessor(result)

method process*(this: TextureAttributePointerVBOOpenGLProcessor, gl: GL10, anyType: JObject) =
        raise newJException("RuntimeException", "")

when defined(jStaticCheck):
    proc jStaticCheckTextureAttributePointerVBOOpenGLProcessor() {.used.} =
        discard TextureAttributePointerVBOOpenGLProcessor.getInstance()
        discard TextureAttributePointerVBOOpenGLProcessor.instance


when defined(jClinits):
    proc jclinitTextureAttributePointerVBOOpenGLProcessor*() =
        discard TextureAttributePointerVBOOpenGLProcessor.instance


when declared(newTextureAttributePointerVBOOpenGLProcessorHook0):
    newTextureAttributePointerVBOOpenGLProcessorHook0 = proc (): ObjectThreedOpenGLProcessor = newTextureAttributePointerVBOOpenGLProcessor()

