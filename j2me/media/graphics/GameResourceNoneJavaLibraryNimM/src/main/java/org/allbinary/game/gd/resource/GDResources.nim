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
# package org.allbinary.game.gd.resource

{.warning[UnusedImport]: off.}
import allbinary_java

type
    GDResources* = ref object of JObject
        resourceStringArray*: JArray[string]
        currentLayoutRequiredTotal*: int32

proc newGDResources*(): GDResources
proc getInstance*(t: typedesc[GDResources]): GDResources {.discardable.}


var GDResources_instanceValue: GDResources
var GDResources_instanceSet = false
var GDResources_instanceFailed = false
proc instance*(t: typedesc[GDResources]): GDResources =
    if not GDResources_instanceSet:
        GDResources_instanceSet = true
        try:
            GDResources_instanceValue = newGDResources()
        except JException:
            GDResources_instanceFailed = true
            raise
    elif GDResources_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GDResources")
    GDResources_instanceValue


# Java field initializers run after the base initializer
proc initFieldsGDResources(this: GDResources) =
    this.resourceStringArray = newJArray[system.string](0, "")
    this.currentLayoutRequiredTotal = 0
    discard

proc initGDResources*(this: GDResources) =
    this.initFieldsGDResources()

proc newGDResources*(): GDResources =
    result = jnewNamed(GDResources(), "org.allbinary.game.gd.resource.GDResources")
    initGDResources(result)

proc getInstance*(t: typedesc[GDResources]): GDResources {.discardable.} =
        return GDResources.instance

when defined(jStaticCheck):
    proc jStaticCheckGDResources() {.used.} =
        discard GDResources.getInstance()
        discard GDResources.instance


when defined(jClinits):
    proc jclinitGDResources*() =
        discard GDResources.instance


