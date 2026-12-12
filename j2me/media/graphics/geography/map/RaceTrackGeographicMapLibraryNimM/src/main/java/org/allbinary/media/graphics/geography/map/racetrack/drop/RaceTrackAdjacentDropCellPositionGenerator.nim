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
import org/allbinary/game/identification/GroupCommonFactory as GroupCommonFactoryModule
export GroupCommonFactoryModule
import org/allbinary/game/layer/AllBinaryGameLayerManager as AllBinaryGameLayerManagerModule
export AllBinaryGameLayerManagerModule
import org/allbinary/game/layer/geographic/map/LayerCoveringCellPositionsUtil as LayerCoveringCellPositionsUtilModule
export LayerCoveringCellPositionsUtilModule
import org/allbinary/layer/AllBinaryLayerManager as AllBinaryLayerManagerModule
export AllBinaryLayerManagerModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMap as BasicGeographicMapModule
export BasicGeographicMapModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule
import org/allbinary/media/graphics/geography/map/GeographicMapDirectionUtil as GeographicMapDirectionUtilModule
export GeographicMapDirectionUtilModule
import org/allbinary/media/graphics/geography/map/drop/DropCellPositionGeneratorInterface as DropCellPositionGeneratorInterfaceModule
export DropCellPositionGeneratorInterfaceModule
import org/allbinary/util/ABHashtable as ABHashtableModule
export ABHashtableModule
import org/allbinary/media/graphics/geography/map/racetrack/drop/RaceTrackDropCellPositionGenerator as RaceTrackDropCellPositionGeneratorModule
export RaceTrackDropCellPositionGeneratorModule

type
    RaceTrackAdjacentDropCellPositionGenerator* = ref object of RaceTrackDropCellPositionGenerator
        layerCoveringCellPositionsUtil*: LayerCoveringCellPositionsUtil
        groupCommonFactory*: GroupCommonFactory
        surroundingCellPositions*: JArray[GeographicMapCellPosition]
        hashtable*: ABHashtable
        geographicMapDirectionUtil*: GeographicMapDirectionUtil

proc newRaceTrackAdjacentDropCellPositionGenerator*(): RaceTrackAdjacentDropCellPositionGenerator
proc initRaceTrackAdjacentDropCellPositionGenerator*(this: RaceTrackAdjacentDropCellPositionGenerator)
proc getInstance*(t: typedesc[RaceTrackAdjacentDropCellPositionGenerator]): DropCellPositionGeneratorInterface {.discardable.}
method getFirstNonRoadAdjacentCellPosition*(this: RaceTrackAdjacentDropCellPositionGenerator, column: int32, row: int32): GeographicMapCellPosition {.base, discardable.}
method update*(this: RaceTrackAdjacentDropCellPositionGenerator, allBinaryGameLayerManager: AllBinaryGameLayerManager, geographicMapInterface: BasicGeographicMap)
method drop*(this: RaceTrackAdjacentDropCellPositionGenerator, allBinaryLayerManager: AllBinaryLayerManager, index: int32)

import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/direction/Direction as DirectionModule
export DirectionModule
import org/allbinary/direction/DirectionFactory as DirectionFactoryModule
export DirectionFactoryModule
import org/allbinary/game/identification/BasicGroupFactory as BasicGroupFactoryModule
export BasicGroupFactoryModule
import org/allbinary/graphics/GPoint as GPointModule
export GPointModule
import org/allbinary/layer/AllBinaryLayer as AllBinaryLayerModule
export AllBinaryLayerModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMapCellPositionFactory as BasicGeographicMapCellPositionFactoryModule
export BasicGeographicMapCellPositionFactoryModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellType as GeographicMapCellTypeModule
export GeographicMapCellTypeModule
import org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory as SimpleGeographicMapCellPositionFactoryModule
export SimpleGeographicMapCellPositionFactoryModule
import org/allbinary/media/graphics/geography/map/drop/DropCellPositionHistory as DropCellPositionHistoryModule
export DropCellPositionHistoryModule
import org/allbinary/media/graphics/geography/map/racetrack/BaseRaceTrackGeographicMap as BaseRaceTrackGeographicMapModule
export BaseRaceTrackGeographicMapModule
import org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMapCellType as RaceTrackGeographicMapCellTypeModule
export RaceTrackGeographicMapCellTypeModule
import org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMapCellTypeFactory as RaceTrackGeographicMapCellTypeFactoryModule
export RaceTrackGeographicMapCellTypeFactoryModule
import org/allbinary/media/graphics/geography/map/racetrack/drop/RaceTrackAdjacentDropLayerFactory as RaceTrackAdjacentDropLayerFactoryModule
export RaceTrackAdjacentDropLayerFactoryModule

