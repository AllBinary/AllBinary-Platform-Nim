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
# package org.allbinary.media.graphics.geography.map.racetrack

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Integer as IntegerModule
export IntegerModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/game/layer/AllBinaryTiledLayer as AllBinaryTiledLayerModule
export AllBinaryTiledLayerModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMap as BasicGeographicMapModule
export BasicGeographicMapModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPositionBaseFactory as GeographicMapCellPositionBaseFactoryModule
export GeographicMapCellPositionBaseFactoryModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPositionFactoryInterface as GeographicMapCellPositionFactoryInterfaceModule
export GeographicMapCellPositionFactoryInterfaceModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellTypeFactory as GeographicMapCellTypeFactoryModule
export GeographicMapCellTypeFactoryModule
import org/allbinary/graphics/color/BasicColor as BasicColorModule
export BasicColorModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellType as GeographicMapCellTypeModule
export GeographicMapCellTypeModule
import org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMapInterface as RaceTrackGeographicMapInterfaceModule
export RaceTrackGeographicMapInterfaceModule
import org/allbinary/media/graphics/geography/map/racetrack/RaceTrackInfo as RaceTrackInfoModule
export RaceTrackInfoModule
import org/allbinary/media/graphics/geography/map/racetrack/RaceTrackData as RaceTrackDataModule
export RaceTrackDataModule

type
    BaseRaceTrackGeographicMap* = ref object of BasicGeographicMap
        logUtil*: LogUtil
        raceTrackInfo*: RaceTrackInfo
        raceTrackData*: RaceTrackData
        miniGeographicMap*: BasicGeographicMap

converter jAsRaceTrackGeographicMapInterface*(value: BaseRaceTrackGeographicMap): RaceTrackGeographicMapInterface = cast[RaceTrackGeographicMapInterface](value)
converter jAsGeographicMapInterface*(value: BaseRaceTrackGeographicMap): GeographicMapInterface = cast[GeographicMapInterface](value)
proc newBaseRaceTrackGeographicMap*(raceTrackInfo: RaceTrackInfo, raceTrackData: RaceTrackData, tiledLayer: AllBinaryTiledLayer, miniGeographicMap: BasicGeographicMap, geographicMapCellPositionFactoryInterface: GeographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory: GeographicMapCellPositionBaseFactory, geographicMapCellTypeFactory: GeographicMapCellTypeFactory): BaseRaceTrackGeographicMap
proc initBaseRaceTrackGeographicMap*(this: BaseRaceTrackGeographicMap, raceTrackInfo: RaceTrackInfo, raceTrackData: RaceTrackData, tiledLayer: AllBinaryTiledLayer, miniGeographicMap: BasicGeographicMap, geographicMapCellPositionFactoryInterface: GeographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory: GeographicMapCellPositionBaseFactory, geographicMapCellTypeFactory: GeographicMapCellTypeFactory)
method getRaceTrackInfo*(this: BaseRaceTrackGeographicMap): RaceTrackInfo {.discardable.}
method setRaceTrackInfo*(this: BaseRaceTrackGeographicMap, aRaceTrackInfo: RaceTrackInfo)
method setMiniBasicGeographicMap*(this: BaseRaceTrackGeographicMap, miniBasicGeographicMap: BasicGeographicMap) {.base.}
method getMiniBasicGeographicMap*(this: BaseRaceTrackGeographicMap): BasicGeographicMap {.base, discardable.}
method getRaceTrackData*(this: BaseRaceTrackGeographicMap): RaceTrackData {.discardable.}
method setRaceTrackData*(this: BaseRaceTrackGeographicMap, raceTrackData: RaceTrackData)
method getId*(this: BaseRaceTrackGeographicMap): int32 {.discardable.}
method getName*(this: BaseRaceTrackGeographicMap): string {.discardable.}
method reset*(this: BaseRaceTrackGeographicMap)
method getAllBinaryTiledLayer*(this: BaseRaceTrackGeographicMap): AllBinaryTiledLayer {.discardable.}
method getCellTypeFromMapCellTypeInt*(this: BaseRaceTrackGeographicMap, cellTypeId: int32): int32 {.discardable.}
method getCellTypeAt*(this: BaseRaceTrackGeographicMap, cellPosition: GeographicMapCellPosition): GeographicMapCellType {.discardable.}
method getForegroundBasicColor*(this: BaseRaceTrackGeographicMap): BasicColor {.discardable.}
method getBackgroundBasicColor*(this: BaseRaceTrackGeographicMap): BasicColor {.discardable.}

import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule


# Java field initializers run after the base initializer
proc initFieldsBaseRaceTrackGeographicMap(this: BaseRaceTrackGeographicMap) =
    this.logUtil = LogUtil.getInstance()
    
    
    
    discard

