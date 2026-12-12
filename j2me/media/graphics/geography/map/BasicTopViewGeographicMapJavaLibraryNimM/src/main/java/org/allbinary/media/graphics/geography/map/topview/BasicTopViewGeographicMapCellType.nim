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
# package org.allbinary.media.graphics.geography.map.topview

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Integer as IntegerModule
export IntegerModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellType as GeographicMapCellTypeModule
export GeographicMapCellTypeModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule

type
    BasicTopViewGeographicMapCellType* = ref object of JObject
        logUtil*: LogUtil
        name*: string
        cost*: int32
        types*: JArray[int32]

proc newBasicTopViewGeographicMapCellType*(name: string, types: BasicArrayList, cost: int32): BasicTopViewGeographicMapCellType
proc initBasicTopViewGeographicMapCellType*(this: BasicTopViewGeographicMapCellType, name: string, types: BasicArrayList, cost: int32)
proc createType*(t: typedesc[BasicTopViewGeographicMapCellType], name: string, `type`: int32, cost: int32): BasicTopViewGeographicMapCellType {.discardable.}
method isType*(this: BasicTopViewGeographicMapCellType, `type`: GeographicMapCellType): bool {.base, discardable.}
method hasType*(this: BasicTopViewGeographicMapCellType, `type`: int32): bool {.base, discardable.}
method getTypes*(this: BasicTopViewGeographicMapCellType): JArray[int32] {.base, discardable.}
method toString*(this: BasicTopViewGeographicMapCellType): string {.discardable.}

import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellTypeFactory as GeographicMapCellTypeFactoryModule
export GeographicMapCellTypeFactoryModule
import org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMapCellType as RaceTrackGeographicMapCellTypeModule
export RaceTrackGeographicMapCellTypeModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/allbinary/util/BasicArrayListS as BasicArrayListSModule
export BasicArrayListSModule


# Java field initializers run after the base initializer
proc initFieldsBasicTopViewGeographicMapCellType(this: BasicTopViewGeographicMapCellType) =
    this.logUtil = LogUtil.getInstance()
    
    
    
    discard

proc createType*(t: typedesc[BasicTopViewGeographicMapCellType], name: string, `type`: int32, cost: int32): BasicTopViewGeographicMapCellType {.discardable.} =
        let types: BasicArrayList = newBasicArrayListS(1)
        types.add(`type`)
        return newBasicTopViewGeographicMapCellType(name, types, cost)

proc initBasicTopViewGeographicMapCellType*(this: BasicTopViewGeographicMapCellType, name: string, types: BasicArrayList, cost: int32) =
        this.initFieldsBasicTopViewGeographicMapCellType()
        let size: int32 = types.size()
        let typeArray: JArray[int32] = newJArray[int32](size, default(int32))
        var typeAsInteger: int32 = 0
        var `type`: int32 = 0
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                typeAsInteger = (jUnboxInteger(types.get(index)))
                `type` = typeAsInteger.intValue()
                if (jIsNil(GeographicMapCellTypeFactory.getInstance().getGeographicMapCellTypeArray()[`type`])):
                    discard newRaceTrackGeographicMapCellType(name, `type`, cost, 0)
                    discard
                else:
                    discard
                typeArray[index] = `type`
        this.name = name
        this.cost = cost
        this.types = typeArray

proc newBasicTopViewGeographicMapCellType*(name: string, types: BasicArrayList, cost: int32): BasicTopViewGeographicMapCellType =
    result = jnewNamed(BasicTopViewGeographicMapCellType(), "org.allbinary.media.graphics.geography.map.topview.BasicTopViewGeographicMapCellType")
    initBasicTopViewGeographicMapCellType(result, name, types, cost)

method isType*(this: BasicTopViewGeographicMapCellType, `type`: GeographicMapCellType): bool {.base, discardable.} =
        return this.hasType(`type`.getType())

method hasType*(this: BasicTopViewGeographicMapCellType, `type`: int32): bool {.base, discardable.} =
        let size: int32 = this.types.length
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                if this.types[index] == `type`:
                    return true
        return false

method getTypes*(this: BasicTopViewGeographicMapCellType): JArray[int32] {.base, discardable.} =
        return this.types

method toString*(this: BasicTopViewGeographicMapCellType): string {.discardable.} =
        let stringMaker: StringMaker = newStringMaker()
        let size: int32 = this.types.length
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                stringMaker.appendint(this.types[index]).append(CommonSeps.getInstance().COMMA)
        return stringMaker.toString()

when defined(jStaticCheck):
    proc jStaticCheckBasicTopViewGeographicMapCellType() {.used.} =
        discard BasicTopViewGeographicMapCellType.createType(default(string), default(int32), default(int32))


