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
# package org.allbinary.game.ai.path

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/layer/AllBinaryLayerManager as AllBinaryLayerManagerModule
export AllBinaryLayerManagerModule
import org/allbinary/math/AngleInfo as AngleInfoModule
export AngleInfoModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellHistory as GeographicMapCellHistoryModule
export GeographicMapCellHistoryModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule
import org/allbinary/media/graphics/geography/map/GeographicMapDirectionUtil as GeographicMapDirectionUtilModule
export GeographicMapDirectionUtilModule
import org/allbinary/media/graphics/geography/pathfinding/GeographicMapCellPathHistoryInfo as GeographicMapCellPathHistoryInfoModule
export GeographicMapCellPathHistoryInfoModule
import org/allbinary/game/ai/path/BasicDirectionAIHelper as BasicDirectionAIHelperModule
export BasicDirectionAIHelperModule

type
    BasicAIProcessor* = ref object of JObject
        name*: string
        geographicMapCellHistory*: GeographicMapCellHistory
        geographicMapCellPositionBasicArrayList*: BasicArrayList
        geographicMapCellPathHistoryInfo*: GeographicMapCellPathHistoryInfo
        basicAI*: BasicDirectionAIHelper
        geographicMapDirectionUtil*: GeographicMapDirectionUtil

proc newBasicAIProcessor*(name: string, geographicMapCellHistory: GeographicMapCellHistory, geographicMapCellPathHistoryInfo: GeographicMapCellPathHistoryInfo, chosenPathList: BasicArrayList, angleInfo: AngleInfo, seed: int32): BasicAIProcessor
proc initBasicAIProcessor*(this: BasicAIProcessor, name: string, geographicMapCellHistory: GeographicMapCellHistory, geographicMapCellPathHistoryInfo: GeographicMapCellPathHistoryInfo, chosenPathList: BasicArrayList, angleInfo: AngleInfo, seed: int32)
method setNewPath*(this: BasicAIProcessor, geographicMapCellHistory: GeographicMapCellHistory, chosenPathList: BasicArrayList) {.base.}
method init*(this: BasicAIProcessor) {.base.}
method goTowardNextChosenOnPathPosition*(this: BasicAIProcessor, currentGeographicMapCellPosition: GeographicMapCellPosition): int32 {.base, discardable.}
method update*(this: BasicAIProcessor) {.base.}
method processAI*(this: BasicAIProcessor, myManager: AllBinaryLayerManager, currentGeographicMapCellPosition: GeographicMapCellPosition): int32 {.base, discardable.}
method getName*(this: BasicAIProcessor): string {.base, discardable.}
method setName*(this: BasicAIProcessor, name: string) {.base.}
method getGeographicMapCellPathHistoryInfo*(this: BasicAIProcessor): GeographicMapCellPathHistoryInfo {.base, discardable.}
method setGeographicMapCellPathHistoryInfo*(this: BasicAIProcessor, geographicMapCellPathHistoryInfo: GeographicMapCellPathHistoryInfo) {.base.}
method getGeographicMapCellHistory*(this: BasicAIProcessor): GeographicMapCellHistory {.base, discardable.}
method setGeographicMapCellHistory*(this: BasicAIProcessor, geographicMapCellHistory: GeographicMapCellHistory) {.base.}

import org/allbinary/direction/Direction as DirectionModule
export DirectionModule
import org/allbinary/direction/DirectionFactory as DirectionFactoryModule
export DirectionFactoryModule


# Java field initializers run after the base initializer
proc initFieldsBasicAIProcessor(this: BasicAIProcessor) =
    
    
    
    
    
    this.geographicMapDirectionUtil = GeographicMapDirectionUtil.getInstance()
    discard

proc initBasicAIProcessor*(this: BasicAIProcessor, name: string, geographicMapCellHistory: GeographicMapCellHistory, geographicMapCellPathHistoryInfo: GeographicMapCellPathHistoryInfo, chosenPathList: BasicArrayList, angleInfo: AngleInfo, seed: int32) =
        this.initFieldsBasicAIProcessor()
        this.name = name
        this.geographicMapCellHistory = geographicMapCellHistory
        this.geographicMapCellPositionBasicArrayList = chosenPathList
        this.geographicMapCellPathHistoryInfo = geographicMapCellPathHistoryInfo
        this.setName(name)
        this.setNewPath(geographicMapCellHistory, chosenPathList)
        this.basicAI = newBasicDirectionAIHelper(this.getName(), angleInfo)

