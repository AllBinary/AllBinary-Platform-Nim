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
    TitleProgressBarPortionSetProgressRunnable* = ref object of ProgressRunnable
        logUtil*: LogUtil

proc newTitleProgressBarPortionSetProgressRunnable*(midletActivity: Activity, progressCanvas: ProgressCanvas): TitleProgressBarPortionSetProgressRunnable
proc initTitleProgressBarPortionSetProgressRunnable*(this: TitleProgressBarPortionSetProgressRunnable, midletActivity: Activity, progressCanvas: ProgressCanvas)
method run*(this: TitleProgressBarPortionSetProgressRunnable)

import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/graphics/canvas/transition/progress/AndroidBasicTitleProgressBar as AndroidBasicTitleProgressBarModule
export AndroidBasicTitleProgressBarModule


# Java field initializers run after the base initializer
proc initFieldsTitleProgressBarPortionSetProgressRunnable(this: TitleProgressBarPortionSetProgressRunnable) =
    this.logUtil = LogUtil.getInstance()
    discard

proc initTitleProgressBarPortionSetProgressRunnable*(this: TitleProgressBarPortionSetProgressRunnable, midletActivity: Activity, progressCanvas: ProgressCanvas) =
        initProgressRunnable(this, midletActivity, progressCanvas)
        this.initFieldsTitleProgressBarPortionSetProgressRunnable()

proc newTitleProgressBarPortionSetProgressRunnable*(midletActivity: Activity, progressCanvas: ProgressCanvas): TitleProgressBarPortionSetProgressRunnable =
    result = jnewNamed(TitleProgressBarPortionSetProgressRunnable(), "org.allbinary.graphics.canvas.transition.progress.TitleProgressBarPortionSetProgressRunnable")
    initTitleProgressBarPortionSetProgressRunnable(result, midletActivity, progressCanvas)

method run*(this: TitleProgressBarPortionSetProgressRunnable) =
        try:
            var progressCanvas: AndroidBasicTitleProgressBar = AndroidBasicTitleProgressBar(JObject(this.progressCanvas))
            this.midletActivity.onSetProgress(jToInt32(float64((this.progressCanvas.getValue() + this.progressCanvas.getMaxValue() / float32(float32(progressCanvas.getPortion()))))), this.progressCanvas.getText())
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e)

when declared(newTitleProgressBarPortionSetProgressRunnableHook2):
    newTitleProgressBarPortionSetProgressRunnableHook2 = proc (midletActivity: Activity, progressCanvas: ProgressCanvas): ProgressRunnable = newTitleProgressBarPortionSetProgressRunnable(midletActivity, progressCanvas)

