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
import java/lang/Runnable as RunnableModule
export RunnableModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/media/graphics/geography/pathfinding/MultipassState as MultipassStateModule
export MultipassStateModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/util/BasicArrayListUtil as BasicArrayListUtilModule
export BasicArrayListUtilModule
import org/allbinary/game/layer/FirstRunnable as FirstRunnableModule
export FirstRunnableModule
import org/allbinary/game/layer/SecondRunnable as SecondRunnableModule
export SecondRunnableModule
import org/allbinary/game/layer/EndRunnable as EndRunnableModule
export EndRunnableModule
import org/allbinary/game/layer/MultipassWaypointPathRunnable_Anon_ALREADY_ENDED_RUNNABLE_1 as MultipassWaypointPathRunnable_Anon_ALREADY_ENDED_RUNNABLE_1Module
export MultipassWaypointPathRunnable_Anon_ALREADY_ENDED_RUNNABLE_1Module
import org/allbinary/game/layer/WaypointPathRunnableBase as WaypointPathRunnableBaseModule
export WaypointPathRunnableBaseModule

type
    MultipassWaypointPathRunnable* = ref object of WaypointPathRunnableBase
        logUtil*: LogUtil
        basicArrayListUtil*: BasicArrayListUtil
        multipassState*: MultipassState
        done*: bool
        list*: BasicArrayList
        pathFindingInfo*: JObject
        FIRST_RUNNABLE*: Runnable
        SECOND_RUNNABLE*: Runnable
        END_RUNNABLE*: Runnable
        ALREADY_ENDED_RUNNABLE*: Runnable
        currentPassRunnable*: Runnable

proc newMultipassWaypointPathRunnable*(): MultipassWaypointPathRunnable
proc initMultipassWaypointPathRunnable*(this: MultipassWaypointPathRunnable)
method setRunning*(this: MultipassWaypointPathRunnable, isRunning: bool)
method run*(this: MultipassWaypointPathRunnable)
method reset2*(this: MultipassWaypointPathRunnable)
method finish*(this: MultipassWaypointPathRunnable)
method isDone*(this: MultipassWaypointPathRunnable): bool {.discardable.}
method reset*(this: MultipassWaypointPathRunnable)
method processFirstRunnable*(this: MultipassWaypointPathRunnable)
method processSecondRunnable*(this: MultipassWaypointPathRunnable)
method processEndRunnable*(this: MultipassWaypointPathRunnable)

import org/allbinary/logic/NullUtil as NullUtilModule
export NullUtilModule
import org/allbinary/thread/ARunnable as ARunnableModule
export ARunnableModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule
import org/allbinary/media/graphics/geography/pathfinding/PathFindingInfo as PathFindingInfoModule
export PathFindingInfoModule
import org/allbinary/game/layer/WaypointBehaviorBase as WaypointBehaviorBaseModule
export WaypointBehaviorBaseModule


# Java field initializers run after the base initializer
proc initFieldsMultipassWaypointPathRunnable(this: MultipassWaypointPathRunnable) =
    this.logUtil = LogUtil.getInstance()
    this.basicArrayListUtil = BasicArrayListUtil.getInstance()
    this.multipassState = newMultipassState()
    this.done = false
    this.list = this.basicArrayListUtil.getImmutableInstance()
    this.pathFindingInfo = NullUtil.getInstance().NULL_OBJECT
    this.FIRST_RUNNABLE = newFirstRunnable(this, this)
    this.SECOND_RUNNABLE = newSecondRunnable(this, this)
    this.END_RUNNABLE = newEndRunnable(this, this)
    this.ALREADY_ENDED_RUNNABLE = newMultipassWaypointPathRunnable_Anon_ALREADY_ENDED_RUNNABLE_1()
    this.currentPassRunnable = this.FIRST_RUNNABLE
    discard

proc initMultipassWaypointPathRunnable*(this: MultipassWaypointPathRunnable) =
        initWaypointPathRunnableBase(this)
        this.initFieldsMultipassWaypointPathRunnable()
        discard

