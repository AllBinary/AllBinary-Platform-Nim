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
# package org.platform

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/util/ABHashtable as ABHashtableModule
export ABHashtableModule

type
    ThreedObjResources* = ref object of JObject
        hashtable*: ABHashtable

proc newThreedObjResources*(): ThreedObjResources
proc getInstance*(t: typedesc[ThreedObjResources]): ThreedObjResources {.discardable.}
method get*(this: ThreedObjResources, resourceName: string): string {.base, discardable.}

import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule

var ThreedObjResources_instanceValue: ThreedObjResources
var ThreedObjResources_instanceSet = false
var ThreedObjResources_instanceFailed = false
proc instance*(t: typedesc[ThreedObjResources]): ThreedObjResources =
    if not ThreedObjResources_instanceSet:
        ThreedObjResources_instanceSet = true
        try:
            ThreedObjResources_instanceValue = newThreedObjResources()
        except JException:
            ThreedObjResources_instanceFailed = true
            raise
    elif ThreedObjResources_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ThreedObjResources")
    ThreedObjResources_instanceValue


# Java field initializers run after the base initializer
proc initFieldsThreedObjResources(this: ThreedObjResources) =
    this.hashtable = StdUtil.getInstance().createHashtable()
    discard

proc initThreedObjResources*(this: ThreedObjResources) =
    this.initFieldsThreedObjResources()

proc newThreedObjResources*(): ThreedObjResources =
    result = jnewNamed(ThreedObjResources(), "org.platform.ThreedObjResources")
    initThreedObjResources(result)

proc getInstance*(t: typedesc[ThreedObjResources]): ThreedObjResources {.discardable.} =
        return ThreedObjResources.instance

method get*(this: ThreedObjResources, resourceName: string): string {.base, discardable.} =
        let resourceName2: string = jCastString(this.hashtable.get(resourceName))
        if (not jIsNil(resourceName2)):
            return resourceName2
        return resourceName

when defined(jStaticCheck):
    proc jStaticCheckThreedObjResources() {.used.} =
        discard ThreedObjResources.getInstance()
        discard ThreedObjResources.instance


when defined(jClinits):
    proc jclinitThreedObjResources*() =
        discard ThreedObjResources.instance


