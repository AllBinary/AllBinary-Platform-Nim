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
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/allbinary/math/AngleInfo as AngleInfoModule
export AngleInfoModule
import org/allbinary/math/NamedAngle as NamedAngleModule
export NamedAngleModule
import org/allbinary/math/PositionStrings as PositionStringsModule
export PositionStringsModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellHistory as GeographicMapCellHistoryModule
export GeographicMapCellHistoryModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/game/layer/RTSLayerLogHelper as RTSLayerLogHelperModule
export RTSLayerLogHelperModule
import org/allbinary/game/layer/PathFindingLayerInterface as PathFindingLayerInterfaceModule
export PathFindingLayerInterfaceModule

type
    RTSLayerSelectedLogHelper* = ref object of RTSLayerLogHelper
        logUtil*: LogUtil
        commonSeps*: CommonSeps
        positionStrings*: PositionStrings
        TRACKTO_TURNTO*: string

proc newRTSLayerSelectedLogHelper*(): RTSLayerSelectedLogHelper
proc getInstance*(t: typedesc[RTSLayerSelectedLogHelper]): RTSLayerSelectedLogHelper {.discardable.}
method setClosestGeographicMapCellHistory*(this: RTSLayerSelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, pathsList: BasicArrayList)
method trackTo*(this: RTSLayerSelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, nextUnvisitedPathGeographicMapCellPosition: GeographicMapCellPosition, dx: int32, dy: int32, reason: string)
method turnTo*(this: RTSLayerSelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, dx: int32, dy: int32, angleInfo: AngleInfo, angle: int32, movementAngle: NamedAngle, evading: bool, targetAngle: int32)
method doneMoving*(this: RTSLayerSelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface)
method closeEnough*(this: RTSLayerSelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface)
method movingLeft*(this: RTSLayerSelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface)
method movingRight*(this: RTSLayerSelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface)
method movingUp*(this: RTSLayerSelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface)
method movingDown*(this: RTSLayerSelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface)
method currentMoveEnded*(this: RTSLayerSelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface)
method evade*(this: RTSLayerSelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface)
method rotateLeft*(this: RTSLayerSelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface)
method rotateRight*(this: RTSLayerSelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface)
method handle*(this: RTSLayerSelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, movementAngle: NamedAngle)
method noRotation*(this: RTSLayerSelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface)
method notOnPath*(this: RTSLayerSelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, geographicMapCellHistory: GeographicMapCellHistory, currentGeographicMapCellPosition: GeographicMapCellPosition, pathList: BasicArrayList)

import org/allbinary/string/CommonLabels as CommonLabelsModule
export CommonLabelsModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule

var RTSLayerSelectedLogHelper_instanceCValue: RTSLayerSelectedLogHelper
var RTSLayerSelectedLogHelper_instanceCSet = false
var RTSLayerSelectedLogHelper_instanceCFailed = false
proc instanceC*(t: typedesc[RTSLayerSelectedLogHelper]): RTSLayerSelectedLogHelper =
    if not RTSLayerSelectedLogHelper_instanceCSet:
        RTSLayerSelectedLogHelper_instanceCSet = true
        try:
            RTSLayerSelectedLogHelper_instanceCValue = newRTSLayerSelectedLogHelper()
        except JException:
            RTSLayerSelectedLogHelper_instanceCFailed = true
            raise
    elif RTSLayerSelectedLogHelper_instanceCFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class RTSLayerSelectedLogHelper")
    RTSLayerSelectedLogHelper_instanceCValue


# Java field initializers run after the base initializer
proc initFieldsRTSLayerSelectedLogHelper(this: RTSLayerSelectedLogHelper) =
    this.logUtil = LogUtil.getInstance()
    this.commonSeps = CommonSeps.getInstance()
    this.positionStrings = PositionStrings.getInstance()
    this.TRACKTO_TURNTO = "trackTo:turnTo"
    discard

proc initRTSLayerSelectedLogHelper*(this: RTSLayerSelectedLogHelper) =
    initRTSLayerLogHelper(this)
    this.initFieldsRTSLayerSelectedLogHelper()

proc newRTSLayerSelectedLogHelper*(): RTSLayerSelectedLogHelper =
    result = jnewNamed(RTSLayerSelectedLogHelper(), "org.allbinary.game.layer.RTSLayerSelectedLogHelper")
    initRTSLayerSelectedLogHelper(result)

proc getInstance*(t: typedesc[RTSLayerSelectedLogHelper]): RTSLayerSelectedLogHelper {.discardable.} =
        return RTSLayerSelectedLogHelper.instanceC

method setClosestGeographicMapCellHistory*(this: RTSLayerSelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, pathsList: BasicArrayList) =
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName())
        stringBuffer.append(this.commonSeps.SPACE)
        stringBuffer.append(CommonLabels.getInstance().START)
        stringBuffer.appendint(pathsList.size())
        stringBuffer.append(" -> ")
        stringBuffer.append(StringUtil.getInstance().toString(pathsList))
        this.logUtil.putF(stringBuffer.toString(), this, "selected: setClosestGeographicMapCellHistory")

