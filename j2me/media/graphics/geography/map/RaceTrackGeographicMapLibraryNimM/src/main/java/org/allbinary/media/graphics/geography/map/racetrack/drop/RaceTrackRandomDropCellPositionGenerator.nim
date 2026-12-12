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
import org/allbinary/game/layer/AllBinaryGameLayerManager as AllBinaryGameLayerManagerModule
export AllBinaryGameLayerManagerModule
import org/allbinary/game/rand/MyRandomFactory as MyRandomFactoryModule
export MyRandomFactoryModule
import org/allbinary/layer/AllBinaryLayerManager as AllBinaryLayerManagerModule
export AllBinaryLayerManagerModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMap as BasicGeographicMapModule
export BasicGeographicMapModule
import org/allbinary/media/graphics/geography/map/racetrack/drop/RaceTrackDropCellPositionGenerator as RaceTrackDropCellPositionGeneratorModule
export RaceTrackDropCellPositionGeneratorModule

type
    RaceTrackRandomDropCellPositionGenerator* = ref object of RaceTrackDropCellPositionGenerator
        myRandomFactory*: MyRandomFactory
        cellsPerRowOrColumn*: int32
        totalCells*: int32
        rowArray*: JArray[int32]
        columnArray*: JArray[int32]
        cellWidth*: int32
        cellHeight*: int32

proc newRaceTrackRandomDropCellPositionGenerator*(): RaceTrackRandomDropCellPositionGenerator
proc initRaceTrackRandomDropCellPositionGenerator*(this: RaceTrackRandomDropCellPositionGenerator)
proc getInstance*(t: typedesc[RaceTrackRandomDropCellPositionGenerator]): RaceTrackRandomDropCellPositionGenerator {.discardable.}
method update*(this: RaceTrackRandomDropCellPositionGenerator, allBinaryGameLayerManager: AllBinaryGameLayerManager, geographicMapInterface: BasicGeographicMap)
method drop*(this: RaceTrackRandomDropCellPositionGenerator, allBinaryLayerManager: AllBinaryLayerManager, index: int32)

import org/allbinary/game/layer/pickup/PickedUpLayerInterfaceFactoryInterface as PickedUpLayerInterfaceFactoryInterfaceModule
export PickedUpLayerInterfaceFactoryInterfaceModule
import org/allbinary/game/layer/AllBinaryTiledLayer as AllBinaryTiledLayerModule
export AllBinaryTiledLayerModule
import org/allbinary/game/layer/drop/DropLayerFactory as DropLayerFactoryModule
export DropLayerFactoryModule
import org/allbinary/game/layer/pickup/PickupLayerCircularStaticPool as PickupLayerCircularStaticPoolModule
export PickupLayerCircularStaticPoolModule
import org/allbinary/game/layer/pickup/RaceTrackPickupLayer as RaceTrackPickupLayerModule
export RaceTrackPickupLayerModule
import org/allbinary/graphics/GPoint as GPointModule
export GPointModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule

var RaceTrackRandomDropCellPositionGenerator_SINGLETONValue: RaceTrackRandomDropCellPositionGenerator
var RaceTrackRandomDropCellPositionGenerator_SINGLETONSet = false
var RaceTrackRandomDropCellPositionGenerator_SINGLETONFailed = false
proc SINGLETON*(t: typedesc[RaceTrackRandomDropCellPositionGenerator]): RaceTrackRandomDropCellPositionGenerator =
    if not RaceTrackRandomDropCellPositionGenerator_SINGLETONSet:
        RaceTrackRandomDropCellPositionGenerator_SINGLETONSet = true
        try:
            RaceTrackRandomDropCellPositionGenerator_SINGLETONValue = newRaceTrackRandomDropCellPositionGenerator()
        except JException:
            RaceTrackRandomDropCellPositionGenerator_SINGLETONFailed = true
            raise
    elif RaceTrackRandomDropCellPositionGenerator_SINGLETONFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class RaceTrackRandomDropCellPositionGenerator")
    RaceTrackRandomDropCellPositionGenerator_SINGLETONValue
proc `SINGLETON=`*(t: typedesc[RaceTrackRandomDropCellPositionGenerator], value: RaceTrackRandomDropCellPositionGenerator) =
    RaceTrackRandomDropCellPositionGenerator_SINGLETONSet = true
    RaceTrackRandomDropCellPositionGenerator_SINGLETONValue = value


