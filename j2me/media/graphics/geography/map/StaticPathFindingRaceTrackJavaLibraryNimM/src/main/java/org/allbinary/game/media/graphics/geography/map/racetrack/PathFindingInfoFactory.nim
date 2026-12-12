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
# package org.allbinary.game.media.graphics.geography.map.racetrack

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/media/graphics/geography/map/BasicGeographicMap as BasicGeographicMapModule
export BasicGeographicMapModule
import org/allbinary/media/graphics/geography/map/racetrack/BasePathFindingInfoFactory as BasePathFindingInfoFactoryModule
export BasePathFindingInfoFactoryModule
import org/allbinary/media/graphics/geography/pathfinding/PathFindingInfo as PathFindingInfoModule
export PathFindingInfoModule

type
    PathFindingInfoFactory* = ref object of BasePathFindingInfoFactory

proc newPathFindingInfoFactory*(): PathFindingInfoFactory
proc initPathFindingInfoFactory*(this: PathFindingInfoFactory)
proc getInstance*(t: typedesc[PathFindingInfoFactory]): PathFindingInfoFactory {.discardable.}
method getInstancePathFindingInfo*(this: PathFindingInfoFactory, geographicMapInterface: BasicGeographicMap, graphArray: JArray[JArray[int32]]): PathFindingInfo {.discardable.}

import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/PreLogUtil as PreLogUtilModule
export PreLogUtilModule
import org/allbinary/media/graphics/geography/map/racetrack/RaceTrackRoadsGeographicMapCellHistoryFactory as RaceTrackRoadsGeographicMapCellHistoryFactoryModule
export RaceTrackRoadsGeographicMapCellHistoryFactoryModule
import org/allbinary/media/graphics/geography/pathfinding/PathFindingNodeCostInfoFactoryBase as PathFindingNodeCostInfoFactoryBaseModule
export PathFindingNodeCostInfoFactoryBaseModule
import org/allbinary/util/BasicArrayListS as BasicArrayListSModule
export BasicArrayListSModule

var PathFindingInfoFactory_instanceValue: PathFindingInfoFactory
var PathFindingInfoFactory_instanceSet = false
var PathFindingInfoFactory_instanceFailed = false
proc instance*(t: typedesc[PathFindingInfoFactory]): PathFindingInfoFactory =
    if not PathFindingInfoFactory_instanceSet:
        PathFindingInfoFactory_instanceSet = true
        try:
            PathFindingInfoFactory_instanceValue = newPathFindingInfoFactory()
        except JException:
            PathFindingInfoFactory_instanceFailed = true
            raise
    elif PathFindingInfoFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PathFindingInfoFactory")
    PathFindingInfoFactory_instanceValue


proc getInstance*(t: typedesc[PathFindingInfoFactory]): PathFindingInfoFactory {.discardable.} =
        return PathFindingInfoFactory.instance

proc initPathFindingInfoFactory*(this: PathFindingInfoFactory) =
        initBasePathFindingInfoFactory(this)
        discard
        discard

proc newPathFindingInfoFactory*(): PathFindingInfoFactory =
    result = jnewNamed(PathFindingInfoFactory(), "org.allbinary.game.media.graphics.geography.map.racetrack.PathFindingInfoFactory")
    initPathFindingInfoFactory(result)

method getInstancePathFindingInfo*(this: PathFindingInfoFactory, geographicMapInterface: BasicGeographicMap, graphArray: JArray[JArray[int32]]): PathFindingInfo {.discardable.} =
        let commonStrings: CommonStrings = CommonStrings.getInstance()
        PreLogUtil.put(commonStrings.START, this, commonStrings.GET_INSTANCE)
        let pathFindingInfo: PathFindingInfo = newPathFindingInfo(newPathFindingNodeCostInfoFactoryBase(), newBasicArrayListS(1), newBasicArrayListS(1))
        RaceTrackRoadsGeographicMapCellHistoryFactory.getInstance().init()
        this.init(geographicMapInterface, pathFindingInfo, graphArray)
        return pathFindingInfo

when defined(jStaticCheck):
    proc jStaticCheckPathFindingInfoFactory() {.used.} =
        discard PathFindingInfoFactory.getInstance()
        discard PathFindingInfoFactory.instance


when defined(jClinits):
    proc jclinitPathFindingInfoFactory*() =
        discard PathFindingInfoFactory.instance


when declared(newPathFindingInfoFactoryHook0):
    newPathFindingInfoFactoryHook0 = proc (): BasePathFindingInfoFactory = newPathFindingInfoFactory()

