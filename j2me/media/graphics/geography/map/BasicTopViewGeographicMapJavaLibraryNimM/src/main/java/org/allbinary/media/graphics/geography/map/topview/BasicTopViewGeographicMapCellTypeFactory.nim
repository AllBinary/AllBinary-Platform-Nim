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
# package org.allbinary.media.graphics.geography.map.topview

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/media/graphics/geography/map/GeographicMapCellType as GeographicMapCellTypeModule
export GeographicMapCellTypeModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellTypeFactory as GeographicMapCellTypeFactoryModule
export GeographicMapCellTypeFactoryModule
import org/allbinary/util/ABHashtable as ABHashtableModule
export ABHashtableModule
import org/allbinary/media/graphics/geography/map/topview/BasicTopViewGeographicMapCellType as BasicTopViewGeographicMapCellTypeModule
export BasicTopViewGeographicMapCellTypeModule

type
    BasicTopViewGeographicMapCellTypeFactory* = ref object of GeographicMapCellTypeFactory
        BLOCK_CELL_TYPE*: BasicTopViewGeographicMapCellType
        OFF_MAP_CELL_TYPE*: BasicTopViewGeographicMapCellType
        FLOOR_CELL_TYPE*: BasicTopViewGeographicMapCellType
        DOOR_CELL_TYPE*: BasicTopViewGeographicMapCellType
        STAIRS_UP_CELL_TYPE*: BasicTopViewGeographicMapCellType
        STAIRS_DOWN_CELL_TYPE*: BasicTopViewGeographicMapCellType
        OTHER_CELL_TYPE*: BasicTopViewGeographicMapCellType
        maxTileId*: int32

proc newBasicTopViewGeographicMapCellTypeFactory*(tileTypeToTileIdsMap: ABHashtable, maxTileId: int32): BasicTopViewGeographicMapCellTypeFactory
proc initBasicTopViewGeographicMapCellTypeFactory*(this: BasicTopViewGeographicMapCellTypeFactory, tileTypeToTileIdsMap: ABHashtable, maxTileId: int32)
method getStartType*(this: BasicTopViewGeographicMapCellTypeFactory): int32 {.discardable.}
method getEndType*(this: BasicTopViewGeographicMapCellTypeFactory): int32 {.discardable.}
method getEmptyType*(this: BasicTopViewGeographicMapCellTypeFactory): int32 {.discardable.}
method isPath*(this: BasicTopViewGeographicMapCellTypeFactory, cellType: GeographicMapCellType): bool {.discardable.}
method toString*(this: BasicTopViewGeographicMapCellTypeFactory): string {.discardable.}

import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMapCellType as RaceTrackGeographicMapCellTypeModule
export RaceTrackGeographicMapCellTypeModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/util/HashtableUtil as HashtableUtilModule
export HashtableUtilModule
import org/allbinary/media/graphics/geography/map/topview/BasicTopViewGeographicMapStrings as BasicTopViewGeographicMapStringsModule
export BasicTopViewGeographicMapStringsModule


# Java field initializers run after the base initializer
proc initFieldsBasicTopViewGeographicMapCellTypeFactory(this: BasicTopViewGeographicMapCellTypeFactory) =
    
    
    
    
    
    
    
    
    discard

