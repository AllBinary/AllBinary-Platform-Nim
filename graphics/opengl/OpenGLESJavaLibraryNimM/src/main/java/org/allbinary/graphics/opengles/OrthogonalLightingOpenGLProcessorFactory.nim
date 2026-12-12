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
import org/allbinary/graphics/opengles/OpenGLProcessor as OpenGLProcessorModule
export OpenGLProcessorModule

type
    OrthogonalLightingOpenGLProcessorFactory* = ref object of JObject
        sceneLightingOrthogonalModeOpenGLProcessor*: OpenGLProcessor
        sceneLightsOrthogonalModeOpenGLProcessor*: OpenGLProcessor

proc newOrthogonalLightingOpenGLProcessorFactory*(): OrthogonalLightingOpenGLProcessorFactory
proc getInstance*(t: typedesc[OrthogonalLightingOpenGLProcessorFactory]): OrthogonalLightingOpenGLProcessorFactory {.discardable.}

import org/allbinary/graphics/opengles/NullOpenGLProcessorFactory as NullOpenGLProcessorFactoryModule
export NullOpenGLProcessorFactoryModule

var OrthogonalLightingOpenGLProcessorFactory_instanceValue: OrthogonalLightingOpenGLProcessorFactory
var OrthogonalLightingOpenGLProcessorFactory_instanceSet = false
var OrthogonalLightingOpenGLProcessorFactory_instanceFailed = false
proc instance*(t: typedesc[OrthogonalLightingOpenGLProcessorFactory]): OrthogonalLightingOpenGLProcessorFactory =
    if not OrthogonalLightingOpenGLProcessorFactory_instanceSet:
        OrthogonalLightingOpenGLProcessorFactory_instanceSet = true
        try:
            OrthogonalLightingOpenGLProcessorFactory_instanceValue = newOrthogonalLightingOpenGLProcessorFactory()
        except JException:
            OrthogonalLightingOpenGLProcessorFactory_instanceFailed = true
            raise
    elif OrthogonalLightingOpenGLProcessorFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class OrthogonalLightingOpenGLProcessorFactory")
    OrthogonalLightingOpenGLProcessorFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsOrthogonalLightingOpenGLProcessorFactory(this: OrthogonalLightingOpenGLProcessorFactory) =
    this.sceneLightingOrthogonalModeOpenGLProcessor = NullOpenGLProcessorFactory.getInstance()
    this.sceneLightsOrthogonalModeOpenGLProcessor = NullOpenGLProcessorFactory.getInstance()
    discard

proc initOrthogonalLightingOpenGLProcessorFactory*(this: OrthogonalLightingOpenGLProcessorFactory) =
    this.initFieldsOrthogonalLightingOpenGLProcessorFactory()

proc newOrthogonalLightingOpenGLProcessorFactory*(): OrthogonalLightingOpenGLProcessorFactory =
    result = jnewNamed(OrthogonalLightingOpenGLProcessorFactory(), "org.allbinary.graphics.opengles.OrthogonalLightingOpenGLProcessorFactory")
    initOrthogonalLightingOpenGLProcessorFactory(result)

proc getInstance*(t: typedesc[OrthogonalLightingOpenGLProcessorFactory]): OrthogonalLightingOpenGLProcessorFactory {.discardable.} =
        return OrthogonalLightingOpenGLProcessorFactory.instance

when defined(jStaticCheck):
    proc jStaticCheckOrthogonalLightingOpenGLProcessorFactory() {.used.} =
        discard OrthogonalLightingOpenGLProcessorFactory.getInstance()
        discard OrthogonalLightingOpenGLProcessorFactory.instance


when defined(jClinits):
    proc jclinitOrthogonalLightingOpenGLProcessorFactory*() =
        discard OrthogonalLightingOpenGLProcessorFactory.instance