# Java field initializers run after the base initializer
proc initFieldsRaceTrackRandomDropCellPositionGenerator(this: RaceTrackRandomDropCellPositionGenerator) =
    this.myRandomFactory = MyRandomFactory.getInstance()
    this.cellsPerRowOrColumn = 3
    this.totalCells = this.cellsPerRowOrColumn *% this.cellsPerRowOrColumn
    this.rowArray = newJArrayFromInts[int32]([0, 1, 2, 0, 1, 2, 0, 1, 2])
    this.columnArray = newJArrayFromInts[int32]([0, 0, 0, 1, 1, 1, 2, 2, 2])
    this.cellWidth = 0
    this.cellHeight = 0
    discard

proc getInstance*(t: typedesc[RaceTrackRandomDropCellPositionGenerator]): RaceTrackRandomDropCellPositionGenerator {.discardable.} =
        return RaceTrackRandomDropCellPositionGenerator.SINGLETON

proc initRaceTrackRandomDropCellPositionGenerator*(this: RaceTrackRandomDropCellPositionGenerator) =
        initRaceTrackDropCellPositionGenerator(this)
        this.initFieldsRaceTrackRandomDropCellPositionGenerator()
        discard

proc newRaceTrackRandomDropCellPositionGenerator*(): RaceTrackRandomDropCellPositionGenerator =
    result = jnewNamed(RaceTrackRandomDropCellPositionGenerator(), "org.allbinary.media.graphics.geography.map.racetrack.drop.RaceTrackRandomDropCellPositionGenerator")
    initRaceTrackRandomDropCellPositionGenerator(result)

method update*(this: RaceTrackRandomDropCellPositionGenerator, allBinaryGameLayerManager: AllBinaryGameLayerManager, geographicMapInterface: BasicGeographicMap) =
        jSuperStatement(procCall(RaceTrackDropCellPositionGenerator(this).update(allBinaryGameLayerManager, geographicMapInterface)))
        var tiledLayer: AllBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer()
        this.cellWidth = tiledLayer.getCellWidth() div this.cellsPerRowOrColumn
        this.cellHeight = tiledLayer.getCellHeight() div this.cellsPerRowOrColumn

method drop*(this: RaceTrackRandomDropCellPositionGenerator, allBinaryLayerManager: AllBinaryLayerManager, index: int32) =
        var geographicMapCellPosition: GeographicMapCellPosition = GeographicMapCellPosition(JObject(this.list.get(index)))
        var point: GPoint = geographicMapCellPosition.getPoint()
        var randomCell: int32 = this.myRandomFactory.getAbsoluteNextInt(this.totalCells)
        var row: int32 = this.rowArray[randomCell]
        var column: int32 = this.columnArray[randomCell]
        var x: int32 = point.getX() +% (row *% this.cellWidth)
        var y: int32 = point.getY() +% (column *% this.cellHeight)
        var pickedUpLayerInterfaceFactory: PickedUpLayerInterfaceFactoryInterface = DropLayerFactory.getInstance().getRandomInstance()
        var tiledLayer: AllBinaryTiledLayer = this.raceTrackGeographicMap.getAllBinaryTiledLayer()
        var pickupLayer: RaceTrackPickupLayer = RaceTrackPickupLayer(JObject(PickupLayerCircularStaticPool.getInstance().getInstanceXYZ(pickedUpLayerInterfaceFactory, x, y, tiledLayer.getZP() +% 3)))
        pickupLayer.setTiledLayer(tiledLayer)
        allBinaryLayerManager.append(pickupLayer)

when defined(jStaticCheck):
    proc jStaticCheckRaceTrackRandomDropCellPositionGenerator() {.used.} =
        discard RaceTrackRandomDropCellPositionGenerator.getInstance()
        discard RaceTrackRandomDropCellPositionGenerator.SINGLETON


when defined(jClinits):
    proc jclinitRaceTrackRandomDropCellPositionGenerator*() =
        discard RaceTrackRandomDropCellPositionGenerator.SINGLETON


when declared(newRaceTrackRandomDropCellPositionGeneratorHook0):
    newRaceTrackRandomDropCellPositionGeneratorHook0 = proc (): RaceTrackDropCellPositionGenerator = newRaceTrackRandomDropCellPositionGenerator()

