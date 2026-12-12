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
    TitleProgressBarSetProgressRunnable* = ref object of ProgressRunnable
        logUtil*: LogUtil

proc newTitleProgressBarSetProgressRunnable*(midletActivity: Activity, progressCanvas: ProgressCanvas): TitleProgressBarSetProgressRunnable
proc initTitleProgressBarSetProgressRunnable*(this: TitleProgressBarSetProgressRunnable, midletActivity: Activity, progressCanvas: ProgressCanvas)
method run*(this: TitleProgressBarSetProgressRunnable)

import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule


# Java field initializers run after the base initializer
proc initFieldsTitleProgressBarSetProgressRunnable(this: TitleProgressBarSetProgressRunnable) =
    this.logUtil = LogUtil.getInstance()
    discard

proc initTitleProgressBarSetProgressRunnable*(this: TitleProgressBarSetProgressRunnable, midletActivity: Activity, progressCanvas: ProgressCanvas) =
        initProgressRunnable(this, midletActivity, progressCanvas)
        this.initFieldsTitleProgressBarSetProgressRunnable()

proc newTitleProgressBarSetProgressRunnable*(midletActivity: Activity, progressCanvas: ProgressCanvas): TitleProgressBarSetProgressRunnable =
    result = jnewNamed(TitleProgressBarSetProgressRunnable(), "org.allbinary.graphics.canvas.transition.progress.TitleProgressBarSetProgressRunnable")
    initTitleProgressBarSetProgressRunnable(result, midletActivity, progressCanvas)

method run*(this: TitleProgressBarSetProgressRunnable) =
        try:
            this.midletActivity.onSetProgress(jToInt32(float64(this.progressCanvas.getValue())), this.progressCanvas.getText())
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e)

when declared(newTitleProgressBarSetProgressRunnableHook2):
    newTitleProgressBarSetProgressRunnableHook2 = proc (midletActivity: Activity, progressCanvas: ProgressCanvas): ProgressRunnable = newTitleProgressBarSetProgressRunnable(midletActivity, progressCanvas)

