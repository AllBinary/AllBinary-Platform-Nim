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
import java/lang/System as SystemModule
export SystemModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMapInterfaceFactoryInterface as RaceTrackGeographicMapInterfaceFactoryInterfaceModule
export RaceTrackGeographicMapInterfaceFactoryInterfaceModule
import org/allbinary/media/graphics/geography/map/racetrack/RaceTracksPathPrinter as RaceTracksPathPrinterModule
export RaceTracksPathPrinterModule
import org/allbinary/media/graphics/geography/pathfinding/PathFindingInfo as PathFindingInfoModule
export PathFindingInfoModule

type
    DynamicRaceTracksPathPrinter* = ref object of RaceTracksPathPrinter
        logUtil*: LogUtil

proc newDynamicRaceTracksPathPrinter*(): DynamicRaceTracksPathPrinter
method printAllPaths*(this: DynamicRaceTracksPathPrinter, raceTrackGeographicMapInterfaceFactoryInterface: RaceTrackGeographicMapInterfaceFactoryInterface, pathFindingInfo: PathFindingInfo, size: int32) {.base.}

import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/math/SmallIntegerSingletonFactory as SmallIntegerSingletonFactoryModule
export SmallIntegerSingletonFactoryModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMap as BasicGeographicMapModule
export BasicGeographicMapModule
import org/allbinary/media/graphics/geography/map/racetrack/RaceTrackRoadsGeographicMapCellHistoryFactory as RaceTrackRoadsGeographicMapCellHistoryFactoryModule
export RaceTrackRoadsGeographicMapCellHistoryFactoryModule
import org/allbinary/media/graphics/geography/pathfinding/PathGenerator as PathGeneratorModule
export PathGeneratorModule


# Java field initializers run after the base initializer
proc initFieldsDynamicRaceTracksPathPrinter(this: DynamicRaceTracksPathPrinter) =
    this.logUtil = LogUtil.getInstance()
    discard

proc initDynamicRaceTracksPathPrinter*(this: DynamicRaceTracksPathPrinter) =
    initRaceTracksPathPrinter(this)
    this.initFieldsDynamicRaceTracksPathPrinter()

proc newDynamicRaceTracksPathPrinter*(): DynamicRaceTracksPathPrinter =
    result = jnewNamed(DynamicRaceTracksPathPrinter(), "org.allbinary.game.media.graphics.geography.map.racetrack.DynamicRaceTracksPathPrinter")
    initDynamicRaceTracksPathPrinter(result)

method printAllPaths*(this: DynamicRaceTracksPathPrinter, raceTrackGeographicMapInterfaceFactoryInterface: RaceTrackGeographicMapInterfaceFactoryInterface, pathFindingInfo: PathFindingInfo, size: int32) {.base.} =
        try:
            block:
                var index: int32 = 0
                while index < size:
                    defer: index = index +% 1
                    var geographicMapInterface: BasicGeographicMap = raceTrackGeographicMapInterfaceFactoryInterface.getTrackInstance(SmallIntegerSingletonFactory.getInstance().getAt(index))
                    var list: BasicArrayList = PathGenerator.getInstance().createList(geographicMapInterface, RaceTrackRoadsGeographicMapCellHistoryFactory.getInstance(), pathFindingInfo, 10)
                    echo jstr(jstr("Track ") & jstr(index))
                    this.printPaths(list)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.PROCESS, e)

when declared(newDynamicRaceTracksPathPrinterHook0):
    newDynamicRaceTracksPathPrinterHook0 = proc (): RaceTracksPathPrinter = newDynamicRaceTracksPathPrinter()