proc newBasicAIProcessor*(name: string, geographicMapCellHistory: GeographicMapCellHistory, geographicMapCellPathHistoryInfo: GeographicMapCellPathHistoryInfo, chosenPathList: BasicArrayList, angleInfo: AngleInfo, seed: int32): BasicAIProcessor =
    result = jnewNamed(BasicAIProcessor(), "org.allbinary.game.ai.path.BasicAIProcessor")
    initBasicAIProcessor(result, name, geographicMapCellHistory, geographicMapCellPathHistoryInfo, chosenPathList, angleInfo, seed)

method setNewPath*(this: BasicAIProcessor, geographicMapCellHistory: GeographicMapCellHistory, chosenPathList: BasicArrayList) {.base.} =
        this.setGeographicMapCellHistory(geographicMapCellHistory)
        this.geographicMapCellPositionBasicArrayList = chosenPathList
        this.init()

method init*(this: BasicAIProcessor) {.base.} =
        this.geographicMapCellPathHistoryInfo = newGeographicMapCellPathHistoryInfo()
        this.geographicMapCellPathHistoryInfo.setPreviousOnPathGeographicMapCellPosition(GeographicMapCellPosition(JObject(this.geographicMapCellPositionBasicArrayList.get(this.geographicMapCellPositionBasicArrayList.size() -% 1))))
        this.geographicMapCellPathHistoryInfo.setNextOnPathGeographicMapCellPosition(GeographicMapCellPosition(JObject(this.geographicMapCellPositionBasicArrayList.get(this.geographicMapCellPositionBasicArrayList.size() -% 1))))
        this.update()

method goTowardNextChosenOnPathPosition*(this: BasicAIProcessor, currentGeographicMapCellPosition: GeographicMapCellPosition): int32 {.base, discardable.} =
        var keyDirection: int32 = -1
        var goToGeographicMapCellPosition: GeographicMapCellPosition = this.geographicMapCellPathHistoryInfo.getNextChosenOnPathGeographicMapCellPosition()
        var geographicMapDirectionData: Direction = this.geographicMapDirectionUtil.getDirectionFromCellPositionToAdjacentCellPosition(currentGeographicMapCellPosition, goToGeographicMapCellPosition)
        if (jSame(geographicMapDirectionData, DirectionFactory.getInstance().NOT_BORDERED_WITH)):
            geographicMapDirectionData = this.geographicMapDirectionUtil.getDirectionFromCellPositionToCellPosition(currentGeographicMapCellPosition, goToGeographicMapCellPosition)
        keyDirection = this.basicAI.getAIKeyPressedFromDirection(geographicMapDirectionData)
        return keyDirection

method update*(this: BasicAIProcessor) {.base.} =
        this.geographicMapCellPathHistoryInfo.setNextUnvisitedOnPathGeographicMapCellPosition(this.getGeographicMapCellHistory().getFirstUnvisited())
        this.geographicMapCellPathHistoryInfo.setNextChosenOnPathGeographicMapCellPosition(this.geographicMapCellPathHistoryInfo.getNextUnvisitedOnPathGeographicMapCellPosition())

method processAI*(this: BasicAIProcessor, myManager: AllBinaryLayerManager, currentGeographicMapCellPosition: GeographicMapCellPosition): int32 {.base, discardable.} =
        var keyDirection: int32 = -1
        if this.geographicMapCellPositionBasicArrayList.contains(currentGeographicMapCellPosition):
            this.update()
            keyDirection = this.goTowardNextChosenOnPathPosition(currentGeographicMapCellPosition)
            this.geographicMapCellPathHistoryInfo.setPreviousOnPathGeographicMapCellPosition(currentGeographicMapCellPosition)
            discard
        else:
            keyDirection = this.goTowardNextChosenOnPathPosition(currentGeographicMapCellPosition)
        return keyDirection

method getName*(this: BasicAIProcessor): string {.base, discardable.} =
        return this.name

method setName*(this: BasicAIProcessor, name: string) {.base.} =
        this.name = name

method getGeographicMapCellPathHistoryInfo*(this: BasicAIProcessor): GeographicMapCellPathHistoryInfo {.base, discardable.} =
        return this.geographicMapCellPathHistoryInfo

method setGeographicMapCellPathHistoryInfo*(this: BasicAIProcessor, geographicMapCellPathHistoryInfo: GeographicMapCellPathHistoryInfo) {.base.} =
        this.geographicMapCellPathHistoryInfo = geographicMapCellPathHistoryInfo

method getGeographicMapCellHistory*(this: BasicAIProcessor): GeographicMapCellHistory {.base, discardable.} =
        return this.geographicMapCellHistory

method setGeographicMapCellHistory*(this: BasicAIProcessor, geographicMapCellHistory: GeographicMapCellHistory) {.base.} =
        this.geographicMapCellHistory = geographicMapCellHistory

