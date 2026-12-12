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
import org/allbinary/graphics/opengles/shader/ShaderUpdater as ShaderUpdaterModule
export ShaderUpdaterModule
import org/allbinary/graphics/opengles/shader/ShaderComposite as ShaderCompositeModule
export ShaderCompositeModule
import org/allbinary/graphics/opengles/shader/ShaderOpenGLProcessor as ShaderOpenGLProcessorModule
export ShaderOpenGLProcessorModule

type
    AppRendererShaderUpdaterFactory* = ref object of ShaderUpdater
        NULL_SHADER_COMPOSITE_ARRAY*: JArray[ShaderComposite]
        shaderCompositeArray*: JArray[ShaderComposite]
        shaderOpenGLProcessorArray*: JArray[ShaderOpenGLProcessor]

proc newAppRendererShaderUpdaterFactory*(): AppRendererShaderUpdaterFactory
proc getInstance*(t: typedesc[AppRendererShaderUpdaterFactory]): AppRendererShaderUpdaterFactory {.discardable.}
method getTestShaders*(this: AppRendererShaderUpdaterFactory): JArray[ShaderOpenGLProcessor] {.base, discardable.}
method setShaderComposite*(this: AppRendererShaderUpdaterFactory, object3d: JObject) {.base.}


var AppRendererShaderUpdaterFactory_instanceCValue: AppRendererShaderUpdaterFactory
var AppRendererShaderUpdaterFactory_instanceCSet = false
var AppRendererShaderUpdaterFactory_instanceCFailed = false
proc instanceC*(t: typedesc[AppRendererShaderUpdaterFactory]): AppRendererShaderUpdaterFactory =
    if not AppRendererShaderUpdaterFactory_instanceCSet:
        AppRendererShaderUpdaterFactory_instanceCSet = true
        try:
            AppRendererShaderUpdaterFactory_instanceCValue = newAppRendererShaderUpdaterFactory()
        except JException:
            AppRendererShaderUpdaterFactory_instanceCFailed = true
            raise
    elif AppRendererShaderUpdaterFactory_instanceCFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AppRendererShaderUpdaterFactory")
    AppRendererShaderUpdaterFactory_instanceCValue


# Java field initializers run after the base initializer
proc initFieldsAppRendererShaderUpdaterFactory(this: AppRendererShaderUpdaterFactory) =
    this.NULL_SHADER_COMPOSITE_ARRAY = newJArray[ShaderComposite](0, default(ShaderComposite))
    this.shaderCompositeArray = this.NULL_SHADER_COMPOSITE_ARRAY
    this.shaderOpenGLProcessorArray = newJArray[ShaderOpenGLProcessor](0, default(ShaderOpenGLProcessor))
    discard

proc initAppRendererShaderUpdaterFactory*(this: AppRendererShaderUpdaterFactory) =
    initShaderUpdater(this)
    this.initFieldsAppRendererShaderUpdaterFactory()

proc newAppRendererShaderUpdaterFactory*(): AppRendererShaderUpdaterFactory =
    result = jnewNamed(AppRendererShaderUpdaterFactory(), "org.allbinary.graphics.opengles.shader.AppRendererShaderUpdaterFactory")
    initAppRendererShaderUpdaterFactory(result)

proc getInstance*(t: typedesc[AppRendererShaderUpdaterFactory]): AppRendererShaderUpdaterFactory {.discardable.} =
        return AppRendererShaderUpdaterFactory.instanceC

method getTestShaders*(this: AppRendererShaderUpdaterFactory): JArray[ShaderOpenGLProcessor] {.base, discardable.} =
        return this.shaderOpenGLProcessorArray

method setShaderComposite*(this: AppRendererShaderUpdaterFactory, object3d: JObject) {.base.} =
        discard

when defined(jStaticCheck):
    proc jStaticCheckAppRendererShaderUpdaterFactory() {.used.} =
        discard AppRendererShaderUpdaterFactory.getInstance()
        discard AppRendererShaderUpdaterFactory.instanceC


when defined(jClinits):
    proc jclinitAppRendererShaderUpdaterFactory*() =
        discard AppRendererShaderUpdaterFactory.instanceC


when declared(newAppRendererShaderUpdaterFactoryHook0):
    newAppRendererShaderUpdaterFactoryHook0 = proc (): ShaderUpdater = newAppRendererShaderUpdaterFactory()

