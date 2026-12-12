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
import org/allbinary/graphics/opengles/OpenGLProcessor as OpenGLProcessorModule
export OpenGLProcessorModule
import org/allbinary/graphics/opengles/shader/NullShaderComposite_Anon_instance_1 as NullShaderComposite_Anon_instance_1Module
export NullShaderComposite_Anon_instance_1Module
import org/allbinary/graphics/opengles/shader/ShaderComposite as ShaderCompositeModule
export ShaderCompositeModule
import org/allbinary/graphics/opengles/shader/Shader as ShaderModule
export ShaderModule
import org/allbinary/graphics/opengles/shader/CompositeShaderUpdater as CompositeShaderUpdaterModule
export CompositeShaderUpdaterModule
import org/allbinary/graphics/opengles/shader/ShaderInitializer as ShaderInitializerModule
export ShaderInitializerModule
import org/allbinary/graphics/opengles/shader/ModelViewProjection as ModelViewProjectionModule
export ModelViewProjectionModule

type
    NullShaderComposite* = ref object of ShaderComposite

proc newNullShaderComposite*(requiresOpenGLVersion: string, shaderArray: JArray[Shader], compositeShaderUpdater: CompositeShaderUpdater, shaderInitializer: ShaderInitializer, modelViewProjection: ModelViewProjection, colorOpenGLProcessor: OpenGLProcessor, vertexOpenGLProcessor: OpenGLProcessor, disableProgramShaderOpenGLProcessor: OpenGLProcessor): NullShaderComposite
proc initNullShaderComposite*(this: NullShaderComposite, requiresOpenGLVersion: string, shaderArray: JArray[Shader], compositeShaderUpdater: CompositeShaderUpdater, shaderInitializer: ShaderInitializer, modelViewProjection: ModelViewProjection, colorOpenGLProcessor: OpenGLProcessor, vertexOpenGLProcessor: OpenGLProcessor, disableProgramShaderOpenGLProcessor: OpenGLProcessor)
proc getInstance*(t: typedesc[NullShaderComposite]): ShaderComposite {.discardable.}

import javax/microedition/khronos/opengles/GL10 as GL10Module
export GL10Module
import org/allbinary/graphics/opengles/NullOpenGLProcessorFactory as NullOpenGLProcessorFactoryModule
export NullOpenGLProcessorFactoryModule
import org/allbinary/graphics/opengles/OpenGLCapabilities as OpenGLCapabilitiesModule
export OpenGLCapabilitiesModule

var NullShaderComposite_instanceValue: NullShaderComposite
var NullShaderComposite_instanceSet = false
var NullShaderComposite_instanceFailed = false
proc instance*(t: typedesc[NullShaderComposite]): NullShaderComposite =
    if not NullShaderComposite_instanceSet:
        NullShaderComposite_instanceSet = true
        try:
            NullShaderComposite_instanceValue = newNullShaderComposite_Anon_instance_1(OpenGLCapabilities.getInstance().VERSION_2_0, newJArrayFromRefs[Shader](newShader(), newShader()), CompositeShaderUpdater.getInstance(), ShaderInitializer.getInstance(), ModelViewProjection.getInstance(), NullOpenGLProcessorFactory.getInstance(), NullOpenGLProcessorFactory.getInstance(), NullOpenGLProcessorFactory.getInstance())
        except JException:
            NullShaderComposite_instanceFailed = true
            raise
    elif NullShaderComposite_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class NullShaderComposite")
    NullShaderComposite_instanceValue


proc getInstance*(t: typedesc[NullShaderComposite]): ShaderComposite {.discardable.} =
        return NullShaderComposite.instance

proc initNullShaderComposite*(this: NullShaderComposite, requiresOpenGLVersion: string, shaderArray: JArray[Shader], compositeShaderUpdater: CompositeShaderUpdater, shaderInitializer: ShaderInitializer, modelViewProjection: ModelViewProjection, colorOpenGLProcessor: OpenGLProcessor, vertexOpenGLProcessor: OpenGLProcessor, disableProgramShaderOpenGLProcessor: OpenGLProcessor) =
        initShaderComposite(this, requiresOpenGLVersion, shaderArray, compositeShaderUpdater, shaderInitializer, modelViewProjection, colorOpenGLProcessor, vertexOpenGLProcessor, disableProgramShaderOpenGLProcessor)
        this.useProgramShaderOpenGLProcessor = NullOpenGLProcessorFactory.getInstance()

proc newNullShaderComposite*(requiresOpenGLVersion: string, shaderArray: JArray[Shader], compositeShaderUpdater: CompositeShaderUpdater, shaderInitializer: ShaderInitializer, modelViewProjection: ModelViewProjection, colorOpenGLProcessor: OpenGLProcessor, vertexOpenGLProcessor: OpenGLProcessor, disableProgramShaderOpenGLProcessor: OpenGLProcessor): NullShaderComposite =
    result = jnewNamed(NullShaderComposite(), "org.allbinary.graphics.opengles.shader.NullShaderComposite")
    initNullShaderComposite(result, requiresOpenGLVersion, shaderArray, compositeShaderUpdater, shaderInitializer, modelViewProjection, colorOpenGLProcessor, vertexOpenGLProcessor, disableProgramShaderOpenGLProcessor)

when defined(jStaticCheck):
    proc jStaticCheckNullShaderComposite() {.used.} =
        discard NullShaderComposite.getInstance()
        discard NullShaderComposite.instance


when defined(jClinits):
    proc jclinitNullShaderComposite*() =
        discard NullShaderComposite.instance


when declared(newNullShaderCompositeHook8):
    newNullShaderCompositeHook8 = proc (requiresOpenGLVersion: string, shaderArray: JArray[Shader], compositeShaderUpdater: CompositeShaderUpdater, shaderInitializer: ShaderInitializer, modelViewProjection: ModelViewProjection, colorOpenGLProcessor: OpenGLProcessor, vertexOpenGLProcessor: OpenGLProcessor, disableProgramShaderOpenGLProcessor: OpenGLProcessor): ShaderComposite = newNullShaderComposite(requiresOpenGLVersion, shaderArray, compositeShaderUpdater, shaderInitializer, modelViewProjection, colorOpenGLProcessor, vertexOpenGLProcessor, disableProgramShaderOpenGLProcessor)

