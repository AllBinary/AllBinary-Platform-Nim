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
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/game/layer/waypoint/WaypointRunnableLogHelper as WaypointRunnableLogHelperModule
export WaypointRunnableLogHelperModule

type
    WaypointRunnableSelectedLogHelper* = ref object of WaypointRunnableLogHelper
        logUtil*: LogUtil
        commonStrings*: CommonStrings

proc newWaypointRunnableSelectedLogHelper*(): WaypointRunnableSelectedLogHelper
proc getInstance*(t: typedesc[WaypointRunnableSelectedLogHelper]): WaypointRunnableSelectedLogHelper {.discardable.}
method start*(this: WaypointRunnableSelectedLogHelper, pathFindingLayerInterface: PathFindingLayerInterface)
method `end`*(this: WaypointRunnableSelectedLogHelper, pathFindingLayerInterface: PathFindingLayerInterface)

import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule

var WaypointRunnableSelectedLogHelper_instanceCValue: WaypointRunnableSelectedLogHelper
var WaypointRunnableSelectedLogHelper_instanceCSet = false
var WaypointRunnableSelectedLogHelper_instanceCFailed = false
proc instanceC*(t: typedesc[WaypointRunnableSelectedLogHelper]): WaypointRunnableSelectedLogHelper =
    if not WaypointRunnableSelectedLogHelper_instanceCSet:
        WaypointRunnableSelectedLogHelper_instanceCSet = true
        try:
            WaypointRunnableSelectedLogHelper_instanceCValue = newWaypointRunnableSelectedLogHelper()
        except JException:
            WaypointRunnableSelectedLogHelper_instanceCFailed = true
            raise
    elif WaypointRunnableSelectedLogHelper_instanceCFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class WaypointRunnableSelectedLogHelper")
    WaypointRunnableSelectedLogHelper_instanceCValue


# Java field initializers run after the base initializer
proc initFieldsWaypointRunnableSelectedLogHelper(this: WaypointRunnableSelectedLogHelper) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    discard

proc initWaypointRunnableSelectedLogHelper*(this: WaypointRunnableSelectedLogHelper) =
    initWaypointRunnableLogHelper(this)
    this.initFieldsWaypointRunnableSelectedLogHelper()

proc newWaypointRunnableSelectedLogHelper*(): WaypointRunnableSelectedLogHelper =
    result = jnewNamed(WaypointRunnableSelectedLogHelper(), "org.allbinary.game.layer.waypoint.WaypointRunnableSelectedLogHelper")
    initWaypointRunnableSelectedLogHelper(result)

proc getInstance*(t: typedesc[WaypointRunnableSelectedLogHelper]): WaypointRunnableSelectedLogHelper {.discardable.} =
        return WaypointRunnableSelectedLogHelper.instanceC

method start*(this: WaypointRunnableSelectedLogHelper, pathFindingLayerInterface: PathFindingLayerInterface) =
        this.logUtil.putF(newStringMaker().append(pathFindingLayerInterface.getName()).append(this.commonStrings.START_RUNNABLE).toString(), this, this.commonStrings.RUN)

method `end`*(this: WaypointRunnableSelectedLogHelper, pathFindingLayerInterface: PathFindingLayerInterface) =
        this.logUtil.putF(newStringMaker().append(pathFindingLayerInterface.getName()).append(this.commonStrings.END_RUNNABLE).toString(), this, this.commonStrings.RUN)

when defined(jStaticCheck):
    proc jStaticCheckWaypointRunnableSelectedLogHelper() {.used.} =
        discard WaypointRunnableSelectedLogHelper.getInstance()
        discard WaypointRunnableSelectedLogHelper.instanceC


when defined(jClinits):
    proc jclinitWaypointRunnableSelectedLogHelper*() =
        discard WaypointRunnableSelectedLogHelper.instanceC


when declared(newWaypointRunnableSelectedLogHelperHook0):
    newWaypointRunnableSelectedLogHelperHook0 = proc (): WaypointRunnableLogHelper = newWaypointRunnableSelectedLogHelper()

