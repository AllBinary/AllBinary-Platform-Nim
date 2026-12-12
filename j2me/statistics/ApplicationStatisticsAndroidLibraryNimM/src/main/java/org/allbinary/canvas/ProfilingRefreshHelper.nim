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
# package org.allbinary.canvas

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/System as SystemModule
export SystemModule
import java/lang/Integer as IntegerModule
export IntegerModule
import android/view/View as ViewModule
export ViewModule
import org/allbinary/canvas/AndroidGameStatistics as AndroidGameStatisticsModule
export AndroidGameStatisticsModule

type
    ProfilingRefreshHelper* = ref object of AndroidGameStatistics
        firstTime*: bool
        bestFrameProcessingTime*: int32
        worstFrameProcessingTime*: int32
        frameProcessingTimeElapsed*: int64

proc newProfilingRefreshHelper*(): ProfilingRefreshHelper
proc initProfilingRefreshHelper*(this: ProfilingRefreshHelper)
proc getInstance*(t: typedesc[ProfilingRefreshHelper]): AndroidGameStatistics {.discardable.}
method initView*(this: ProfilingRefreshHelper, view: View)
method nextFrame*(this: ProfilingRefreshHelper)
method toString*(this: ProfilingRefreshHelper): string {.discardable.}

import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule

var ProfilingRefreshHelper_instanceValue: ProfilingRefreshHelper
var ProfilingRefreshHelper_instanceSet = false
var ProfilingRefreshHelper_instanceFailed = false
proc instance*(t: typedesc[ProfilingRefreshHelper]): ProfilingRefreshHelper =
    if not ProfilingRefreshHelper_instanceSet:
        ProfilingRefreshHelper_instanceSet = true
        try:
            ProfilingRefreshHelper_instanceValue = newProfilingRefreshHelper()
        except JException:
            ProfilingRefreshHelper_instanceFailed = true
            raise
    elif ProfilingRefreshHelper_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ProfilingRefreshHelper")
    ProfilingRefreshHelper_instanceValue


# Java field initializers run after the base initializer
proc initFieldsProfilingRefreshHelper(this: ProfilingRefreshHelper) =
    this.firstTime = true
    this.bestFrameProcessingTime = 0
    this.worstFrameProcessingTime = 0
    this.frameProcessingTimeElapsed = 0
    discard

proc getInstance*(t: typedesc[ProfilingRefreshHelper]): AndroidGameStatistics {.discardable.} =
        return ProfilingRefreshHelper.instance

proc initProfilingRefreshHelper*(this: ProfilingRefreshHelper) =
        initAndroidGameStatistics(this)
        this.initFieldsProfilingRefreshHelper()
        discard

proc newProfilingRefreshHelper*(): ProfilingRefreshHelper =
    result = jnewNamed(ProfilingRefreshHelper(), "org.allbinary.canvas.ProfilingRefreshHelper")
    initProfilingRefreshHelper(result)

method initView*(this: ProfilingRefreshHelper, view: View) =
        jSuperStatement(procCall(AndroidGameStatistics(this).initView(view)))
        this.frameProcessingTimeElapsed = this.getTimeDelayHelper().getStartTime()
        this.bestFrameProcessingTime = Integer.MAX_VALUE
        this.worstFrameProcessingTime = 0

method nextFrame*(this: ProfilingRefreshHelper) =
        this.frameProcessingTimeElapsed = jCurrentTimeMillis() -% this.frameProcessingTimeElapsed
        if this.firstTime != true:
            if this.frameProcessingTimeElapsed > int64(this.worstFrameProcessingTime):
                this.worstFrameProcessingTime = jToInt32(this.frameProcessingTimeElapsed)
            if this.frameProcessingTimeElapsed < int64(this.bestFrameProcessingTime):
                this.bestFrameProcessingTime = jToInt32(this.frameProcessingTimeElapsed)
        else:
            this.firstTime = false
        jSuperStatement(procCall(AndroidGameStatistics(this).nextFrame()))

method toString*(this: ProfilingRefreshHelper): string {.discardable.} =
        return newStringMaker().append(procCall(AndroidGameStatistics(this).toString())).append(" Worst: ").appendint(this.worstFrameProcessingTime).append(" Best: ").appendint(this.bestFrameProcessingTime).toString()

when defined(jStaticCheck):
    proc jStaticCheckProfilingRefreshHelper() {.used.} =
        discard ProfilingRefreshHelper.getInstance()
        discard ProfilingRefreshHelper.instance


when defined(jClinits):
    proc jclinitProfilingRefreshHelper*() =
        discard ProfilingRefreshHelper.instance


when declared(newProfilingRefreshHelperHook0):
    newProfilingRefreshHelperHook0 = proc (): AndroidGameStatistics = newProfilingRefreshHelper()

