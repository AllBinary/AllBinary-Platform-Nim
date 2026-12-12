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
# package org.allbinary.graphics.canvas.transition.progress

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import android/app/Activity as ActivityModule
export ActivityModule
import org/allbinary/graphics/canvas/transition/progress/ProgressRunnable as ProgressRunnableModule
export ProgressRunnableModule
import org/allbinary/graphics/canvas/transition/progress/ProgressCanvas as ProgressCanvasModule
export ProgressCanvasModule

type
    ShowTitleProgressBarRunnable* = ref object of ProgressRunnable
        logUtil*: LogUtil
        FADE_IN_HALF*: JArray[int32]

proc newShowTitleProgressBarRunnable*(midletActivity: Activity, progressCanvas: ProgressCanvas): ShowTitleProgressBarRunnable
proc initShowTitleProgressBarRunnable*(this: ShowTitleProgressBarRunnable, midletActivity: Activity, progressCanvas: ProgressCanvas)
method run*(this: ShowTitleProgressBarRunnable)

import org/allbinary/animation/transition/TransistionTypes as TransistionTypesModule
export TransistionTypesModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule


# Java field initializers run after the base initializer
proc initFieldsShowTitleProgressBarRunnable(this: ShowTitleProgressBarRunnable) =
    this.logUtil = LogUtil.getInstance()
    this.FADE_IN_HALF = newJArrayFrom[int32]([int32(TransistionTypes.getInstance().FADE_IN_TO_HALF_ALPHA), int32(TransistionTypes.getInstance().FADE_IN_FROM_HALF_ALPHA)])
    discard

proc initShowTitleProgressBarRunnable*(this: ShowTitleProgressBarRunnable, midletActivity: Activity, progressCanvas: ProgressCanvas) =
        initProgressRunnable(this, midletActivity, progressCanvas)
        this.initFieldsShowTitleProgressBarRunnable()

proc newShowTitleProgressBarRunnable*(midletActivity: Activity, progressCanvas: ProgressCanvas): ShowTitleProgressBarRunnable =
    result = jnewNamed(ShowTitleProgressBarRunnable(), "org.allbinary.graphics.canvas.transition.progress.ShowTitleProgressBarRunnable")
    initShowTitleProgressBarRunnable(result, midletActivity, progressCanvas)

method run*(this: ShowTitleProgressBarRunnable) =
        try:
            this.midletActivity.onShowProgress(false, this.FADE_IN_HALF)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e)

when declared(newShowTitleProgressBarRunnableHook2):
    newShowTitleProgressBarRunnableHook2 = proc (midletActivity: Activity, progressCanvas: ProgressCanvas): ProgressRunnable = newShowTitleProgressBarRunnable(midletActivity, progressCanvas)