var RaceTrackAdjacentDropCellPositionGenerator_SINGLETONValue: RaceTrackAdjacentDropCellPositionGenerator
var RaceTrackAdjacentDropCellPositionGenerator_SINGLETONSet = false
var RaceTrackAdjacentDropCellPositionGenerator_SINGLETONFailed = false
proc SINGLETON*(t: typedesc[RaceTrackAdjacentDropCellPositionGenerator]): RaceTrackAdjacentDropCellPositionGenerator =
    if not RaceTrackAdjacentDropCellPositionGenerator_SINGLETONSet:
        RaceTrackAdjacentDropCellPositionGenerator_SINGLETONSet = true
        try:
            RaceTrackAdjacentDropCellPositionGenerator_SINGLETONValue = newRaceTrackAdjacentDropCellPositionGenerator()
        except JException:
            RaceTrackAdjacentDropCellPositionGenerator_SINGLETONFailed = true
            raise
    elif RaceTrackAdjacentDropCellPositionGenerator_SINGLETONFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class RaceTrackAdjacentDropCellPositionGenerator")
    RaceTrackAdjacentDropCellPositionGenerator_SINGLETONValue
proc `SINGLETON=`*(t: typedesc[RaceTrackAdjacentDropCellPositionGenerator], value: RaceTrackAdjacentDropCellPositionGenerator) =
    RaceTrackAdjacentDropCellPositionGenerator_SINGLETONSet = true
    RaceTrackAdjacentDropCellPositionGenerator_SINGLETONValue = value


# Java field initializers run after the base initializer
proc initFieldsRaceTrackAdjacentDropCellPositionGenerator(this: RaceTrackAdjacentDropCellPositionGenerator) =
    this.layerCoveringCellPositionsUtil = LayerCoveringCellPositionsUtil.getInstance()
    this.groupCommonFactory = GroupCommonFactory.getInstance()
    this.surroundingCellPositions = newJArray[GeographicMapCellPosition](4, default(GeographicMapCellPosition))
    this.hashtable = StdUtil.getInstance().createHashtable()
    this.geographicMapDirectionUtil = GeographicMapDirectionUtil.getInstance()
    discard

proc getInstance*(t: typedesc[RaceTrackAdjacentDropCellPositionGenerator]): DropCellPositionGeneratorInterface {.discardable.} =
        return RaceTrackAdjacentDropCellPositionGenerator.SINGLETON

proc initRaceTrackAdjacentDropCellPositionGenerator*(this: RaceTrackAdjacentDropCellPositionGenerator) =
        initRaceTrackDropCellPositionGenerator(this)
        this.initFieldsRaceTrackAdjacentDropCellPositionGenerator()
        discard

proc newRaceTrackAdjacentDropCellPositionGenerator*(): RaceTrackAdjacentDropCellPositionGenerator =
    result = jnewNamed(RaceTrackAdjacentDropCellPositionGenerator(), "org.allbinary.media.graphics.geography.map.racetrack.drop.RaceTrackAdjacentDropCellPositionGenerator")
    initRaceTrackAdjacentDropCellPositionGenerator(result)

method getFirstNonRoadAdjacentCellPosition*(this: RaceTrackAdjacentDropCellPositionGenerator, column: int32, row: int32): GeographicMapCellPosition {.base, discardable.} =
        var nonRoadGeographicMapCellPosition: GeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
        let geographicMapCellPositionFactory: BasicGeographicMapCellPositionFactory = this.raceTrackGeographicMap.getGeographicMapCellPositionFactory()
        this.surroundingCellPositions[0] = geographicMapCellPositionFactory.getAt(column, row -% 1)
        this.surroundingCellPositions[1] = geographicMapCellPositionFactory.getAt(column, row +% 1)
        this.surroundingCellPositions[2] = geographicMapCellPositionFactory.getAt(column -% 1, row)
        this.surroundingCellPositions[3] = geographicMapCellPositionFactory.getAt(column +% 1, row)
        let baseRaceTrackGeographicMap: BaseRaceTrackGeographicMap = BaseRaceTrackGeographicMap(JObject(this.raceTrackGeographicMap))
        let raceTrackGeographicMapCellTypeFactory: RaceTrackGeographicMapCellTypeFactory = RaceTrackGeographicMapCellTypeFactory(JObject(baseRaceTrackGeographicMap.getGeographicMapCellTypeFactory()))
        var geographicMapCellPosition: GeographicMapCellPosition = nil
        var raceTrackGeographicMapCellType: RaceTrackGeographicMapCellType = nil
        block:
            var index: int32 = this.surroundingCellPositions.length
            while jPreDecrement(index) >= 0:
                geographicMapCellPosition = this.surroundingCellPositions[index]
                raceTrackGeographicMapCellType = RaceTrackGeographicMapCellType(JObject(this.raceTrackGeographicMap.getCellTypeAt(geographicMapCellPosition)))
                if (not raceTrackGeographicMapCellTypeFactory.isPath(raceTrackGeographicMapCellType)):
                    nonRoadGeographicMapCellPosition = geographicMapCellPosition
                    break
        return nonRoadGeographicMapCellPosition

