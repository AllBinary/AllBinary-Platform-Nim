#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary.device

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/device/OpenGLESGraphics as OpenGLESGraphicsModule
export OpenGLESGraphicsModule

type
    OpenGLESGraphicsFactory* = ref object of JObject

proc newOpenGLESGraphicsFactory*(): OpenGLESGraphicsFactory
method getOpenGLESGraphicsInstance*(this: OpenGLESGraphicsFactory): OpenGLESGraphics {.base, discardable.}

import org/allbinary/device/OpenGLESNullGraphicsFactory as OpenGLESNullGraphicsFactoryModule
export OpenGLESNullGraphicsFactoryModule


proc initOpenGLESGraphicsFactory*(this: OpenGLESGraphicsFactory) =
    discard

proc newOpenGLESGraphicsFactory*(): OpenGLESGraphicsFactory =
    result = jnewNamed(OpenGLESGraphicsFactory(), "org.allbinary.device.OpenGLESGraphicsFactory")
    initOpenGLESGraphicsFactory(result)

method getOpenGLESGraphicsInstance*(this: OpenGLESGraphicsFactory): OpenGLESGraphics {.base, discardable.} =
        return OpenGLESNullGraphicsFactory.getInstance()

