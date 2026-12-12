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
import org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMapCellPositionFactoryInitVisitor as RaceTrackGeographicMapCellPositionFactoryInitVisitorModule
export RaceTrackGeographicMapCellPositionFactoryInitVisitorModule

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
    result = jnewNamed(BasePathFindingInfoFactory(), "org.allbinary.media.graphics.geography.map.racetrack.BasePathFindingInfoFactory")
    initBasePathFindingInfoFactory(result)

method init*(this: BasePathFindingInfoFactory, geographicMapInterface: BasicGeographicMap, pathFindingInfo: PathFindingInfo, mapArray: JArray[JArray[int32]]) {.base.} =
        geographicMapInterface.getGeographicMapCellPositionFactory().visit(newRaceTrackGeographicMapCellPositionFactoryInitVisitor(this, this, geographicMapInterface, pathFindingInfo, mapArray))

method addStartPathFindingNode*(this: BasePathFindingInfoFactory, pathFindingInfo: PathFindingInfo, startGeographicMapCellPosition: GeographicMapCellPosition) {.base.} =
        pathFindingInfo.addStartPathFindingNode(newPathFindingNode(NullUtil.getInstance().NULL_OBJECT, startGeographicMapCellPosition))

method addEndPathFindingNode*(this: BasePathFindingInfoFactory, pathFindingInfo: PathFindingInfo, endGeographicMapCellPosition: GeographicMapCellPosition) {.base.} =
        pathFindingInfo.addEndPathFindingNode(newPathFindingNode(NullUtil.getInstance().NULL_OBJECT, endGeographicMapCellPosition))

method getInstancePathFindingInfo*(this: BasePathFindingInfoFactory, geographicMapInterface: BasicGeographicMap, graphArray: JArray[JArray[int32]]): PathFindingInfo {.base, discardable.} =
        raise newJException("RuntimeException", "")

