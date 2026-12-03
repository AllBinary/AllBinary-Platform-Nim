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
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMap as BasicGeographicMapModule
export BasicGeographicMapModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule
import org/allbinary/media/graphics/geography/pathfinding/PathFindingInfo as PathFindingInfoModule
export PathFindingInfoModule

type
    BasePathFindingInfoFactory* = ref object of JObject
        logUtil*: LogUtil

proc newBasePathFindingInfoFactory*(): BasePathFindingInfoFactory
method init*(this: BasePathFindingInfoFactory, geographicMapInterface: BasicGeographicMap, pathFindingInfo: PathFindingInfo, mapArray: JArray[JArray[int32]]) {.base.}
method addStartPathFindingNode*(this: BasePathFindingInfoFactory, pathFindingInfo: PathFindingInfo, startGeographicMapCellPosition: GeographicMapCellPosition) {.base.}
method addEndPathFindingNode*(this: BasePathFindingInfoFactory, pathFindingInfo: PathFindingInfo, endGeographicMapCellPosition: GeographicMapCellPosition) {.base.}
method getInstancePathFindingInfo*(this: BasePathFindingInfoFactory, geographicMapInterface: BasicGeographicMap, graphArray: JArray[JArray[int32]]): PathFindingInfo {.base, discardable.}

import org/allbinary/game/layer/AllBinaryTiledLayer as AllBinaryTiledLayerModule
export AllBinaryTiledLayerModule
import org/allbinary/logic/NullUtil as NullUtilModule
export NullUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellTypeFactory as GeographicMapCellTypeFactoryModule
export GeographicMapCellTypeFactoryModule
import org/allbinary/media/graphics/geography/pathfinding/PathFindingNode as PathFindingNodeModule
export PathFindingNodeModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPositionFactoryInitVisitorInterface as GeographicMapCellPositionFactoryInitVisitorInterfaceModule
export GeographicMapCellPositionFactoryInitVisitorInterfaceModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/allbinary/media/graphics/geography/map/racetrack/RaceTrackRoadsGeographicMapCellHistoryFactory as RaceTrackRoadsGeographicMapCellHistoryFactoryModule
export RaceTrackRoadsGeographicMapCellHistoryFactoryModule


# Java field initializers run after the base initializer
proc initFieldsBasePathFindingInfoFactory(this: BasePathFindingInfoFactory) =
    this.logUtil = LogUtil.getInstance()
    discard

proc initBasePathFindingInfoFactory*(this: BasePathFindingInfoFactory) =
    this.initFieldsBasePathFindingInfoFactory()

proc newBasePathFindingInfoFactory*(): BasePathFindingInfoFactory =
    result = BasePathFindingInfoFactory()
    initBasePathFindingInfoFactory(result)

method init*(this: BasePathFindingInfoFactory, geographicMapInterface: BasicGeographicMap, pathFindingInfo: PathFindingInfo, mapArray: JArray[JArray[int32]]) {.base.} =
        #[ Java local class: move it to its own module
type
    RaceTrackGeographicMapCellPositionFactoryInitVisitor* = ref object of GeographicMapCellPositionFactoryInitVisitorInterface
        startLineId*: int32
        finishLineId*: int32
        pathFindingInfoFactory*: BasePathFindingInfoFactory
        geographicMapInterface*: BasicGeographicMap
        pathFindingInfo*: PathFindingInfo
        mapArray*: JArray[JArray[int32]]

proc newRaceTrackGeographicMapCellPositionFactoryInitVisitor*(pathFindingInfoFactory: BasePathFindingInfoFactory, geographicMapInterface: BasicGeographicMap, pathFindingInfo: PathFindingInfo, mapArray: JArray[JArray[int32]]): RaceTrackGeographicMapCellPositionFactoryInitVisitor
proc initRaceTrackGeographicMapCellPositionFactoryInitVisitor*(this: RaceTrackGeographicMapCellPositionFactoryInitVisitor, pathFindingInfoFactory: BasePathFindingInfoFactory, geographicMapInterface: BasicGeographicMap, pathFindingInfo: PathFindingInfo, mapArray: JArray[JArray[int32]])
method visit*(this: RaceTrackGeographicMapCellPositionFactoryInitVisitor, tiledLayer: AllBinaryTiledLayer, cellPosition: GeographicMapCellPosition)