method update*(this: RaceTrackAdjacentDropCellPositionGenerator, allBinaryGameLayerManager: AllBinaryGameLayerManager, geographicMapInterface: BasicGeographicMap) =
        this.hashtable.put(AllBinaryGameLayerManager.ID, allBinaryGameLayerManager)
        jSuperStatement(procCall(RaceTrackDropCellPositionGenerator(this).update(allBinaryGameLayerManager, geographicMapInterface)))

method drop*(this: RaceTrackAdjacentDropCellPositionGenerator, allBinaryLayerManager: AllBinaryLayerManager, index: int32) =
        let geographicMapCellPosition: GeographicMapCellPosition = GeographicMapCellPosition(JObject(this.list.get(index)))
        let randomGeographicMapCellPosition: GeographicMapCellPosition = this.getFirstNonRoadAdjacentCellPosition(geographicMapCellPosition.getColumn(), geographicMapCellPosition.getRow())
        if (jIsNil(randomGeographicMapCellPosition)):
            return
        let dropCellPositionHistory: DropCellPositionHistory = DropCellPositionHistory.getInstance()
        if (not dropCellPositionHistory.isCellPositionWithDrop(geographicMapCellPosition)):
            let direction: Direction = this.geographicMapDirectionUtil.getDirectionFromCellPositionToAdjacentCellPosition(randomGeographicMapCellPosition, geographicMapCellPosition)
            let objectCanBeNull: JObject = JObject(JObject(this.hashtable.get(this.groupCommonFactory.ID)))
            if (not jIsNil(objectCanBeNull)):
                discard
            else:
                this.hashtable.put(this.groupCommonFactory.ID, BasicGroupFactory.getInstance().NONE_ARRAY)
            this.hashtable.put(DirectionFactory.getInstance().NAME, direction)
            let point: GPoint = randomGeographicMapCellPosition.getPoint()
            let x: int32 = point.getX()
            let y: int32 = point.getY()
            let z: int32 = point.getZ()
            let layerInterface: AllBinaryLayer = RaceTrackAdjacentDropLayerFactory.getInstance().getRandomInstance().getNextInstance(this.hashtable, x, y, z)
            let baseRaceTrackGeographicMap: BaseRaceTrackGeographicMap = BaseRaceTrackGeographicMap(JObject(this.raceTrackGeographicMap))
            let list: BasicArrayList = this.layerCoveringCellPositionsUtil.getAll(baseRaceTrackGeographicMap, randomGeographicMapCellPosition, layerInterface, newBasicArrayListD())
            if dropCellPositionHistory.anyCellPositionWithDrop(list):
                return
            var geographicMapCellType: GeographicMapCellType = nil
            block:
                var index2: int32 = list.size()
                while jPreDecrement(index2) >= 0:
                    geographicMapCellType = this.raceTrackGeographicMap.getCellTypeAt(GeographicMapCellPosition(JObject(list.get(index2))))
                    if this.raceTrackGeographicMapCellTypeFactory.isPath(geographicMapCellType):
                        return
            dropCellPositionHistory.addAll(list, layerInterface)
            allBinaryLayerManager.append(layerInterface)

when defined(jStaticCheck):
    proc jStaticCheckRaceTrackAdjacentDropCellPositionGenerator() {.used.} =
        discard RaceTrackAdjacentDropCellPositionGenerator.getInstance()
        discard RaceTrackAdjacentDropCellPositionGenerator.SINGLETON


when defined(jClinits):
    proc jclinitRaceTrackAdjacentDropCellPositionGenerator*() =
        discard RaceTrackAdjacentDropCellPositionGenerator.SINGLETON


when declared(newRaceTrackAdjacentDropCellPositionGeneratorHook0):
    newRaceTrackAdjacentDropCellPositionGeneratorHook0 = proc (): RaceTrackDropCellPositionGenerator = newRaceTrackAdjacentDropCellPositionGenerator()

