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
import org/allbinary/game/layer/PathFindingLayerInterface as PathFindingLayerInterfaceModule
export PathFindingLayerInterfaceModule

type
    RTSLayer2LogHelper* = ref object of JObject

proc newRTSLayer2LogHelper*(): RTSLayer2LogHelper
proc getInstance*(t: typedesc[RTSLayer2LogHelper]): RTSLayer2LogHelper {.discardable.}
method steeringUp*(this: RTSLayer2LogHelper, pathFindingLayerInterface: PathFindingLayerInterface) {.base.}
method steeringFireOrStop*(this: RTSLayer2LogHelper, pathFindingLayerInterface: PathFindingLayerInterface) {.base.}
method buildingAbove*(this: RTSLayer2LogHelper, pathFindingLayerInterface: PathFindingLayerInterface) {.base.}
method buildingChaseLeft*(this: RTSLayer2LogHelper, pathFindingLayerInterface: PathFindingLayerInterface, angle: int32) {.base.}
method buildingChaseRight*(this: RTSLayer2LogHelper, pathFindingLayerInterface: PathFindingLayerInterface, angle: int32) {.base.}
method buildingDown*(this: RTSLayer2LogHelper, pathFindingLayerInterface: PathFindingLayerInterface) {.base.}
method buildingChaseDown*(this: RTSLayer2LogHelper, pathFindingLayerInterface: PathFindingLayerInterface, angle: int32) {.base.}
method buildingChaseUp*(this: RTSLayer2LogHelper, pathFindingLayerInterface: PathFindingLayerInterface, angle: int32) {.base.}
method buildingLeft*(this: RTSLayer2LogHelper) {.base.}
method buildingRight*(this: RTSLayer2LogHelper) {.base.}


var RTSLayer2LogHelper_instanceValue: RTSLayer2LogHelper
var RTSLayer2LogHelper_instanceSet = false
var RTSLayer2LogHelper_instanceFailed = false
proc instance*(t: typedesc[RTSLayer2LogHelper]): RTSLayer2LogHelper =
    if not RTSLayer2LogHelper_instanceSet:
        RTSLayer2LogHelper_instanceSet = true
        try:
            RTSLayer2LogHelper_instanceValue = newRTSLayer2LogHelper()
        except JException:
            RTSLayer2LogHelper_instanceFailed = true
            raise
    elif RTSLayer2LogHelper_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class RTSLayer2LogHelper")
    RTSLayer2LogHelper_instanceValue


proc initRTSLayer2LogHelper*(this: RTSLayer2LogHelper) =
    discard

proc newRTSLayer2LogHelper*(): RTSLayer2LogHelper =
    result = jnewNamed(RTSLayer2LogHelper(), "org.allbinary.game.layer.RTSLayer2LogHelper")
    initRTSLayer2LogHelper(result)

proc getInstance*(t: typedesc[RTSLayer2LogHelper]): RTSLayer2LogHelper {.discardable.} =
        return RTSLayer2LogHelper.instance

method steeringUp*(this: RTSLayer2LogHelper, pathFindingLayerInterface: PathFindingLayerInterface) {.base.} =
        discard

method steeringFireOrStop*(this: RTSLayer2LogHelper, pathFindingLayerInterface: PathFindingLayerInterface) {.base.} =
        discard

method buildingAbove*(this: RTSLayer2LogHelper, pathFindingLayerInterface: PathFindingLayerInterface) {.base.} =
        discard

method buildingChaseLeft*(this: RTSLayer2LogHelper, pathFindingLayerInterface: PathFindingLayerInterface, angle: int32) {.base.} =
        discard

method buildingChaseRight*(this: RTSLayer2LogHelper, pathFindingLayerInterface: PathFindingLayerInterface, angle: int32) {.base.} =
        discard

method buildingDown*(this: RTSLayer2LogHelper, pathFindingLayerInterface: PathFindingLayerInterface) {.base.} =
        discard

method buildingChaseDown*(this: RTSLayer2LogHelper, pathFindingLayerInterface: PathFindingLayerInterface, angle: int32) {.base.} =
        discard

method buildingChaseUp*(this: RTSLayer2LogHelper, pathFindingLayerInterface: PathFindingLayerInterface, angle: int32) {.base.} =
        discard

method buildingLeft*(this: RTSLayer2LogHelper) {.base.} =
        discard

method buildingRight*(this: RTSLayer2LogHelper) {.base.} =
        discard

when defined(jStaticCheck):
    proc jStaticCheckRTSLayer2LogHelper() {.used.} =
        discard RTSLayer2LogHelper.getInstance()
        discard RTSLayer2LogHelper.instance


when defined(jClinits):
    proc jclinitRTSLayer2LogHelper*() =
        discard RTSLayer2LogHelper.instance


