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
import java/lang/Long as LongModule
export LongModule
import android/view/View as ViewModule
export ViewModule
import org/allbinary/android/view/BaseViewWrapper as BaseViewWrapperModule
export BaseViewWrapperModule
import org/allbinary/canvas/BaseGameStatistics as BaseGameStatisticsModule
export BaseGameStatisticsModule

type
    AndroidGameStatistics* = ref object of BaseGameStatistics
        view*: BaseViewWrapper
        totalOnDraws*: int64
        ANDROID_STRING_ARRAY*: JArray[string]
        TOTAL_ONDRAWS*: string
        ONDRAWS_RATE*: string

proc newAndroidGameStatistics*(): AndroidGameStatistics
proc initAndroidGameStatistics*(this: AndroidGameStatistics)
method initView*(this: AndroidGameStatistics, view: View) {.base.}
method process*(this: AndroidGameStatistics)
method nextOnDraw*(this: AndroidGameStatistics) {.base.}
method toStringArray*(this: AndroidGameStatistics): JArray[string] {.discardable.}
method toString*(this: AndroidGameStatistics): string {.discardable.}

import org/allbinary/android/view/ViewWrapper as ViewWrapperModule
export ViewWrapperModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule


# Java field initializers run after the base initializer
proc initFieldsAndroidGameStatistics(this: AndroidGameStatistics) =
    this.view = BaseViewWrapper.NULL_VIEW_WRAPPER
    this.totalOnDraws = 0
    this.ANDROID_STRING_ARRAY = newJArray[system.string](14, "")
    this.TOTAL_ONDRAWS = " Total onDraws: "
    this.ONDRAWS_RATE = " onDraws(/10) Sec: "
    discard

proc initAndroidGameStatistics*(this: AndroidGameStatistics) =
        initBaseGameStatistics(this)
        this.initFieldsAndroidGameStatistics()
        let stringUtil: StringUtil = StringUtil.getInstance()
        block:
            var index: int32 = 0
            while index < this.ANDROID_STRING_ARRAY.length:
                defer: index = index +% 1
                this.ANDROID_STRING_ARRAY[index] = stringUtil.EMPTY_STRING

proc newAndroidGameStatistics*(): AndroidGameStatistics =
    result = jnewNamed(AndroidGameStatistics(), "org.allbinary.canvas.AndroidGameStatistics")
    initAndroidGameStatistics(result)

method initView*(this: AndroidGameStatistics, view: View) {.base.} =
        jSuperStatement(procCall(BaseGameStatistics(this).init()))
        this.view = newViewWrapper(view)
        this.totalOnDraws = 0'i64

method process*(this: AndroidGameStatistics) =
        this.view.postInvalidate()

method nextOnDraw*(this: AndroidGameStatistics) {.base.} =
        this.totalOnDraws = this.totalOnDraws +% 1

method toStringArray*(this: AndroidGameStatistics): JArray[string] {.discardable.} =
        let stringArray: JArray[string] = procCall(BaseGameStatistics(this).toStringArray())
        block:
            var index: int32 = 0
            while index < stringArray.length:
                defer: index = index +% 1
                this.ANDROID_STRING_ARRAY[index] = stringArray[index]
        var totalTime: int64 = this.getTimeDelayHelper().getElapsed(this.gameTickTimeDelayHelper.startTime)
        totalTime = (totalTime div 10000'i64)
        this.ANDROID_STRING_ARRAY[10] = this.TOTAL_ONDRAWS
        this.ANDROID_STRING_ARRAY[11] = jstr(this.totalOnDraws)
        this.ANDROID_STRING_ARRAY[12] = this.ONDRAWS_RATE
        this.ANDROID_STRING_ARRAY[13] = jstr(this.totalOnDraws div totalTime)
        return this.ANDROID_STRING_ARRAY

method toString*(this: AndroidGameStatistics): string {.discardable.} =
        var totalTime: int64 = this.getTimeDelayHelper().getElapsed(this.gameTickTimeDelayHelper.startTime)
        totalTime = (totalTime div 1000'i64)
        if totalTime > 0'i64:
            let stringBuffer: StringMaker = newStringMaker()
            stringBuffer.append(procCall(BaseGameStatistics(this).toStringAt(totalTime)))
            if this.totalOnDraws > 0'i64:
                stringBuffer.append(this.TOTAL_ONDRAWS)
                stringBuffer.append(jstr(this.totalOnDraws))
                stringBuffer.append(this.ONDRAWS_RATE)
                let drawsOverTime: string = jstr(this.totalOnDraws div totalTime)
                stringBuffer.append(drawsOverTime)
            return stringBuffer.toString()
        else:
            return this.NOT

when declared(newAndroidGameStatisticsHook0):
    newAndroidGameStatisticsHook0 = proc (): BaseGameStatistics = newAndroidGameStatistics()