proc initBasicTopViewGeographicMapCellTypeFactory*(this: BasicTopViewGeographicMapCellTypeFactory, tileTypeToTileIdsMap: ABHashtable, maxTileId: int32) =
        initGeographicMapCellTypeFactory(this)
        this.initFieldsBasicTopViewGeographicMapCellTypeFactory()
        let commonStrings: CommonStrings = CommonStrings.getInstance()
        this.logUtil.putF(commonStrings.START, this, commonStrings.CONSTRUCTOR)
        this.maxTileId = maxTileId
        let basicTopViewGeographicMapStrings: BasicTopViewGeographicMapStrings = BasicTopViewGeographicMapStrings.getInstance()
        let geographicMapCellTypeFactory: GeographicMapCellTypeFactory = GeographicMapCellTypeFactory.getInstance()
        let geographicMapCellTypeArray: JArray[GeographicMapCellType] = geographicMapCellTypeFactory.getGeographicMapCellTypeArray()
        var `type`: int32 = 0
        if (jIsNil(geographicMapCellTypeArray[`type`])):
            discard newRaceTrackGeographicMapCellType(CommonStrings.getInstance().UNKNOWN, `type`, 999, 0)
            discard
        else:
            discard
        var BLOCK_CELL_TYPE: BasicTopViewGeographicMapCellType = BasicTopViewGeographicMapCellType.createType(basicTopViewGeographicMapStrings.DEFAULT, 1, 1)
        var OFF_MAP_CELL_TYPE: BasicTopViewGeographicMapCellType = BLOCK_CELL_TYPE
        var FLOOR_CELL_TYPE: BasicTopViewGeographicMapCellType = BLOCK_CELL_TYPE
        var DOOR_CELL_TYPE: BasicTopViewGeographicMapCellType = BLOCK_CELL_TYPE
        var STAIRS_UP_CELL_TYPE: BasicTopViewGeographicMapCellType = BLOCK_CELL_TYPE
        var STAIRS_DOWN_CELL_TYPE: BasicTopViewGeographicMapCellType = BLOCK_CELL_TYPE
        var OTHER_CELL_TYPE: BasicTopViewGeographicMapCellType = BLOCK_CELL_TYPE
        let keyArray: JArray[JObject] = HashtableUtil.getInstance().getKeysAsArray(tileTypeToTileIdsMap)
        let size: int32 = keyArray.length
        var idsWithTypeList: BasicArrayList = nil
        var key: string = ""
        var basicPlatormGeographicMapCellType: BasicTopViewGeographicMapCellType = nil
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                key = jCastString(keyArray[index])
                idsWithTypeList = BasicArrayList(JObject(tileTypeToTileIdsMap.get(key)))
                if (key == basicTopViewGeographicMapStrings.WALL):
                    basicPlatormGeographicMapCellType = newBasicTopViewGeographicMapCellType(basicTopViewGeographicMapStrings.WALL, idsWithTypeList, 1000)
                    BLOCK_CELL_TYPE = basicPlatormGeographicMapCellType
                    discard
                elif (key == basicTopViewGeographicMapStrings.OFF_MAP):
                    basicPlatormGeographicMapCellType = newBasicTopViewGeographicMapCellType(basicTopViewGeographicMapStrings.OFF_MAP, idsWithTypeList, 1001)
                    OFF_MAP_CELL_TYPE = basicPlatormGeographicMapCellType
                    discard
                elif (key == basicTopViewGeographicMapStrings.FLOOR):
                    basicPlatormGeographicMapCellType = newBasicTopViewGeographicMapCellType(basicTopViewGeographicMapStrings.FLOOR, idsWithTypeList, 1)
                    FLOOR_CELL_TYPE = basicPlatormGeographicMapCellType
                    discard
                elif (key == basicTopViewGeographicMapStrings.DOOR):
                    basicPlatormGeographicMapCellType = newBasicTopViewGeographicMapCellType(basicTopViewGeographicMapStrings.DOOR, idsWithTypeList, 1)
                    DOOR_CELL_TYPE = basicPlatormGeographicMapCellType
                    discard
                elif (key == basicTopViewGeographicMapStrings.STAIRS_UP):
                    basicPlatormGeographicMapCellType = newBasicTopViewGeographicMapCellType(basicTopViewGeographicMapStrings.STAIRS_UP, idsWithTypeList, 1)
                    STAIRS_UP_CELL_TYPE = basicPlatormGeographicMapCellType
                    discard
                elif (key == basicTopViewGeographicMapStrings.STAIRS_DOWN):
                    basicPlatormGeographicMapCellType = newBasicTopViewGeographicMapCellType(basicTopViewGeographicMapStrings.STAIRS_DOWN, idsWithTypeList, 1)
                    STAIRS_DOWN_CELL_TYPE = basicPlatormGeographicMapCellType
                    discard
                elif (key == basicTopViewGeographicMapStrings.OTHER):
                    basicPlatormGeographicMapCellType = newBasicTopViewGeographicMapCellType(basicTopViewGeographicMapStrings.OTHER, idsWithTypeList, 1)
                    OTHER_CELL_TYPE = basicPlatormGeographicMapCellType
        this.BLOCK_CELL_TYPE = BLOCK_CELL_TYPE
        this.OFF_MAP_CELL_TYPE = OFF_MAP_CELL_TYPE
        this.FLOOR_CELL_TYPE = FLOOR_CELL_TYPE
        this.DOOR_CELL_TYPE = DOOR_CELL_TYPE
        this.STAIRS_UP_CELL_TYPE = STAIRS_UP_CELL_TYPE
        this.STAIRS_DOWN_CELL_TYPE = STAIRS_DOWN_CELL_TYPE
        this.OTHER_CELL_TYPE = OTHER_CELL_TYPE
        `type` = this.maxTileId -% 1
        if (jIsNil(geographicMapCellTypeArray[`type`])):
            discard newRaceTrackGeographicMapCellType(commonStrings.START, `type`, 1, 0)
            discard
        else:
            discard
        `type` = this.maxTileId -% 2
        if (jIsNil(geographicMapCellTypeArray[`type`])):
            discard newRaceTrackGeographicMapCellType(commonStrings.START, `type`, 1, 0)
            discard
        else:
            discard