method trackTo*(this: RTSLayerSelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, nextUnvisitedPathGeographicMapCellPosition: GeographicMapCellPosition, dx: int32, dy: int32, reason: string) =
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName())
        stringBuffer.append(this.commonSeps.SPACE)
        stringBuffer.append(StringUtil.getInstance().toString(nextUnvisitedPathGeographicMapCellPosition))
        stringBuffer.append(this.positionStrings.DX_LABEL)
        stringBuffer.appendint(dx)
        stringBuffer.append(this.commonSeps.SPACE)
        stringBuffer.append(this.positionStrings.DY_LABEL)
        stringBuffer.appendint(dy)
        stringBuffer.append(this.commonSeps.SPACE)
        stringBuffer.append(reason)
        this.logUtil.putF(stringBuffer.toString(), this, "selected: trackTo")

method turnTo*(this: RTSLayerSelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, dx: int32, dy: int32, angleInfo: AngleInfo, angle: int32, movementAngle: NamedAngle, evading: bool, targetAngle: int32) =
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName())
        stringBuffer.append(" steering - ")
        stringBuffer.append(this.positionStrings.DX_LABEL)
        stringBuffer.appendint(dx)
        stringBuffer.append(this.commonSeps.SPACE)
        stringBuffer.append(this.positionStrings.DY_LABEL)
        stringBuffer.appendint(dy)
        stringBuffer.append(" angle: ")
        stringBuffer.appendint(angle)
        stringBuffer.append(" movementAngle: ")
        stringBuffer.append(movementAngle.name)
        stringBuffer.append(this.commonSeps.FORWARD_SLASH)
        stringBuffer.appendshort(movementAngle.getValue())
        if (not jIsNil(angleInfo)):
            let angleIncrement: int16 = angleInfo.getAngleIncrementInfo().getAngleIncrement()
            stringBuffer.append(" angleIncrement: ")
            stringBuffer.appendshort(angleIncrement)
        stringBuffer.append(" Evading: ")
        stringBuffer.appendboolean(evading)
        this.logUtil.putF(stringBuffer.toString(), this, this.TRACKTO_TURNTO)

method doneMoving*(this: RTSLayerSelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface) =
        this.logUtil.putF(newStringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - done moving 0,0").toString(), this, this.TRACKTO_TURNTO)

method closeEnough*(this: RTSLayerSelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface) =
        this.logUtil.putF(newStringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - close enough").toString(), this, this.TRACKTO_TURNTO)

method movingLeft*(this: RTSLayerSelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface) =
        this.logUtil.putF(newStringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - allow movingLeft").toString(), this, this.TRACKTO_TURNTO)

method movingRight*(this: RTSLayerSelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface) =
        this.logUtil.putF(newStringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - allow movingRight").toString(), this, this.TRACKTO_TURNTO)

method movingUp*(this: RTSLayerSelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface) =
        this.logUtil.putF(newStringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - allow movingUp").toString(), this, this.TRACKTO_TURNTO)

method movingDown*(this: RTSLayerSelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface) =
        this.logUtil.putF(newStringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - allow movingDown").toString(), this, this.TRACKTO_TURNTO)

method currentMoveEnded*(this: RTSLayerSelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface) =
        this.logUtil.putF(newStringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - correct angle, but movement not needed for current deltas so reseting movement angle").toString(), this, this.TRACKTO_TURNTO)

method evade*(this: RTSLayerSelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface) =
        this.logUtil.putF(newStringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - evade").toString(), this, this.TRACKTO_TURNTO)

method rotateLeft*(this: RTSLayerSelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface) =
        this.logUtil.putF(newStringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - rotating left").toString(), this, this.TRACKTO_TURNTO)

method rotateRight*(this: RTSLayerSelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface) =
        this.logUtil.putF(newStringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - rotating right").toString(), this, this.TRACKTO_TURNTO)

method handle*(this: RTSLayerSelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, movementAngle: NamedAngle) =
        this.logUtil.putF(newStringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - movementAngle: ").append(movementAngle.name).append(this.commonSeps.FORWARD_SLASH).appendshort(movementAngle.getValue()).toString(), this, this.TRACKTO_TURNTO)

method noRotation*(this: RTSLayerSelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface) =
        this.logUtil.putF(newStringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - Do not rotate").toString(), this, this.TRACKTO_TURNTO)

method notOnPath*(this: RTSLayerSelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, geographicMapCellHistory: GeographicMapCellHistory, currentGeographicMapCellPosition: GeographicMapCellPosition, pathList: BasicArrayList) =
        let stringUtil: StringUtil = StringUtil.getInstance()
        this.logUtil.putF(newStringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(CommonSeps.getInstance().SPACE).appendint(geographicMapCellHistory.getTotalVisited()).append(CommonSeps.getInstance().SPACE).append(stringUtil.toString(currentGeographicMapCellPosition)).append(" - trying to move but not on path: ").append(stringUtil.toString(pathList)).toString(), this, "turnTo")

when defined(jStaticCheck):
    proc jStaticCheckRTSLayerSelectedLogHelper() {.used.} =
        discard RTSLayerSelectedLogHelper.getInstance()
        discard RTSLayerSelectedLogHelper.instanceC


when defined(jClinits):
    proc jclinitRTSLayerSelectedLogHelper*() =
        discard RTSLayerSelectedLogHelper.instanceC


when declared(newRTSLayerSelectedLogHelperHook0):
    newRTSLayerSelectedLogHelperHook0 = proc (): RTSLayerLogHelper = newRTSLayerSelectedLogHelper()

