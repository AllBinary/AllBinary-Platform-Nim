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
# package org.allbinary.media.graphics.geography.map.platform

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/Enumeration as EnumerationModule
export EnumerationModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellType as GeographicMapCellTypeModule
export GeographicMapCellTypeModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellTypeFactory as GeographicMapCellTypeFactoryModule
export GeographicMapCellTypeFactoryModule
import org/allbinary/util/ABHashtable as ABHashtableModule
export ABHashtableModule
import org/allbinary/util/EnumerationUtil as EnumerationUtilModule
export EnumerationUtilModule
import org/allbinary/media/graphics/geography/map/platform/BasicPlatormGeographicMapCellType as BasicPlatormGeographicMapCellTypeModule
export BasicPlatormGeographicMapCellTypeModule

type
    BasicPlatormGeographicMapCellTypeFactory* = ref object of GeographicMapCellTypeFactory
        enumerationUtil*: EnumerationUtil
        BLOCK_CELL_TYPE*: BasicPlatormGeographicMapCellType
        JUMP_THRU_CELL_TYPE*: BasicPlatormGeographicMapCellType
        LADDER_CELL_TYPE*: BasicPlatormGeographicMapCellType
        maxTileId*: int32

proc newBasicPlatormGeographicMapCellTypeFactory*(tileTypeToTileIdsMap: ABHashtable, maxTileId: int32): BasicPlatormGeographicMapCellTypeFactory
proc initBasicPlatormGeographicMapCellTypeFactory*(this: BasicPlatormGeographicMapCellTypeFactory, tileTypeToTileIdsMap: ABHashtable, maxTileId: int32)
method getStartType*(this: BasicPlatormGeographicMapCellTypeFactory): int32 {.discardable.}
method getEndType*(this: BasicPlatormGeographicMapCellTypeFactory): int32 {.discardable.}
method getEmptyType*(this: BasicPlatormGeographicMapCellTypeFactory): int32 {.discardable.}
method isPath*(this: BasicPlatormGeographicMapCellTypeFactory, cellType: GeographicMapCellType): bool {.discardable.}

import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule


# Java field initializers run after the base initializer
proc initFieldsBasicPlatormGeographicMapCellTypeFactory(this: BasicPlatormGeographicMapCellTypeFactory) =
    this.enumerationUtil = EnumerationUtil.getInstance()
    
    
    
    
    discard

proc initBasicPlatormGeographicMapCellTypeFactory*(this: BasicPlatormGeographicMapCellTypeFactory, tileTypeToTileIdsMap: ABHashtable, maxTileId: int32) =
        initGeographicMapCellTypeFactory(this)
        this.initFieldsBasicPlatormGeographicMapCellTypeFactory()
        let commonStrings: CommonStrings = CommonStrings.getInstance()
        this.logUtil.putF(commonStrings.START, this, commonStrings.INIT)
        this.maxTileId = maxTileId
        discard newGeographicMapCellType(0, 0)
        var BLOCK_CELL_TYPE: BasicPlatormGeographicMapCellType = BasicPlatormGeographicMapCellType.createType(1)
        var JUMP_THRU_CELL_TYPE: BasicPlatormGeographicMapCellType = BLOCK_CELL_TYPE
        var LADDER_CELL_TYPE: BasicPlatormGeographicMapCellType = BLOCK_CELL_TYPE
        let PLATFORM: string = "Platform"
        let JUMP_TRHU: string = "JumpThru"
        let LADDER: string = "Ladder"
        let enumeration: Enumeration = tileTypeToTileIdsMap.keys()
        var idsWithTypeList: BasicArrayList = nil
        var key: string = ""
        var basicPlatormGeographicMapCellType: BasicPlatormGeographicMapCellType = nil
        while this.enumerationUtil.hasMoreElements(enumeration):
            key = jCastString(this.enumerationUtil.nextElement(enumeration))
            this.logUtil.putF(key, this, commonStrings.INIT)
            idsWithTypeList = BasicArrayList(JObject(tileTypeToTileIdsMap.get(key)))
            basicPlatormGeographicMapCellType = newBasicPlatormGeographicMapCellType(idsWithTypeList)
            if (key == PLATFORM):
                BLOCK_CELL_TYPE = basicPlatormGeographicMapCellType
            if (key == JUMP_TRHU):
                JUMP_THRU_CELL_TYPE = basicPlatormGeographicMapCellType
            if (key == LADDER):
                LADDER_CELL_TYPE = basicPlatormGeographicMapCellType
        this.BLOCK_CELL_TYPE = BLOCK_CELL_TYPE
        this.JUMP_THRU_CELL_TYPE = JUMP_THRU_CELL_TYPE
        this.LADDER_CELL_TYPE = LADDER_CELL_TYPE
        discard newGeographicMapCellType(this.maxTileId -% 1, 0)
        discard newGeographicMapCellType(this.maxTileId -% 2, 0)

proc newBasicPlatormGeographicMapCellTypeFactory*(tileTypeToTileIdsMap: ABHashtable, maxTileId: int32): BasicPlatormGeographicMapCellTypeFactory =
    result = jnewNamed(BasicPlatormGeographicMapCellTypeFactory(), "org.allbinary.media.graphics.geography.map.platform.BasicPlatormGeographicMapCellTypeFactory")
    initBasicPlatormGeographicMapCellTypeFactory(result, tileTypeToTileIdsMap, maxTileId)

method getStartType*(this: BasicPlatormGeographicMapCellTypeFactory): int32 {.discardable.} =
        return this.maxTileId -% 1

method getEndType*(this: BasicPlatormGeographicMapCellTypeFactory): int32 {.discardable.} =
        return this.maxTileId -% 2

method getEmptyType*(this: BasicPlatormGeographicMapCellTypeFactory): int32 {.discardable.} =
        return 0

method isPath*(this: BasicPlatormGeographicMapCellTypeFactory, cellType: GeographicMapCellType): bool {.discardable.} =
        if cellType.getType() == 0:
            return true
        return false

when declared(newBasicPlatormGeographicMapCellTypeFactoryHook2):
    newBasicPlatormGeographicMapCellTypeFactoryHook2 = proc (tileTypeToTileIdsMap: ABHashtable, maxTileId: int32): GeographicMapCellTypeFactory = newBasicPlatormGeographicMapCellTypeFactory(tileTypeToTileIdsMap, maxTileId)

