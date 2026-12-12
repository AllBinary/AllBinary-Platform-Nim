#[
 
  AllBinary Open License Version 1
  Copyright (c) 2011 AllBinary
  
  By agreeing to this license you and any business entity you represent are
  legally bound to the AllBinary Open License Version 1 legal agreement.
  
  You may obtain the AllBinary Open License Version 1 legal agreement from
  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
  
  Created By: Travis Berthelot
   
]#
# Generated Code Do Not Modify
# package org.allbinary.time

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/time/StupidTimer as StupidTimerModule
export StupidTimerModule

type
    RendererInitializedStupidTimerFactory* = ref object of JObject

proc newRendererInitializedStupidTimerFactory*(): RendererInitializedStupidTimerFactory
proc getInstance*(t: typedesc[RendererInitializedStupidTimerFactory]): StupidTimer {.discardable.}


var RendererInitializedStupidTimerFactory_instanceValue: StupidTimer
var RendererInitializedStupidTimerFactory_instanceSet = false
var RendererInitializedStupidTimerFactory_instanceFailed = false
proc instance*(t: typedesc[RendererInitializedStupidTimerFactory]): StupidTimer =
    if not RendererInitializedStupidTimerFactory_instanceSet:
        RendererInitializedStupidTimerFactory_instanceSet = true
        try:
            RendererInitializedStupidTimerFactory_instanceValue = newStupidTimer()
        except JException:
            RendererInitializedStupidTimerFactory_instanceFailed = true
            raise
    elif RendererInitializedStupidTimerFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class RendererInitializedStupidTimerFactory")
    RendererInitializedStupidTimerFactory_instanceValue


proc initRendererInitializedStupidTimerFactory*(this: RendererInitializedStupidTimerFactory) =
    discard

proc newRendererInitializedStupidTimerFactory*(): RendererInitializedStupidTimerFactory =
    result = jnewNamed(RendererInitializedStupidTimerFactory(), "org.allbinary.time.RendererInitializedStupidTimerFactory")
    initRendererInitializedStupidTimerFactory(result)

proc getInstance*(t: typedesc[RendererInitializedStupidTimerFactory]): StupidTimer {.discardable.} =
        return RendererInitializedStupidTimerFactory.instance

when defined(jStaticCheck):
    proc jStaticCheckRendererInitializedStupidTimerFactory() {.used.} =
        discard RendererInitializedStupidTimerFactory.getInstance()
        discard RendererInitializedStupidTimerFactory.instance


when defined(jClinits):
    proc jclinitRendererInitializedStupidTimerFactory*() =
        discard RendererInitializedStupidTimerFactory.instance


