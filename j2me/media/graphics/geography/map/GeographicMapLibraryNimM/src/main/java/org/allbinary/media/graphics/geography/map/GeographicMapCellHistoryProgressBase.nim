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
# package org.allbinary.media.graphics.geography.map

{.warning[UnusedImport]: off.}
import allbinary_java

type
    GeographicMapCellHistoryProgressBase* = ref object of JObject

proc newGeographicMapCellHistoryProgressBase*(): GeographicMapCellHistoryProgressBase
proc initGeographicMapCellHistoryProgressBase*(this: GeographicMapCellHistoryProgressBase)
proc getInstance*(t: typedesc[GeographicMapCellHistoryProgressBase]): GeographicMapCellHistoryProgressBase {.discardable.}
method init*(this: GeographicMapCellHistoryProgressBase) {.base.}
method isAnyProgress*(this: GeographicMapCellHistoryProgressBase): bool {.base, discardable.}


var GeographicMapCellHistoryProgressBase_instanceValue: GeographicMapCellHistoryProgressBase
var GeographicMapCellHistoryProgressBase_instanceSet = false
var GeographicMapCellHistoryProgressBase_instanceFailed = false
proc instance*(t: typedesc[GeographicMapCellHistoryProgressBase]): GeographicMapCellHistoryProgressBase =
    if not GeographicMapCellHistoryProgressBase_instanceSet:
        GeographicMapCellHistoryProgressBase_instanceSet = true
        try:
            GeographicMapCellHistoryProgressBase_instanceValue = newGeographicMapCellHistoryProgressBase()
        except JException:
            GeographicMapCellHistoryProgressBase_instanceFailed = true
            raise
    elif GeographicMapCellHistoryProgressBase_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GeographicMapCellHistoryProgressBase")
    GeographicMapCellHistoryProgressBase_instanceValue


proc getInstance*(t: typedesc[GeographicMapCellHistoryProgressBase]): GeographicMapCellHistoryProgressBase {.discardable.} =
        return GeographicMapCellHistoryProgressBase.instance

proc initGeographicMapCellHistoryProgressBase*(this: GeographicMapCellHistoryProgressBase) =
        discard
        discard

proc newGeographicMapCellHistoryProgressBase*(): GeographicMapCellHistoryProgressBase =
    result = jnewNamed(GeographicMapCellHistoryProgressBase(), "org.allbinary.media.graphics.geography.map.GeographicMapCellHistoryProgressBase")
    initGeographicMapCellHistoryProgressBase(result)

method init*(this: GeographicMapCellHistoryProgressBase) {.base.} =
        raise newJException("RuntimeException", "")

method isAnyProgress*(this: GeographicMapCellHistoryProgressBase): bool {.base, discardable.} =
        raise newJException("RuntimeException", "")

when defined(jStaticCheck):
    proc jStaticCheckGeographicMapCellHistoryProgressBase() {.used.} =
        discard GeographicMapCellHistoryProgressBase.getInstance()
        discard GeographicMapCellHistoryProgressBase.instance


when defined(jClinits):
    proc jclinitGeographicMapCellHistoryProgressBase*() =
        discard GeographicMapCellHistoryProgressBase.instance