proc initBaseRaceTrackGeographicMap*(this: BaseRaceTrackGeographicMap, raceTrackInfo: RaceTrackInfo, raceTrackData: RaceTrackData, tiledLayer: AllBinaryTiledLayer, miniGeographicMap: BasicGeographicMap, geographicMapCellPositionFactoryInterface: GeographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory: GeographicMapCellPositionBaseFactory, geographicMapCellTypeFactory: GeographicMapCellTypeFactory) =
        initBasicGeographicMap(this, raceTrackInfo.getId(), raceTrackInfo.getName(), raceTrackData.getCellTypeIdToGeographicMapCellTypeArray(), tiledLayer, raceTrackInfo.getForegroundBasicColor(), raceTrackInfo.getBackgroundBasicColor(), geographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory, geographicMapCellTypeFactory)
        this.initFieldsBaseRaceTrackGeographicMap()
        this.raceTrackInfo = raceTrackInfo
        this.raceTrackData = raceTrackData
        this.miniGeographicMap = miniGeographicMap
        var miniTiledLayer: AllBinaryTiledLayer = this.miniGeographicMap.getAllBinaryTiledLayer()
        if miniTiledLayer.getColumns() != this.getGeographicMapCellPositionFactory().getColumns():
            let error: string = newStringMaker().append("RaceTrackMap has incorrect Mini Map columns: ").appendint(miniTiledLayer.getColumns()).append(" != ").appendint(this.getGeographicMapCellPositionFactory().getColumns()).toString()
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            this.logUtil.putF(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR)
            raise newJException("Exception", error)
        if miniTiledLayer.getRows() != this.getGeographicMapCellPositionFactory().getRows():
            var error: string = "RaceTrackMap has incorrect Mini Map rows"
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            this.logUtil.putF(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR)
            raise newJException("Exception", error)

proc newBaseRaceTrackGeographicMap*(raceTrackInfo: RaceTrackInfo, raceTrackData: RaceTrackData, tiledLayer: AllBinaryTiledLayer, miniGeographicMap: BasicGeographicMap, geographicMapCellPositionFactoryInterface: GeographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory: GeographicMapCellPositionBaseFactory, geographicMapCellTypeFactory: GeographicMapCellTypeFactory): BaseRaceTrackGeographicMap =
    result = jnewNamed(BaseRaceTrackGeographicMap(), "org.allbinary.media.graphics.geography.map.racetrack.BaseRaceTrackGeographicMap")
    initBaseRaceTrackGeographicMap(result, raceTrackInfo, raceTrackData, tiledLayer, miniGeographicMap, geographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory, geographicMapCellTypeFactory)

method getRaceTrackInfo*(this: BaseRaceTrackGeographicMap): RaceTrackInfo {.discardable.} =
        return this.raceTrackInfo

method setRaceTrackInfo*(this: BaseRaceTrackGeographicMap, aRaceTrackInfo: RaceTrackInfo) =
        this.raceTrackInfo = aRaceTrackInfo

method setMiniBasicGeographicMap*(this: BaseRaceTrackGeographicMap, miniBasicGeographicMap: BasicGeographicMap) {.base.} =
        this.miniGeographicMap = miniBasicGeographicMap

method getMiniBasicGeographicMap*(this: BaseRaceTrackGeographicMap): BasicGeographicMap {.base, discardable.} =
        return this.miniGeographicMap

method getRaceTrackData*(this: BaseRaceTrackGeographicMap): RaceTrackData {.discardable.} =
        return this.raceTrackData

method setRaceTrackData*(this: BaseRaceTrackGeographicMap, raceTrackData: RaceTrackData) =
        this.raceTrackData = raceTrackData

method getId*(this: BaseRaceTrackGeographicMap): int32 {.discardable.} =
        return procCall(BasicGeographicMap(this).getId())

method getName*(this: BaseRaceTrackGeographicMap): string {.discardable.} =
        return procCall(BasicGeographicMap(this).getName())

method reset*(this: BaseRaceTrackGeographicMap) =
        jSuperStatement(procCall(BasicGeographicMap(this).reset()))

method getAllBinaryTiledLayer*(this: BaseRaceTrackGeographicMap): AllBinaryTiledLayer {.discardable.} =
        return procCall(BasicGeographicMap(this).getAllBinaryTiledLayer())

method getCellTypeFromMapCellTypeInt*(this: BaseRaceTrackGeographicMap, cellTypeId: int32): int32 {.discardable.} =
        return procCall(BasicGeographicMap(this).getCellTypeFromMapCellTypeInt(cellTypeId))

method getCellTypeAt*(this: BaseRaceTrackGeographicMap, cellPosition: GeographicMapCellPosition): GeographicMapCellType {.discardable.} =
        return procCall(BasicGeographicMap(this).getCellTypeAt(cellPosition))

method getForegroundBasicColor*(this: BaseRaceTrackGeographicMap): BasicColor {.discardable.} =
        return procCall(BasicGeographicMap(this).getForegroundBasicColor())

method getBackgroundBasicColor*(this: BaseRaceTrackGeographicMap): BasicColor {.discardable.} =
        return procCall(BasicGeographicMap(this).getBackgroundBasicColor())

when declared(newBaseRaceTrackGeographicMapHook7):
    newBaseRaceTrackGeographicMapHook7 = proc (raceTrackInfo: RaceTrackInfo, raceTrackData: RaceTrackData, tiledLayer: AllBinaryTiledLayer, miniGeographicMap: BasicGeographicMap, geographicMapCellPositionFactoryInterface: GeographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory: GeographicMapCellPositionBaseFactory, geographicMapCellTypeFactory: GeographicMapCellTypeFactory): BasicGeographicMap = newBaseRaceTrackGeographicMap(raceTrackInfo, raceTrackData, tiledLayer, miniGeographicMap, geographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory, geographicMapCellTypeFactory)

