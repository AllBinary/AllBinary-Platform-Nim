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
proc instance*(t: typedesc[OrthogonalLightingOpenGLProcessorFactory]): OrthogonalLightingOpenGLProcessorFactory =
    if not OrthogonalLightingOpenGLProcessorFactory_instanceSet:
        OrthogonalLightingOpenGLProcessorFactory_instanceSet = true
        OrthogonalLightingOpenGLProcessorFactory_instanceValue = newOrthogonalLightingOpenGLProcessorFactory()
    OrthogonalLightingOpenGLProcessorFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsOrthogonalLightingOpenGLProcessorFactory(this: OrthogonalLightingOpenGLProcessorFactory) =
    this.sceneLightingOrthogonalModeOpenGLProcessor = NullOpenGLProcessorFactory.getInstance()
    this.sceneLightsOrthogonalModeOpenGLProcessor = NullOpenGLProcessorFactory.getInstance()
    discard

proc initOrthogonalLightingOpenGLProcessorFactory*(this: OrthogonalLightingOpenGLProcessorFactory) =
    this.initFieldsOrthogonalLightingOpenGLProcessorFactory()

proc newOrthogonalLightingOpenGLProcessorFactory*(): OrthogonalLightingOpenGLProcessorFactory =
    result = OrthogonalLightingOpenGLProcessorFactory()
    initOrthogonalLightingOpenGLProcessorFactory(result)

proc getInstance*(t: typedesc[OrthogonalLightingOpenGLProcessorFactory]): OrthogonalLightingOpenGLProcessorFactory {.discardable.} =
        return OrthogonalLightingOpenGLProcessorFactory.instance

when defined(jStaticCheck):
    proc jStaticCheckOrthogonalLightingOpenGLProcessorFactory() {.used.} =
        discard OrthogonalLightingOpenGLProcessorFactory.getInstance()
        discard OrthogonalLightingOpenGLProcessorFactory.instance


