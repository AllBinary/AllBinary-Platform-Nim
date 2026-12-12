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
# package org.allbinary.media.graphics.geography.map

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellType as GeographicMapCellTypeModule
export GeographicMapCellTypeModule

type
    GeographicMapCellTypeFactory* = ref object of JObject
        logUtil*: LogUtil
        geographicMapCellTypeArray*: JArray[GeographicMapCellType]

proc newGeographicMapCellTypeFactory*(): GeographicMapCellTypeFactory
proc getInstance*(t: typedesc[GeographicMapCellTypeFactory]): GeographicMapCellTypeFactory {.discardable.}
method get*(this: GeographicMapCellTypeFactory, `type`: int32): GeographicMapCellType {.base, discardable.}
method getGeographicMapCellTypeArray*(this: GeographicMapCellTypeFactory): JArray[GeographicMapCellType] {.base, discardable.}
method getStartType*(this: GeographicMapCellTypeFactory): int32 {.base, discardable.}
method getEndType*(this: GeographicMapCellTypeFactory): int32 {.base, discardable.}
method getEmptyType*(this: GeographicMapCellTypeFactory): int32 {.base, discardable.}
method isPath*(this: GeographicMapCellTypeFactory, cellType: GeographicMapCellType): bool {.base, discardable.}


var GeographicMapCellTypeFactory_instanceValue: GeographicMapCellTypeFactory
var GeographicMapCellTypeFactory_instanceSet = false
var GeographicMapCellTypeFactory_instanceFailed = false
proc instance*(t: typedesc[GeographicMapCellTypeFactory]): GeographicMapCellTypeFactory =
    if not GeographicMapCellTypeFactory_instanceSet:
        GeographicMapCellTypeFactory_instanceSet = true
        try:
            GeographicMapCellTypeFactory_instanceValue = newGeographicMapCellTypeFactory()
        except JException:
            GeographicMapCellTypeFactory_instanceFailed = true
            raise
    elif GeographicMapCellTypeFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GeographicMapCellTypeFactory")
    GeographicMapCellTypeFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsGeographicMapCellTypeFactory(this: GeographicMapCellTypeFactory) =
    this.logUtil = LogUtil.getInstance()
    this.geographicMapCellTypeArray = newJArray[GeographicMapCellType](512, default(GeographicMapCellType))
    discard

proc initGeographicMapCellTypeFactory*(this: GeographicMapCellTypeFactory) =
    this.initFieldsGeographicMapCellTypeFactory()

proc newGeographicMapCellTypeFactory*(): GeographicMapCellTypeFactory =
    result = jnewNamed(GeographicMapCellTypeFactory(), "org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory")
    initGeographicMapCellTypeFactory(result)

proc getInstance*(t: typedesc[GeographicMapCellTypeFactory]): GeographicMapCellTypeFactory {.discardable.} =
        return GeographicMapCellTypeFactory.instance

method get*(this: GeographicMapCellTypeFactory, `type`: int32): GeographicMapCellType {.base, discardable.} =
        return this.geographicMapCellTypeArray[`type`]

method getGeographicMapCellTypeArray*(this: GeographicMapCellTypeFactory): JArray[GeographicMapCellType] {.base, discardable.} =
        return this.geographicMapCellTypeArray

method getStartType*(this: GeographicMapCellTypeFactory): int32 {.base, discardable.} =
        raise newJException("RuntimeException", "")

method getEndType*(this: GeographicMapCellTypeFactory): int32 {.base, discardable.} =
        raise newJException("RuntimeException", "")

method getEmptyType*(this: GeographicMapCellTypeFactory): int32 {.base, discardable.} =
        raise newJException("RuntimeException", "")

method isPath*(this: GeographicMapCellTypeFactory, cellType: GeographicMapCellType): bool {.base, discardable.} =
        raise newJException("RuntimeException", "")

when defined(jStaticCheck):
    proc jStaticCheckGeographicMapCellTypeFactory() {.used.} =
        discard GeographicMapCellTypeFactory.getInstance()
        discard GeographicMapCellTypeFactory.instance


when defined(jClinits):
    proc jclinitGeographicMapCellTypeFactory*() =
        discard GeographicMapCellTypeFactory.instance