# Java field initializers run after the base initializer
proc initFieldsRaceTrackGeographicMapCellPositionFactoryInitVisitor(this: RaceTrackGeographicMapCellPositionFactoryInitVisitor) =
            
            
            
            
            
            
    discard
        
proc initRaceTrackGeographicMapCellPositionFactoryInitVisitor*(this: RaceTrackGeographicMapCellPositionFactoryInitVisitor, pathFindingInfoFactory: BasePathFindingInfoFactory, geographicMapInterface: BasicGeographicMap, pathFindingInfo: PathFindingInfo, mapArray: JArray[JArray[int32]]) =
        this.initFieldsRaceTrackGeographicMapCellPositionFactoryInitVisitor()
                this.pathFindingInfoFactory = pathFindingInfoFactory
                this.geographicMapInterface = geographicMapInterface
                this.pathFindingInfo = pathFindingInfo
                this.mapArray = mapArray
                let raceTrackGeographicMapCellTypeFactory: GeographicMapCellTypeFactory = geographicMapInterface.getGeographicMapCellTypeFactory()
                this.startLineId = raceTrackGeographicMapCellTypeFactory.getStartType()
                this.finishLineId = raceTrackGeographicMapCellTypeFactory.getEndType()

proc newRaceTrackGeographicMapCellPositionFactoryInitVisitor*(pathFindingInfoFactory: BasePathFindingInfoFactory, geographicMapInterface: BasicGeographicMap, pathFindingInfo: PathFindingInfo, mapArray: JArray[JArray[int32]]): RaceTrackGeographicMapCellPositionFactoryInitVisitor =
    result = RaceTrackGeographicMapCellPositionFactoryInitVisitor()
    initRaceTrackGeographicMapCellPositionFactoryInitVisitor(result, pathFindingInfoFactory, geographicMapInterface, pathFindingInfo, mapArray)
        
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
                        else:
                            this.pathFindingInfoFactory.addEndPathFindingNode(this.pathFindingInfo, cellPosition)
                    let raceTrackGeographicMapCellTypeFactory: GeographicMapCellTypeFactory = this.geographicMapInterface.getGeographicMapCellTypeFactory()
                    let geographicMapCellTypeFactory: GeographicMapCellTypeFactory = GeographicMapCellTypeFactory.getInstance()
                    if raceTrackGeographicMapCellTypeFactory.isPath(geographicMapCellTypeFactory.get(geographicCellType)):
                        RaceTrackRoadsGeographicMapCellHistoryFactory.getInstance().track(cellPosition)
                    else:
                        discard
                except CatchableError as jcaught:
                    let e = jToException(jcaught)
                    let commonSeps: CommonSeps = CommonSeps.getInstance()
                    this.pathFindingInfoFactory.logUtil.put(newStringMaker().append(commonSeps.BRACKET_OPEN).appendint(row).append(commonSeps.BRACKET_CLOSE).append(commonSeps.BRACKET_OPEN).appendint(column).append("] in [").appendint(this.mapArray.length).append(commonSeps.BRACKET_CLOSE).append(commonSeps.BRACKET_OPEN).appendint(this.mapArray[0].length).append(commonSeps.BRACKET_CLOSE).toString(), this, "visit", e)
                    raise e
]#
        geographicMapInterface.getGeographicMapCellPositionFactory().visit(newRaceTrackGeographicMapCellPositionFactoryInitVisitor(this, geographicMapInterface, pathFindingInfo, mapArray))

method addStartPathFindingNode*(this: BasePathFindingInfoFactory, pathFindingInfo: PathFindingInfo, startGeographicMapCellPosition: GeographicMapCellPosition) {.base.} =
        pathFindingInfo.addStartPathFindingNode(newPathFindingNode(NullUtil.getInstance().NULL_OBJECT, startGeographicMapCellPosition))

method addEndPathFindingNode*(this: BasePathFindingInfoFactory, pathFindingInfo: PathFindingInfo, endGeographicMapCellPosition: GeographicMapCellPosition) {.base.} =
        pathFindingInfo.addEndPathFindingNode(newPathFindingNode(NullUtil.getInstance().NULL_OBJECT, endGeographicMapCellPosition))

method getInstancePathFindingInfo*(this: BasePathFindingInfoFactory, geographicMapInterface: BasicGeographicMap, graphArray: JArray[JArray[int32]]): PathFindingInfo {.base, discardable.} =
        raise newJException("RuntimeException", "")

