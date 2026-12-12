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
# package org.allbinary.game.layer.waypoint

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/game/layer/PathFindingLayerInterface as PathFindingLayerInterfaceModule
export PathFindingLayerInterfaceModule
import org/allbinary/game/layer/WaypointBehaviorBase as WaypointBehaviorBaseModule
export WaypointBehaviorBaseModule
import org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer as CollidableDestroyableDamageableLayerModule
export CollidableDestroyableDamageableLayerModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/game/layer/waypoint/WaypointLogHelper as WaypointLogHelperModule
export WaypointLogHelperModule

type
    WaypointSelectedLogHelper* = ref object of WaypointLogHelper
        logUtil*: LogUtil
        commonSeps*: CommonSeps
        stringUtil*: StringUtil

proc newWaypointSelectedLogHelper*(): WaypointSelectedLogHelper
proc getInstance*(t: typedesc[WaypointSelectedLogHelper]): WaypointSelectedLogHelper {.discardable.}
method onWaypointEvent*(this: WaypointSelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, advancedRTSGameLayer: PathFindingLayerInterface)
method addWaypointFromBuilding*(this: WaypointSelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, advancedRTSGameLayer: PathFindingLayerInterface)
method addWaypointFromBuildingList*(this: WaypointSelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, advancedRTSGameLayer: PathFindingLayerInterface, list: BasicArrayList)
method insertWaypoint*(this: WaypointSelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, index: int32, rtsLayer: CollidableDestroyableDamageableLayer, waypointName: string)
method insertWaypointList*(this: WaypointSelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, index: int32, rtsLayer: CollidableDestroyableDamageableLayer, waypointName: string, list: BasicArrayList)
method setRandomGeographicMapCellHistoryList*(this: WaypointSelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, pathsList: BasicArrayList)
method moveAwayFromBuilding*(this: WaypointSelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface)
method needToMove*(this: WaypointSelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, unitWaypointBehavior: WaypointBehaviorBase)
method setRandomGeographicMapCellHistory*(this: WaypointSelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface)
method setCurrentPathGeographicMapCellPosition*(this: WaypointSelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, existingCurrentPathGeographicMapCellPosition: GeographicMapCellPosition, currentPathGeographicMapCellPosition: GeographicMapCellPosition)
method setNextUnvisitedPathGeographicMapCellPosition*(this: WaypointSelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, existingNextUnvisitedPathGeographicMapCellPosition: GeographicMapCellPosition, nextUnvisitedPathGeographicMapCellPosition: GeographicMapCellPosition)

import org/allbinary/string/CommonLabels as CommonLabelsModule
export CommonLabelsModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule

var WaypointSelectedLogHelper_instanceCValue: WaypointSelectedLogHelper
var WaypointSelectedLogHelper_instanceCSet = false
var WaypointSelectedLogHelper_instanceCFailed = false
proc instanceC*(t: typedesc[WaypointSelectedLogHelper]): WaypointSelectedLogHelper =
    if not WaypointSelectedLogHelper_instanceCSet:
        WaypointSelectedLogHelper_instanceCSet = true
        try:
            WaypointSelectedLogHelper_instanceCValue = newWaypointSelectedLogHelper()
        except JException:
            WaypointSelectedLogHelper_instanceCFailed = true
            raise
    elif WaypointSelectedLogHelper_instanceCFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class WaypointSelectedLogHelper")
    WaypointSelectedLogHelper_instanceCValue


# Java field initializers run after the base initializer
proc initFieldsWaypointSelectedLogHelper(this: WaypointSelectedLogHelper) =
    this.logUtil = LogUtil.getInstance()
    this.commonSeps = CommonSeps.getInstance()
    this.stringUtil = StringUtil.getInstance()
    discard

proc initWaypointSelectedLogHelper*(this: WaypointSelectedLogHelper) =
    initWaypointLogHelper(this)
    this.initFieldsWaypointSelectedLogHelper()

proc newWaypointSelectedLogHelper*(): WaypointSelectedLogHelper =
    result = jnewNamed(WaypointSelectedLogHelper(), "org.allbinary.game.layer.waypoint.WaypointSelectedLogHelper")
    initWaypointSelectedLogHelper(result)

proc getInstance*(t: typedesc[WaypointSelectedLogHelper]): WaypointSelectedLogHelper {.discardable.} =
        return WaypointSelectedLogHelper.instanceC

method onWaypointEvent*(this: WaypointSelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, advancedRTSGameLayer: PathFindingLayerInterface) =
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName())
        stringBuffer.append(" onWaypointEvent: ")
        stringBuffer.append(advancedRTSGameLayer.getName())
        if (not jIsNil(advancedRTSGameLayer.getParentLayer())):
            stringBuffer.append(" With Parent: ")
            stringBuffer.append(advancedRTSGameLayer.getParentLayer().getName())
        this.logUtil.putF(stringBuffer.toString(), this, "onWaypointEvent")

