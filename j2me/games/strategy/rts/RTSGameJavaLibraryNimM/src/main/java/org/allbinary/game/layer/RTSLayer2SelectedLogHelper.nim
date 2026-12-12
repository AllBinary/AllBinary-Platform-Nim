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
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/game/layer/RTSLayer2LogHelper as RTSLayer2LogHelperModule
export RTSLayer2LogHelperModule
import org/allbinary/game/layer/PathFindingLayerInterface as PathFindingLayerInterfaceModule
export PathFindingLayerInterfaceModule

type
    RTSLayer2SelectedLogHelper* = ref object of RTSLayer2LogHelper
        logUtil*: LogUtil
        TRACK_TO_FIRE_OR_MOVE*: string
        BUILDING_CHASE*: string

proc newRTSLayer2SelectedLogHelper*(): RTSLayer2SelectedLogHelper
proc getInstance*(t: typedesc[RTSLayer2SelectedLogHelper]): RTSLayer2SelectedLogHelper {.discardable.}
method steeringUp*(this: RTSLayer2SelectedLogHelper, pathFindingLayerInterface: PathFindingLayerInterface)
method steeringFireOrStop*(this: RTSLayer2SelectedLogHelper, pathFindingLayerInterface: PathFindingLayerInterface)
method buildingAbove*(this: RTSLayer2SelectedLogHelper, pathFindingLayerInterface: PathFindingLayerInterface)
method buildingChaseLeft*(this: RTSLayer2SelectedLogHelper, pathFindingLayerInterface: PathFindingLayerInterface, angle: int32)
method buildingChaseRight*(this: RTSLayer2SelectedLogHelper, pathFindingLayerInterface: PathFindingLayerInterface, angle: int32)
method buildingDown*(this: RTSLayer2SelectedLogHelper, pathFindingLayerInterface: PathFindingLayerInterface)
method buildingChaseDown*(this: RTSLayer2SelectedLogHelper, pathFindingLayerInterface: PathFindingLayerInterface, angle: int32)
method buildingChaseUp*(this: RTSLayer2SelectedLogHelper, pathFindingLayerInterface: PathFindingLayerInterface, angle: int32)
method buildingLeft*(this: RTSLayer2SelectedLogHelper, pathFindingLayerInterface: PathFindingLayerInterface) {.base.}
method buildingRight*(this: RTSLayer2SelectedLogHelper, pathFindingLayerInterface: PathFindingLayerInterface) {.base.}

import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule

var RTSLayer2SelectedLogHelper_instanceCValue: RTSLayer2SelectedLogHelper
var RTSLayer2SelectedLogHelper_instanceCSet = false
var RTSLayer2SelectedLogHelper_instanceCFailed = false
proc instanceC*(t: typedesc[RTSLayer2SelectedLogHelper]): RTSLayer2SelectedLogHelper =
    if not RTSLayer2SelectedLogHelper_instanceCSet:
        RTSLayer2SelectedLogHelper_instanceCSet = true
        try:
            RTSLayer2SelectedLogHelper_instanceCValue = newRTSLayer2SelectedLogHelper()
        except JException:
            RTSLayer2SelectedLogHelper_instanceCFailed = true
            raise
    elif RTSLayer2SelectedLogHelper_instanceCFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class RTSLayer2SelectedLogHelper")
    RTSLayer2SelectedLogHelper_instanceCValue


# Java field initializers run after the base initializer
proc initFieldsRTSLayer2SelectedLogHelper(this: RTSLayer2SelectedLogHelper) =
    this.logUtil = LogUtil.getInstance()
    this.TRACK_TO_FIRE_OR_MOVE = "trackTo:fireOrMove"
    this.BUILDING_CHASE = "buildingChase"
    discard

proc initRTSLayer2SelectedLogHelper*(this: RTSLayer2SelectedLogHelper) =
    initRTSLayer2LogHelper(this)
    this.initFieldsRTSLayer2SelectedLogHelper()

proc newRTSLayer2SelectedLogHelper*(): RTSLayer2SelectedLogHelper =
    result = jnewNamed(RTSLayer2SelectedLogHelper(), "org.allbinary.game.layer.RTSLayer2SelectedLogHelper")
    initRTSLayer2SelectedLogHelper(result)

