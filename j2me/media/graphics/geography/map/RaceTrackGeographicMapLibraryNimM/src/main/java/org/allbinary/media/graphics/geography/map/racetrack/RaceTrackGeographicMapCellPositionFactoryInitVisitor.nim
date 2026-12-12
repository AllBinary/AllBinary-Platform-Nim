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
import org/allbinary/game/layer/AllBinaryTiledLayer as AllBinaryTiledLayerModule
export AllBinaryTiledLayerModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMap as BasicGeographicMapModule
export BasicGeographicMapModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule
import org/allbinary/media/graphics/geography/pathfinding/PathFindingInfo as PathFindingInfoModule
export PathFindingInfoModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPositionFactoryInitVisitorInterface as GeographicMapCellPositionFactoryInitVisitorInterfaceModule
export GeographicMapCellPositionFactoryInitVisitorInterfaceModule
import org/allbinary/media/graphics/geography/map/racetrack/BasePathFindingInfoFactory as BasePathFindingInfoFactoryModule
export BasePathFindingInfoFactoryModule
import org/allbinary/media/graphics/geography/map/racetrack/BasePathFindingInfoFactory as BasePathFindingInfoFactoryModule

type
    RaceTrackGeographicMapCellPositionFactoryInitVisitor* = ref object of GeographicMapCellPositionFactoryInitVisitorInterface
        jouter*: BasePathFindingInfoFactory
        startLineId*: int32
        finishLineId*: int32
        pathFindingInfoFactory*: BasePathFindingInfoFactory
        geographicMapInterface*: BasicGeographicMap
        pathFindingInfo*: PathFindingInfo
        mapArray*: JArray[JArray[int32]]

proc newRaceTrackGeographicMapCellPositionFactoryInitVisitor*(jouter: BasePathFindingInfoFactory, pathFindingInfoFactory: BasePathFindingInfoFactory, geographicMapInterface: BasicGeographicMap, pathFindingInfo: PathFindingInfo, mapArray: JArray[JArray[int32]]): RaceTrackGeographicMapCellPositionFactoryInitVisitor
proc initRaceTrackGeographicMapCellPositionFactoryInitVisitor*(this: RaceTrackGeographicMapCellPositionFactoryInitVisitor, jouter: BasePathFindingInfoFactory, pathFindingInfoFactory: BasePathFindingInfoFactory, geographicMapInterface: BasicGeographicMap, pathFindingInfo: PathFindingInfo, mapArray: JArray[JArray[int32]])
method visit*(this: RaceTrackGeographicMapCellPositionFactoryInitVisitor, tiledLayer: AllBinaryTiledLayer, cellPosition: GeographicMapCellPosition)

import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellTypeFactory as GeographicMapCellTypeFactoryModule
export GeographicMapCellTypeFactoryModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/allbinary/media/graphics/geography/map/racetrack/BasePathFindingInfoFactory as BasePathFindingInfoFactoryOuterModule
import org/allbinary/media/graphics/geography/map/racetrack/RaceTrackRoadsGeographicMapCellHistoryFactory as RaceTrackRoadsGeographicMapCellHistoryFactoryModule
export RaceTrackRoadsGeographicMapCellHistoryFactoryModule


# Java field initializers run after the base initializer
proc initFieldsRaceTrackGeographicMapCellPositionFactoryInitVisitor(this: RaceTrackGeographicMapCellPositionFactoryInitVisitor) =
    
    
    
    
    
    
    discard

proc initRaceTrackGeographicMapCellPositionFactoryInitVisitor*(this: RaceTrackGeographicMapCellPositionFactoryInitVisitor, jouter: BasePathFindingInfoFactory, pathFindingInfoFactory: BasePathFindingInfoFactory, geographicMapInterface: BasicGeographicMap, pathFindingInfo: PathFindingInfo, mapArray: JArray[JArray[int32]]) =
        this.jouter = jouter
        this.initFieldsRaceTrackGeographicMapCellPositionFactoryInitVisitor()
        this.pathFindingInfoFactory = pathFindingInfoFactory
        this.geographicMapInterface = geographicMapInterface
        this.pathFindingInfo = pathFindingInfo
        this.mapArray = mapArray
        let raceTrackGeographicMapCellTypeFactory: GeographicMapCellTypeFactory = geographicMapInterface.getGeographicMapCellTypeFactory()
        this.startLineId = raceTrackGeographicMapCellTypeFactory.getStartType()
        this.finishLineId = raceTrackGeographicMapCellTypeFactory.getEndType()

proc newRaceTrackGeographicMapCellPositionFactoryInitVisitor*(jouter: BasePathFindingInfoFactory, pathFindingInfoFactory: BasePathFindingInfoFactory, geographicMapInterface: BasicGeographicMap, pathFindingInfo: PathFindingInfo, mapArray: JArray[JArray[int32]]): RaceTrackGeographicMapCellPositionFactoryInitVisitor =
    result = jnewNamed(RaceTrackGeographicMapCellPositionFactoryInitVisitor(), "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellPositionFactoryInitVisitor")
    initRaceTrackGeographicMapCellPositionFactoryInitVisitor(result, jouter, pathFindingInfoFactory, geographicMapInterface, pathFindingInfo, mapArray)

method visit*(this: RaceTrackGeographicMapCellPositionFactoryInitVisitor, tiledLayer: AllBinaryTiledLayer, cellPosition: GeographicMapCellPosition) =
        let row: int32 = cellPosition.getRow()
        let column: int32 = cellPosition.getColumn()
        try:
            let cellTypeId: int32 = this.mapArray[row][column]
            let geographicCellType: int32 = this.geographicMapInterface.getCellTypeFromMapCellTypeInt(cellTypeId)
            if geographicCellType == this.startLineId:
                this.pathFindingInfoFactory.addStartPathFindingNode(this.pathFindingInfo, cellPosition)
            if geographicCellType == this.finishLineId:
                if geographicCellType == this.startLineId:
                    this.pathFindingInfoFactory.addEndPathFindingNode(this.pathFindingInfo, this.geographicMapInterface.getGeographicMapCellPositionFactoryInterface().getInstance(this.geographicMapInterface, cellPosition.getColumn(), cellPosition.getRow(), tiledLayer.getColumns(), tiledLayer.getRows(), tiledLayer.getCellWidth(), tiledLayer.getCellHeight()))
                    discard
                else:
                    this.pathFindingInfoFactory.addEndPathFindingNode(this.pathFindingInfo, cellPosition)
            let raceTrackGeographicMapCellTypeFactory: GeographicMapCellTypeFactory = this.geographicMapInterface.getGeographicMapCellTypeFactory()
            let geographicMapCellTypeFactory: GeographicMapCellTypeFactory = GeographicMapCellTypeFactory.getInstance()
            if raceTrackGeographicMapCellTypeFactory.isPath(geographicMapCellTypeFactory.get(geographicCellType)):
                RaceTrackRoadsGeographicMapCellHistoryFactory.getInstance().track(cellPosition)
                discard
            else:
                discard
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let commonSeps: CommonSeps = CommonSeps.getInstance()
            this.pathFindingInfoFactory.logUtil.put(newStringMaker().append(commonSeps.BRACKET_OPEN).appendint(row).append(commonSeps.BRACKET_CLOSE).append(commonSeps.BRACKET_OPEN).appendint(column).append("] in [").appendint(this.mapArray.length).append(commonSeps.BRACKET_CLOSE).append(commonSeps.BRACKET_OPEN).appendint(this.mapArray[0].length).append(commonSeps.BRACKET_CLOSE).toString(), this, "visit", e)
            raise e