method addWaypointFromBuilding*(this: WaypointSelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, advancedRTSGameLayer: PathFindingLayerInterface) =
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName())
        stringBuffer.append(" Adding Waypoint: ")
        stringBuffer.append(advancedRTSGameLayer.getName())
        if (not jIsNil(advancedRTSGameLayer.getParentLayer())):
            stringBuffer.append(" With Parent: ")
            stringBuffer.append(advancedRTSGameLayer.getParentLayer().getName())
        this.logUtil.putF(stringBuffer.toString(), this, "selected: onWaypointEvent")

method addWaypointFromBuildingList*(this: WaypointSelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, advancedRTSGameLayer: PathFindingLayerInterface, list: BasicArrayList) =
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName())
        stringBuffer.append(" Waypoints: ")
        stringBuffer.append(this.stringUtil.toString(list))
        this.logUtil.putF(stringBuffer.toString(), this, "selected: onWaypointEvent")

method insertWaypoint*(this: WaypointSelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, index: int32, rtsLayer: CollidableDestroyableDamageableLayer, waypointName: string) =
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName())
        stringBuffer.append(this.commonSeps.SPACE)
        stringBuffer.append(waypointName)
        stringBuffer.append(" Insert: ")
        stringBuffer.append(rtsLayer.getName())
        stringBuffer.append(" for Waypoint: ")
        this.logUtil.putF(stringBuffer.toString(), this, "selected: insertWaypoint")

method insertWaypointList*(this: WaypointSelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, index: int32, rtsLayer: CollidableDestroyableDamageableLayer, waypointName: string, list: BasicArrayList) =
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName())
        stringBuffer.append(this.commonSeps.SPACE)
        stringBuffer.append(waypointName)
        stringBuffer.append(" Insert: ")
        stringBuffer.append(rtsLayer.getName())
        stringBuffer.append(" Waypoints: ")
        stringBuffer.append(this.stringUtil.toString(list))
        this.logUtil.putF(stringBuffer.toString(), this, "selected: insertWaypoint")

method setRandomGeographicMapCellHistoryList*(this: WaypointSelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, pathsList: BasicArrayList) =
        let size: int32 = pathsList.size()
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName())
        stringBuffer.append(this.commonSeps.SPACE)
        stringBuffer.append(CommonLabels.getInstance().START)
        stringBuffer.appendint(size)
        stringBuffer.append(" -> ")
        stringBuffer.append(this.stringUtil.toString(pathsList))
        this.logUtil.putF(stringBuffer.toString(), this, "selected: setRandomGeographicMapCellHistory")

method moveAwayFromBuilding*(this: WaypointSelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface) =
        this.logUtil.putF(newStringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" Trying to move away from building").toString(), this, "selected: moveAwayFromBuilding")

method needToMove*(this: WaypointSelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, unitWaypointBehavior: WaypointBehaviorBase) =
        this.logUtil.putF(newStringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(unitWaypointBehavior.getMovementLogicAsString()).toString(), this, "needToMove")

method setRandomGeographicMapCellHistory*(this: WaypointSelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface) =
        this.logUtil.putF(newStringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" pathsList is null").toString(), this, "setRandomGeographicMapCellHistory")

method setCurrentPathGeographicMapCellPosition*(this: WaypointSelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, existingCurrentPathGeographicMapCellPosition: GeographicMapCellPosition, currentPathGeographicMapCellPosition: GeographicMapCellPosition) =
        if (jIsNil(existingCurrentPathGeographicMapCellPosition)):
            this.logUtil.putF(newStringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" currentPathGeographicMapCellPosition: ").append(this.stringUtil.toString(currentPathGeographicMapCellPosition)).toString(), this, "setCurrentPathGeographicMapCellPosition")

method setNextUnvisitedPathGeographicMapCellPosition*(this: WaypointSelectedLogHelper, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, existingNextUnvisitedPathGeographicMapCellPosition: GeographicMapCellPosition, nextUnvisitedPathGeographicMapCellPosition: GeographicMapCellPosition) =
        if existingNextUnvisitedPathGeographicMapCellPosition != nextUnvisitedPathGeographicMapCellPosition:
            this.logUtil.putF(newStringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" nextUnvisitedPathGeographicMapCellPosition: ").append(this.stringUtil.toString(nextUnvisitedPathGeographicMapCellPosition)).toString(), this, "setNextUnvisitedPathGeographicMapCellPosition")

when defined(jStaticCheck):
    proc jStaticCheckWaypointSelectedLogHelper() {.used.} =
        discard WaypointSelectedLogHelper.getInstance()
        discard WaypointSelectedLogHelper.instanceC


when defined(jClinits):
    proc jclinitWaypointSelectedLogHelper*() =
        discard WaypointSelectedLogHelper.instanceC


when declared(newWaypointSelectedLogHelperHook0):
    newWaypointSelectedLogHelperHook0 = proc (): WaypointLogHelper = newWaypointSelectedLogHelper()

