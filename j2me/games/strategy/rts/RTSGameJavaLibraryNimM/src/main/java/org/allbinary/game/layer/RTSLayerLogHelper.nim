#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary.game.layer

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/math/AngleInfo as AngleInfoModule
export AngleInfoModule
import org/allbinary/math/NamedAngle as NamedAngleModule
export NamedAngleModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellHistory as GeographicMapCellHistoryModule
export GeographicMapCellHistoryModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/game/layer/PathFindingLayerInterface as PathFindingLayerInterfaceModule
export PathFindingLayerInterfaceModule

type
    RTSLayerLogHelper* = ref object of JObject

proc newRTSLayerLogHelper*(): RTSLayerLogHelper
proc getInstance*(t: typedesc[RTSLayerLogHelper]): RTSLayerLogHelper {.discardable.}
method setClosestGeographicMapCellHistory*(this: RTSLayerLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, pathsList: BasicArrayList) {.base.}
method trackTo*(this: RTSLayerLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, nextUnvisitedPathGeographicMapCellPosition: GeographicMapCellPosition, dx: int32, dy: int32, reason: string) {.base.}
method turnTo*(this: RTSLayerLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, dx: int32, dy: int32, angleInfo: AngleInfo, angle: int32, movementAngle: NamedAngle, evading: bool, targetAngle: int32) {.base.}
method doneMoving*(this: RTSLayerLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface) {.base.}
method closeEnough*(this: RTSLayerLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface) {.base.}
method movingLeft*(this: RTSLayerLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface) {.base.}
method movingRight*(this: RTSLayerLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface) {.base.}
method movingUp*(this: RTSLayerLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface) {.base.}
method movingDown*(this: RTSLayerLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface) {.base.}
method currentMoveEnded*(this: RTSLayerLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface) {.base.}
method evade*(this: RTSLayerLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface) {.base.}
method rotateLeft*(this: RTSLayerLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface) {.base.}
method rotateRight*(this: RTSLayerLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface) {.base.}
method handle*(this: RTSLayerLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, movementAngle: NamedAngle) {.base.}
method noRotation*(this: RTSLayerLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface) {.base.}
method notOnPath*(this: RTSLayerLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, geographicMapCellHistory: GeographicMapCellHistory, currentGeographicMapCellPosition: GeographicMapCellPosition, pathList: BasicArrayList) {.base.}


var RTSLayerLogHelper_instanceValue: RTSLayerLogHelper
var RTSLayerLogHelper_instanceSet = false
var RTSLayerLogHelper_instanceFailed = false
proc instance*(t: typedesc[RTSLayerLogHelper]): RTSLayerLogHelper =
    if not RTSLayerLogHelper_instanceSet:
        RTSLayerLogHelper_instanceSet = true
        try:
            RTSLayerLogHelper_instanceValue = newRTSLayerLogHelper()
        except JException:
            RTSLayerLogHelper_instanceFailed = true
            raise
    elif RTSLayerLogHelper_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class RTSLayerLogHelper")
    RTSLayerLogHelper_instanceValue


proc initRTSLayerLogHelper*(this: RTSLayerLogHelper) =
    discard

proc newRTSLayerLogHelper*(): RTSLayerLogHelper =
    result = jnewNamed(RTSLayerLogHelper(), "org.allbinary.game.layer.RTSLayerLogHelper")
    initRTSLayerLogHelper(result)

proc getInstance*(t: typedesc[RTSLayerLogHelper]): RTSLayerLogHelper {.discardable.} =
        return RTSLayerLogHelper.instance

method setClosestGeographicMapCellHistory*(this: RTSLayerLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, pathsList: BasicArrayList) {.base.} =
        discard

method trackTo*(this: RTSLayerLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, nextUnvisitedPathGeographicMapCellPosition: GeographicMapCellPosition, dx: int32, dy: int32, reason: string) {.base.} =
        discard

method turnTo*(this: RTSLayerLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, dx: int32, dy: int32, angleInfo: AngleInfo, angle: int32, movementAngle: NamedAngle, evading: bool, targetAngle: int32) {.base.} =
        discard

method doneMoving*(this: RTSLayerLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface) {.base.} =
        discard

method closeEnough*(this: RTSLayerLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface) {.base.} =
        discard

method movingLeft*(this: RTSLayerLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface) {.base.} =
        discard

method movingRight*(this: RTSLayerLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface) {.base.} =
        discard

method movingUp*(this: RTSLayerLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface) {.base.} =
        discard

method movingDown*(this: RTSLayerLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface) {.base.} =
        discard

method currentMoveEnded*(this: RTSLayerLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface) {.base.} =
        discard

method evade*(this: RTSLayerLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface) {.base.} =
        discard

method rotateLeft*(this: RTSLayerLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface) {.base.} =
        discard

method rotateRight*(this: RTSLayerLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface) {.base.} =
        discard

method handle*(this: RTSLayerLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, movementAngle: NamedAngle) {.base.} =
        discard

method noRotation*(this: RTSLayerLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface) {.base.} =
        discard

method notOnPath*(this: RTSLayerLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, geographicMapCellHistory: GeographicMapCellHistory, currentGeographicMapCellPosition: GeographicMapCellPosition, pathList: BasicArrayList) {.base.} =
        discard

when defined(jStaticCheck):
    proc jStaticCheckRTSLayerLogHelper() {.used.} =
        discard RTSLayerLogHelper.getInstance()
        discard RTSLayerLogHelper.instance


when defined(jClinits):
    proc jclinitRTSLayerLogHelper*() =
        discard RTSLayerLogHelper.instance


