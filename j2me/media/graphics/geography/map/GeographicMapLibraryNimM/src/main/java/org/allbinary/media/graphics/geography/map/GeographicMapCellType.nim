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
import java/lang/Integer as IntegerModule
export IntegerModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule

type
    GeographicMapCellType* = ref object of JObject
        logUtil*: LogUtil
        `type`*: int32

proc newGeographicMapCellType*(`type`: int32, reset: int32): GeographicMapCellType
proc initGeographicMapCellType*(this: GeographicMapCellType, `type`: int32, reset: int32)
method getType*(this: GeographicMapCellType): int32 {.base, discardable.}
method toString*(this: GeographicMapCellType): string {.discardable.}

import org/allbinary/logic/math/SmallIntegerSingletonFactory as SmallIntegerSingletonFactoryModule
export SmallIntegerSingletonFactoryModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellTypeFactory as GeographicMapCellTypeFactoryModule
export GeographicMapCellTypeFactoryModule

var GeographicMapCellType_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAYValue: JArray[GeographicMapCellType]
var GeographicMapCellType_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAYSet = false
var GeographicMapCellType_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAYFailed = false
proc NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY*(t: typedesc[GeographicMapCellType]): JArray[GeographicMapCellType] =
    if not GeographicMapCellType_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAYSet:
        GeographicMapCellType_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAYSet = true
        try:
            GeographicMapCellType_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAYValue = newJArray[GeographicMapCellType](0, default(GeographicMapCellType))
        except JException:
            GeographicMapCellType_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAYFailed = true
            raise
    elif GeographicMapCellType_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAYFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GeographicMapCellType")
    GeographicMapCellType_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAYValue

var GeographicMapCellType_NULL_GEOGRAPHIC_MAP_CELL_TYPEValue: GeographicMapCellType
var GeographicMapCellType_NULL_GEOGRAPHIC_MAP_CELL_TYPESet = false
var GeographicMapCellType_NULL_GEOGRAPHIC_MAP_CELL_TYPEFailed = false
proc NULL_GEOGRAPHIC_MAP_CELL_TYPE*(t: typedesc[GeographicMapCellType]): GeographicMapCellType =
    if not GeographicMapCellType_NULL_GEOGRAPHIC_MAP_CELL_TYPESet:
        GeographicMapCellType_NULL_GEOGRAPHIC_MAP_CELL_TYPESet = true
        try:
            GeographicMapCellType_NULL_GEOGRAPHIC_MAP_CELL_TYPEValue = newGeographicMapCellType(Integer.MIN_VALUE, 0)
        except JException:
            GeographicMapCellType_NULL_GEOGRAPHIC_MAP_CELL_TYPEFailed = true
            raise
    elif GeographicMapCellType_NULL_GEOGRAPHIC_MAP_CELL_TYPEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GeographicMapCellType")
    GeographicMapCellType_NULL_GEOGRAPHIC_MAP_CELL_TYPEValue


# Java field initializers run after the base initializer
proc initFieldsGeographicMapCellType(this: GeographicMapCellType) =
    this.logUtil = LogUtil.getInstance()
    
    discard

proc initGeographicMapCellType*(this: GeographicMapCellType, `type`: int32, reset: int32) =
        this.initFieldsGeographicMapCellType()
        this.`type` = `type`
        if `type` != Integer.MIN_VALUE:
            let geographicMapCellTypeFactory: GeographicMapCellTypeFactory = GeographicMapCellTypeFactory.getInstance()
            let geographicMapCellTypeArray: JArray[GeographicMapCellType] = geographicMapCellTypeFactory.getGeographicMapCellTypeArray()
            if (jIsNil(geographicMapCellTypeArray[`type`])) or reset == 1:
                geographicMapCellTypeArray[`type`] = this
                discard
            else:
                if reset != -1:
                    raise newJException("RuntimeException", "")

proc newGeographicMapCellType*(`type`: int32, reset: int32): GeographicMapCellType =
    result = jnewNamed(GeographicMapCellType(), "org.allbinary.media.graphics.geography.map.GeographicMapCellType")
    initGeographicMapCellType(result, `type`, reset)

method getType*(this: GeographicMapCellType): int32 {.base, discardable.} =
        return this.`type`

method toString*(this: GeographicMapCellType): string {.discardable.} =
        return SmallIntegerSingletonFactory.getInstance().getAt(this.`type`).toString()

when defined(jStaticCheck):
    proc jStaticCheckGeographicMapCellType() {.used.} =
        discard GeographicMapCellType.NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY
        discard GeographicMapCellType.NULL_GEOGRAPHIC_MAP_CELL_TYPE


when defined(jClinits):
    proc jclinitGeographicMapCellType*() =
        discard GeographicMapCellType.NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY
        discard GeographicMapCellType.NULL_GEOGRAPHIC_MAP_CELL_TYPE


