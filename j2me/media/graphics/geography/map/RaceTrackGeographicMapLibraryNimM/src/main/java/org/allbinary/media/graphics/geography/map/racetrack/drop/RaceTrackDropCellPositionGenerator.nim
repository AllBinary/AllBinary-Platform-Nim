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
# package org.allbinary.media.graphics.geography.map.racetrack.drop

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/util/BasicArrayListUtil as BasicArrayListUtilModule
export BasicArrayListUtilModule
import org/allbinary/game/layer/AllBinaryGameLayerManager as AllBinaryGameLayerManagerModule
export AllBinaryGameLayerManagerModule
import org/allbinary/layer/AllBinaryLayerManager as AllBinaryLayerManagerModule
export AllBinaryLayerManagerModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMap as BasicGeographicMapModule
export BasicGeographicMapModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellTypeFactory as GeographicMapCellTypeFactoryModule
export GeographicMapCellTypeFactoryModule
import org/allbinary/media/graphics/geography/map/drop/BaseDropCellPositionGenerator as BaseDropCellPositionGeneratorModule
export BaseDropCellPositionGeneratorModule
import org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMapInterface as RaceTrackGeographicMapInterfaceModule
export RaceTrackGeographicMapInterfaceModule
import org/allbinary/time/TimeDelayHelper as TimeDelayHelperModule
export TimeDelayHelperModule

type
    RaceTrackDropCellPositionGenerator* = ref object of BaseDropCellPositionGenerator
        list*: BasicArrayList
        timeDelayHelper*: TimeDelayHelper
        STRAIGHTAWAY*: int32
        raceTrackGeographicMap*: RaceTrackGeographicMapInterface
        raceTrackGeographicMapCellTypeFactory*: GeographicMapCellTypeFactory
        basicArrayListUtil*: BasicArrayListUtil

