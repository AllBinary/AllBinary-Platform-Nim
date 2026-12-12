#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2003 AllBinary 
   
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
import java/lang/Thread as ThreadModule
export ThreadModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/game/layer/WaypointPathRunnableBase as WaypointPathRunnableBaseModule
export WaypointPathRunnableBaseModule

type
    WaypointPathRunnable* = ref object of WaypointPathRunnableBase
        logUtil*: LogUtil

proc newWaypointPathRunnable*(): WaypointPathRunnable
proc initWaypointPathRunnable*(this: WaypointPathRunnable)
method run*(this: WaypointPathRunnable)
method isDone*(this: WaypointPathRunnable): bool {.discardable.}

import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule
import org/allbinary/game/layer/WaypointBehaviorBase as WaypointBehaviorBaseModule
export WaypointBehaviorBaseModule


# Java field initializers run after the base initializer
proc initFieldsWaypointPathRunnable(this: WaypointPathRunnable) =
    this.logUtil = LogUtil.getInstance()
    discard

proc initWaypointPathRunnable*(this: WaypointPathRunnable) =
        initWaypointPathRunnableBase(this)
        this.initFieldsWaypointPathRunnable()
        discard

proc newWaypointPathRunnable*(): WaypointPathRunnable =
    result = jnewNamed(WaypointPathRunnable(), "org.allbinary.game.layer.WaypointPathRunnable")
    initWaypointPathRunnable(result)

method run*(this: WaypointPathRunnable) =
        try:
            this.pathFindingLayer.getWaypointRunnableLogHelper().start(this.pathFindingLayer)
            let waypointBehavior: WaypointBehaviorBase = this.pathFindingLayer.getWaypointBehavior()
            let geographicMapCellPosition: GeographicMapCellPosition = this.pathFindingLayer.getCurrentGeographicMapCellPosition()
            if (jIsNil(geographicMapCellPosition)):
                raise newJException("Exception", "Should never be running here")
            waypointBehavior.setWaypointPathsList(this.targetPathFindingLayer.getWaypointBehavior().getWaypoint().getPathsListRunnable(geographicMapCellPosition))
            this.pathFindingLayer.getWaypointRunnableLogHelper().`end`(this.pathFindingLayer)
            JThread.sleep(15'i64 +% (this.priorityP *% 2))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e)
            this.setRunning(false)

method isDone*(this: WaypointPathRunnable): bool {.discardable.} =
        return true

when declared(newWaypointPathRunnableHook0):
    newWaypointPathRunnableHook0 = proc (): WaypointPathRunnableBase = newWaypointPathRunnable()

