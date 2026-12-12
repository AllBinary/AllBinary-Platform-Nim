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
# package org.allbinary.graphics.opengles.shader

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/graphics/opengles/shader/OpenGLObject3dProcessor as OpenGLObject3dProcessorModule
export OpenGLObject3dProcessorModule

type
    NullOpenGLTextureProcessor* = ref object of JObject

proc newNullOpenGLTextureProcessor*(): NullOpenGLTextureProcessor
proc getInstance*(t: typedesc[NullOpenGLTextureProcessor]): OpenGLObject3dProcessor {.discardable.}


var NullOpenGLTextureProcessor_instanceValue: OpenGLObject3dProcessor
var NullOpenGLTextureProcessor_instanceSet = false
var NullOpenGLTextureProcessor_instanceFailed = false
proc instance*(t: typedesc[NullOpenGLTextureProcessor]): OpenGLObject3dProcessor =
    if not NullOpenGLTextureProcessor_instanceSet:
        NullOpenGLTextureProcessor_instanceSet = true
        try:
            NullOpenGLTextureProcessor_instanceValue = newOpenGLObject3dProcessor()
        except JException:
            NullOpenGLTextureProcessor_instanceFailed = true
            raise
    elif NullOpenGLTextureProcessor_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class NullOpenGLTextureProcessor")
    NullOpenGLTextureProcessor_instanceValue


proc initNullOpenGLTextureProcessor*(this: NullOpenGLTextureProcessor) =
    discard

proc newNullOpenGLTextureProcessor*(): NullOpenGLTextureProcessor =
    result = jnewNamed(NullOpenGLTextureProcessor(), "org.allbinary.graphics.opengles.shader.NullOpenGLTextureProcessor")
    initNullOpenGLTextureProcessor(result)

proc getInstance*(t: typedesc[NullOpenGLTextureProcessor]): OpenGLObject3dProcessor {.discardable.} =
        return NullOpenGLTextureProcessor.instance

when defined(jStaticCheck):
    proc jStaticCheckNullOpenGLTextureProcessor() {.used.} =
        discard NullOpenGLTextureProcessor.getInstance()
        discard NullOpenGLTextureProcessor.instance


when defined(jClinits):
    proc jclinitNullOpenGLTextureProcessor*() =
        discard NullOpenGLTextureProcessor.instance


