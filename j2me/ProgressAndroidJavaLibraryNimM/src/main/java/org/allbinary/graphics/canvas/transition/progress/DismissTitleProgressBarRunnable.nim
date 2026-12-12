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
    DismissTitleProgressBarRunnable* = ref object of ProgressRunnable
        logUtil*: LogUtil
        ZOOM_OUT_AND_IN*: JArray[int32]

proc newDismissTitleProgressBarRunnable*(midletActivity: Activity, progressCanvas: ProgressCanvas): DismissTitleProgressBarRunnable
proc initDismissTitleProgressBarRunnable*(this: DismissTitleProgressBarRunnable, midletActivity: Activity, progressCanvas: ProgressCanvas)
method run*(this: DismissTitleProgressBarRunnable)

import org/allbinary/animation/transition/TransistionTypes as TransistionTypesModule
export TransistionTypesModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule


# Java field initializers run after the base initializer
proc initFieldsDismissTitleProgressBarRunnable(this: DismissTitleProgressBarRunnable) =
    this.logUtil = LogUtil.getInstance()
    this.ZOOM_OUT_AND_IN = newJArrayFrom[int32]([int32(TransistionTypes.getInstance().ZOOM_OUT), int32(TransistionTypes.getInstance().ZOOM_IN)])
    discard

proc initDismissTitleProgressBarRunnable*(this: DismissTitleProgressBarRunnable, midletActivity: Activity, progressCanvas: ProgressCanvas) =
        initProgressRunnable(this, midletActivity, progressCanvas)
        this.initFieldsDismissTitleProgressBarRunnable()

proc newDismissTitleProgressBarRunnable*(midletActivity: Activity, progressCanvas: ProgressCanvas): DismissTitleProgressBarRunnable =
    result = jnewNamed(DismissTitleProgressBarRunnable(), "org.allbinary.graphics.canvas.transition.progress.DismissTitleProgressBarRunnable")
    initDismissTitleProgressBarRunnable(result, midletActivity, progressCanvas)

method run*(this: DismissTitleProgressBarRunnable) =
        try:
            this.midletActivity.onDismissProgress(this.ZOOM_OUT_AND_IN)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e)

when declared(newDismissTitleProgressBarRunnableHook2):
    newDismissTitleProgressBarRunnableHook2 = proc (midletActivity: Activity, progressCanvas: ProgressCanvas): ProgressRunnable = newDismissTitleProgressBarRunnable(midletActivity, progressCanvas)