proc getInstance*(t: typedesc[RTSLayer2SelectedLogHelper]): RTSLayer2SelectedLogHelper {.discardable.} =
        return RTSLayer2SelectedLogHelper.instanceC

method steeringUp*(this: RTSLayer2SelectedLogHelper, pathFindingLayerInterface: PathFindingLayerInterface) =
        this.logUtil.putF(newStringMaker().append(pathFindingLayerInterface.getName()).append(" steering - Up").toString(), this, this.TRACK_TO_FIRE_OR_MOVE)

method steeringFireOrStop*(this: RTSLayer2SelectedLogHelper, pathFindingLayerInterface: PathFindingLayerInterface) =
        this.logUtil.putF(newStringMaker().append(pathFindingLayerInterface.getName()).append(" steering - Fire/All Stop").toString(), this, this.TRACK_TO_FIRE_OR_MOVE)

method buildingAbove*(this: RTSLayer2SelectedLogHelper, pathFindingLayerInterface: PathFindingLayerInterface) =
        this.logUtil.putF(newStringMaker().append(pathFindingLayerInterface.getName()).append(" Building Above").toString(), this, this.BUILDING_CHASE)

method buildingChaseLeft*(this: RTSLayer2SelectedLogHelper, pathFindingLayerInterface: PathFindingLayerInterface, angle: int32) =
        this.logUtil.putF(newStringMaker().append(pathFindingLayerInterface.getName()).append(" steering - Going Left: ").appendint(angle).toString(), this, this.BUILDING_CHASE)

method buildingChaseRight*(this: RTSLayer2SelectedLogHelper, pathFindingLayerInterface: PathFindingLayerInterface, angle: int32) =
        this.logUtil.putF(newStringMaker().append(pathFindingLayerInterface.getName()).append(" steering - Going Right: ").appendint(angle).toString(), this, this.BUILDING_CHASE)

method buildingDown*(this: RTSLayer2SelectedLogHelper, pathFindingLayerInterface: PathFindingLayerInterface) =
        this.logUtil.putF(newStringMaker().append(pathFindingLayerInterface.getName()).append(" Building Below").toString(), this, this.BUILDING_CHASE)

method buildingChaseDown*(this: RTSLayer2SelectedLogHelper, pathFindingLayerInterface: PathFindingLayerInterface, angle: int32) =
        this.logUtil.putF(newStringMaker().append(pathFindingLayerInterface.getName()).append(" steering - Going Down: ").appendint(angle).toString(), this, this.BUILDING_CHASE)

method buildingChaseUp*(this: RTSLayer2SelectedLogHelper, pathFindingLayerInterface: PathFindingLayerInterface, angle: int32) =
        this.logUtil.putF(newStringMaker().append(pathFindingLayerInterface.getName()).append(" steering - Going Up: ").appendint(angle).toString(), this, this.BUILDING_CHASE)

method buildingLeft*(this: RTSLayer2SelectedLogHelper, pathFindingLayerInterface: PathFindingLayerInterface) {.base.} =
        this.logUtil.putF(newStringMaker().append(pathFindingLayerInterface.getName()).append(" Building Left").toString(), this, this.BUILDING_CHASE)

method buildingRight*(this: RTSLayer2SelectedLogHelper, pathFindingLayerInterface: PathFindingLayerInterface) {.base.} =
        this.logUtil.putF(newStringMaker().append(pathFindingLayerInterface.getName()).append(" Building Right").toString(), this, this.BUILDING_CHASE)

when defined(jStaticCheck):
    proc jStaticCheckRTSLayer2SelectedLogHelper() {.used.} =
        discard RTSLayer2SelectedLogHelper.getInstance()
        discard RTSLayer2SelectedLogHelper.instanceC


when defined(jClinits):
    proc jclinitRTSLayer2SelectedLogHelper*() =
        discard RTSLayer2SelectedLogHelper.instanceC


when declared(newRTSLayer2SelectedLogHelperHook0):
    newRTSLayer2SelectedLogHelperHook0 = proc (): RTSLayer2LogHelper = newRTSLayer2SelectedLogHelper()

