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
    GDLazyResources* = ref object of JObject
        imageResourceWidthArray*: JArray[int32]
        imageResourceHeightArray*: JArray[int32]
        requiredResourcesBeforeLoadingArray*: JArray[string]

proc newGDLazyResources*(): GDLazyResources
proc getInstance*(t: typedesc[GDLazyResources]): GDLazyResources {.discardable.}


var GDLazyResources_instanceValue: GDLazyResources
var GDLazyResources_instanceSet = false
var GDLazyResources_instanceFailed = false
proc instance*(t: typedesc[GDLazyResources]): GDLazyResources =
    if not GDLazyResources_instanceSet:
        GDLazyResources_instanceSet = true
        try:
            GDLazyResources_instanceValue = newGDLazyResources()
        except JException:
            GDLazyResources_instanceFailed = true
            raise
    elif GDLazyResources_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GDLazyResources")
    GDLazyResources_instanceValue


# Java field initializers run after the base initializer
proc initFieldsGDLazyResources(this: GDLazyResources) =
    this.imageResourceWidthArray = newJArray[int32](0, default(int32))
    this.imageResourceHeightArray = newJArray[int32](0, default(int32))
    this.requiredResourcesBeforeLoadingArray = newJArray[system.string](0, "")
    discard

proc initGDLazyResources*(this: GDLazyResources) =
    this.initFieldsGDLazyResources()

proc newGDLazyResources*(): GDLazyResources =
    result = jnewNamed(GDLazyResources(), "org.allbinary.game.gd.resource.GDLazyResources")
    initGDLazyResources(result)

proc getInstance*(t: typedesc[GDLazyResources]): GDLazyResources {.discardable.} =
        return GDLazyResources.instance

when defined(jStaticCheck):
    proc jStaticCheckGDLazyResources() {.used.} =
        discard GDLazyResources.getInstance()
        discard GDLazyResources.instance


when defined(jClinits):
    proc jclinitGDLazyResources*() =
        discard GDLazyResources.instance


