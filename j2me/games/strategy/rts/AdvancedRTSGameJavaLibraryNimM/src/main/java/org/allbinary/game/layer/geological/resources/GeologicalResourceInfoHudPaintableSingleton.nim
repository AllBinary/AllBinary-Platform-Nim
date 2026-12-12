#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2006 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary.game.layer.geological.resources

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/game/layer/geological/resources/GeologicalResourceInfoHudPaintable as GeologicalResourceInfoHudPaintableModule
export GeologicalResourceInfoHudPaintableModule

type
    GeologicalResourceInfoHudPaintableSingleton* = ref object of JObject

proc newGeologicalResourceInfoHudPaintableSingleton*(): GeologicalResourceInfoHudPaintableSingleton
proc getInstance*(t: typedesc[GeologicalResourceInfoHudPaintableSingleton]): GeologicalResourceInfoHudPaintable {.discardable.}


var GeologicalResourceInfoHudPaintableSingleton_instanceValue: GeologicalResourceInfoHudPaintable
var GeologicalResourceInfoHudPaintableSingleton_instanceSet = false
var GeologicalResourceInfoHudPaintableSingleton_instanceFailed = false
proc instance*(t: typedesc[GeologicalResourceInfoHudPaintableSingleton]): GeologicalResourceInfoHudPaintable =
    if not GeologicalResourceInfoHudPaintableSingleton_instanceSet:
        GeologicalResourceInfoHudPaintableSingleton_instanceSet = true
        try:
            GeologicalResourceInfoHudPaintableSingleton_instanceValue = newGeologicalResourceInfoHudPaintable()
        except JException:
            GeologicalResourceInfoHudPaintableSingleton_instanceFailed = true
            raise
    elif GeologicalResourceInfoHudPaintableSingleton_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GeologicalResourceInfoHudPaintableSingleton")
    GeologicalResourceInfoHudPaintableSingleton_instanceValue


proc initGeologicalResourceInfoHudPaintableSingleton*(this: GeologicalResourceInfoHudPaintableSingleton) =
    discard

proc newGeologicalResourceInfoHudPaintableSingleton*(): GeologicalResourceInfoHudPaintableSingleton =
    result = jnewNamed(GeologicalResourceInfoHudPaintableSingleton(), "org.allbinary.game.layer.geological.resources.GeologicalResourceInfoHudPaintableSingleton")
    initGeologicalResourceInfoHudPaintableSingleton(result)

proc getInstance*(t: typedesc[GeologicalResourceInfoHudPaintableSingleton]): GeologicalResourceInfoHudPaintable {.discardable.} =
        return GeologicalResourceInfoHudPaintableSingleton.instance

when defined(jStaticCheck):
    proc jStaticCheckGeologicalResourceInfoHudPaintableSingleton() {.used.} =
        discard GeologicalResourceInfoHudPaintableSingleton.getInstance()
        discard GeologicalResourceInfoHudPaintableSingleton.instance


when defined(jClinits):
    proc jclinitGeologicalResourceInfoHudPaintableSingleton*() =
        discard GeologicalResourceInfoHudPaintableSingleton.instance