proc newMultipassWaypointPathRunnable*(): MultipassWaypointPathRunnable =
    result = jnewNamed(MultipassWaypointPathRunnable(), "org.allbinary.game.layer.MultipassWaypointPathRunnable")
    initMultipassWaypointPathRunnable(result)

method setRunning*(this: MultipassWaypointPathRunnable, isRunning: bool) =
        this.runningP = isRunning
        if this.runningP:
            this.reset()
            this.done = false

method run*(this: MultipassWaypointPathRunnable) =
        let logUtil: LogUtil = LogUtil.getInstance()
        try:
            this.currentPassRunnable.run()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e)
            this.setRunning(false)

method reset2*(this: MultipassWaypointPathRunnable) =
        this.multipassState.step = 0
        this.multipassState.iteration = 0
        this.multipassState.iteration2 = 0
        this.pathFindingInfo = NullUtil.getInstance().NULL_OBJECT

method finish*(this: MultipassWaypointPathRunnable) =
        this.reset2()
        this.currentPassRunnable = this.ALREADY_ENDED_RUNNABLE
        this.done = true

method isDone*(this: MultipassWaypointPathRunnable): bool {.discardable.} =
        return this.done

method reset*(this: MultipassWaypointPathRunnable) =
        this.reset2()
        this.currentPassRunnable = this.FIRST_RUNNABLE
        this.done = false

method processFirstRunnable*(this: MultipassWaypointPathRunnable) =
        try:
            this.pathFindingLayer.getWaypointRunnableLogHelper().start(this.pathFindingLayer)
            this.reset2()
            let geographicMapCellPosition: GeographicMapCellPosition = this.pathFindingLayer.getCurrentGeographicMapCellPosition()
            if (jIsNil(geographicMapCellPosition)):
                raise newJException("Exception", "Should never be running here")
            this.pathFindingInfo = this.targetPathFindingLayer.getWaypointBehavior().getWaypoint().getPathFindingInfo(geographicMapCellPosition)
            let localPathFindingInfo: PathFindingInfo = PathFindingInfo(JObject(this.pathFindingInfo))
            this.list = this.targetPathFindingLayer.getWaypointBehavior().getWaypoint().getPathsList(geographicMapCellPosition, localPathFindingInfo, this.multipassState)
            if (not jSame(this.list, this.basicArrayListUtil.getImmutableInstance())):
                this.END_RUNNABLE.run()
                discard
            else:
                this.currentPassRunnable = this.SECOND_RUNNABLE
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e)
            this.setRunning(false)
            this.finish()

method processSecondRunnable*(this: MultipassWaypointPathRunnable) =
        try:
            let geographicMapCellPosition: GeographicMapCellPosition = this.pathFindingLayer.getCurrentGeographicMapCellPosition()
            let localPathFindingInfo: PathFindingInfo = PathFindingInfo(JObject(this.pathFindingInfo))
            this.list = this.targetPathFindingLayer.getWaypointBehavior().getWaypoint().getPathsList(geographicMapCellPosition, localPathFindingInfo, this.multipassState)
            if (not jSame(this.list, this.basicArrayListUtil.getImmutableInstance())):
                this.END_RUNNABLE.run()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e)
            this.setRunning(false)
            this.finish()

method processEndRunnable*(this: MultipassWaypointPathRunnable) =
        try:
            let waypointBehavior: WaypointBehaviorBase = this.pathFindingLayer.getWaypointBehavior()
            waypointBehavior.setWaypointPathsList(this.list)
            this.pathFindingLayer.getWaypointRunnableLogHelper().`end`(this.pathFindingLayer)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e)
            this.setRunning(false)
        this.finish()

when declared(newMultipassWaypointPathRunnableHook0):
    newMultipassWaypointPathRunnableHook0 = proc (): WaypointPathRunnableBase = newMultipassWaypointPathRunnable()