proc newBasicTopViewGeographicMapCellTypeFactory*(tileTypeToTileIdsMap: ABHashtable, maxTileId: int32): BasicTopViewGeographicMapCellTypeFactory =
    result = jnewNamed(BasicTopViewGeographicMapCellTypeFactory(), "org.allbinary.media.graphics.geography.map.topview.BasicTopViewGeographicMapCellTypeFactory")
    initBasicTopViewGeographicMapCellTypeFactory(result, tileTypeToTileIdsMap, maxTileId)

method getStartType*(this: BasicTopViewGeographicMapCellTypeFactory): int32 {.discardable.} =
        return this.maxTileId -% 1

method getEndType*(this: BasicTopViewGeographicMapCellTypeFactory): int32 {.discardable.} =
        return this.maxTileId -% 2

method getEmptyType*(this: BasicTopViewGeographicMapCellTypeFactory): int32 {.discardable.} =
        return this.FLOOR_CELL_TYPE.getTypes()[0]

method isPath*(this: BasicTopViewGeographicMapCellTypeFactory, cellType: GeographicMapCellType): bool {.discardable.} =
        if this.FLOOR_CELL_TYPE.isType(cellType):
            return true
        return false

method toString*(this: BasicTopViewGeographicMapCellTypeFactory): string {.discardable.} =
        return newStringMaker().append("key: WALL/BLOCK_CELL_TYPE: ").append(this.BLOCK_CELL_TYPE.toString()).append("key: FLOOR_CELL_TYPE: ").append(this.FLOOR_CELL_TYPE.toString()).append("key: OTHER_CELL_TYPE: ").append(this.OTHER_CELL_TYPE.toString()).append("key: OFF_MAP_CELL_TYPE: ").append(this.OFF_MAP_CELL_TYPE.toString()).append("key: DOOR_CELL_TYPE: ").append(this.DOOR_CELL_TYPE.toString()).append("key: STAIRS_DOWN_CELL_TYPE: ").append(this.STAIRS_DOWN_CELL_TYPE.toString()).append("key: STAIRS_UP_CELL_TYPE: ").append(this.STAIRS_UP_CELL_TYPE.toString()).toString()

when declared(newBasicTopViewGeographicMapCellTypeFactoryHook2):
    newBasicTopViewGeographicMapCellTypeFactoryHook2 = proc (tileTypeToTileIdsMap: ABHashtable, maxTileId: int32): GeographicMapCellTypeFactory = newBasicTopViewGeographicMapCellTypeFactory(tileTypeToTileIdsMap, maxTileId)