proc newRaceTrackDropCellPositionGenerator*(): RaceTrackDropCellPositionGenerator
proc initRaceTrackDropCellPositionGenerator*(this: RaceTrackDropCellPositionGenerator)
method init*(this: RaceTrackDropCellPositionGenerator) {.base.}
method isDropAllowedAt*(this: RaceTrackDropCellPositionGenerator, geographicMapCellPosition: GeographicMapCellPosition): bool {.discardable.}
method update*(this: RaceTrackDropCellPositionGenerator, allBinaryGameLayerManager: AllBinaryGameLayerManager, geographicMapInterface: BasicGeographicMap)
method processTick*(this: RaceTrackDropCellPositionGenerator, allBinaryLayerManager: AllBinaryLayerManager)
method drop*(this: RaceTrackDropCellPositionGenerator, allBinaryLayerManager: AllBinaryLayerManager, index: int32) {.base.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellHistory as GeographicMapCellHistoryModule
export GeographicMapCellHistoryModule
import org/allbinary/media/graphics/geography/map/racetrack/BaseRaceTrackGeographicMap as BaseRaceTrackGeographicMapModule
export BaseRaceTrackGeographicMapModule
import org/allbinary/media/graphics/geography/map/racetrack/NullRaceTrackGeographicMap as NullRaceTrackGeographicMapModule
export NullRaceTrackGeographicMapModule
import org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMapCellType as RaceTrackGeographicMapCellTypeModule
export RaceTrackGeographicMapCellTypeModule
import org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMapCellTypeFactory as RaceTrackGeographicMapCellTypeFactoryModule
export RaceTrackGeographicMapCellTypeFactoryModule
import org/allbinary/media/graphics/geography/map/racetrack/RaceTrackRoadsGeographicMapCellHistoryFactory as RaceTrackRoadsGeographicMapCellHistoryFactoryModule
export RaceTrackRoadsGeographicMapCellHistoryFactoryModule
import org/allbinary/time/GameTickTimeDelayHelperFactory as GameTickTimeDelayHelperFactoryModule
export GameTickTimeDelayHelperFactoryModule


# Java field initializers run after the base initializer
proc initFieldsRaceTrackDropCellPositionGenerator(this: RaceTrackDropCellPositionGenerator) =
    this.list = newBasicArrayListD()
    
    this.STRAIGHTAWAY = 4
    this.raceTrackGeographicMap = NullRaceTrackGeographicMap.NULL_RACE_TRACK_GEOGRAPHIC_MAPStatic
    this.raceTrackGeographicMapCellTypeFactory = GeographicMapCellTypeFactory.getInstance()
    this.basicArrayListUtil = BasicArrayListUtil.getInstance()
    discard

proc initRaceTrackDropCellPositionGenerator*(this: RaceTrackDropCellPositionGenerator) =
        initBaseDropCellPositionGenerator(this)
        this.initFieldsRaceTrackDropCellPositionGenerator()
        this.timeDelayHelper = newTimeDelayHelper(10000)

proc newRaceTrackDropCellPositionGenerator*(): RaceTrackDropCellPositionGenerator =
    result = jnewNamed(RaceTrackDropCellPositionGenerator(), "org.allbinary.media.graphics.geography.map.racetrack.drop.RaceTrackDropCellPositionGenerator")
    initRaceTrackDropCellPositionGenerator(result)

method init*(this: RaceTrackDropCellPositionGenerator) {.base.} =
        this.list.clear()

method isDropAllowedAt*(this: RaceTrackDropCellPositionGenerator, geographicMapCellPosition: GeographicMapCellPosition): bool {.discardable.} =
        let raceTrackGeographicMapCellType: RaceTrackGeographicMapCellType = RaceTrackGeographicMapCellType(JObject(this.raceTrackGeographicMap.getCellTypeAt(geographicMapCellPosition)))
        let raceTrackGeographicMapCellTypeFactory: RaceTrackGeographicMapCellTypeFactory = RaceTrackGeographicMapCellTypeFactory(JObject(this.raceTrackGeographicMapCellTypeFactory))
        if (jSame(raceTrackGeographicMapCellType, raceTrackGeographicMapCellTypeFactory.HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE)) or (jSame(raceTrackGeographicMapCellType, raceTrackGeographicMapCellTypeFactory.VERTICAL_STRAIGHT_ROAD_CELL_TYPE)):
            return true
        return false

method update*(this: RaceTrackDropCellPositionGenerator, allBinaryGameLayerManager: AllBinaryGameLayerManager, geographicMapInterface: BasicGeographicMap) =
        this.init()
        let baseRaceTrackGeographicMap: BaseRaceTrackGeographicMap = BaseRaceTrackGeographicMap(JObject(geographicMapInterface))
        this.raceTrackGeographicMap = baseRaceTrackGeographicMap
        this.raceTrackGeographicMapCellTypeFactory = RaceTrackGeographicMapCellTypeFactory(JObject(baseRaceTrackGeographicMap.getGeographicMapCellTypeFactory()))
        let roadGeographicMapCellHistory: GeographicMapCellHistory = RaceTrackRoadsGeographicMapCellHistoryFactory.getInstance()
        let trackedList: BasicArrayList = roadGeographicMapCellHistory.getTracked()
        var geographicMapCellPosition: GeographicMapCellPosition = nil
        let lastIndex: int32 = trackedList.size() -% 1
        var total: int32 = 0
        var ahead: int32 = 0
        block:
            var index: int32 = lastIndex
            while index > 0:
                defer: index = index -% 1
                geographicMapCellPosition = GeographicMapCellPosition(JObject(trackedList.get(index)))
                total = 0
                ahead = index
                while this.isDropAllowedAt(GeographicMapCellPosition(JObject(trackedList.get(ahead)))):
                    total = total +% 1
                    if total > this.STRAIGHTAWAY:
                        this.list.add(geographicMapCellPosition)
                        break
                    ahead = ahead +% 1
                    if ahead > lastIndex:
                        break
        var size: int32 = this.list.size()
        block:
            var index: int32 = size -% 1
            while index >= 0:
                defer: index = index -% 1
                this.drop(allBinaryGameLayerManager, index)

method processTick*(this: RaceTrackDropCellPositionGenerator, allBinaryLayerManager: AllBinaryLayerManager) =
        if this.timeDelayHelper.isTime(GameTickTimeDelayHelperFactory.getInstance().startTime):
            var index: int32 = this.basicArrayListUtil.getRandomIndex(this.list)
            this.drop(allBinaryLayerManager, index)

method drop*(this: RaceTrackDropCellPositionGenerator, allBinaryLayerManager: AllBinaryLayerManager, index: int32) {.base.} =
        raise newJException("Exception", CommonStrings.getInstance().NOT_IMPLEMENTED)

when declared(newRaceTrackDropCellPositionGeneratorHook0):
    newRaceTrackDropCellPositionGeneratorHook0 = proc (): BaseDropCellPositionGenerator = newRaceTrackDropCellPositionGenerator()

