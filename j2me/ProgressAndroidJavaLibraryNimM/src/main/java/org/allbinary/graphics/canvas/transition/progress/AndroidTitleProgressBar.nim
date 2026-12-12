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
import java/lang/Runnable as RunnableModule
export RunnableModule
import javax/microedition/lcdui/Graphics as GraphicsModule
export GraphicsModule
import org/allbinary/android/activity/ProgressActivityInterface as ProgressActivityInterfaceModule
export ProgressActivityInterfaceModule
import org/allbinary/graphics/color/BasicColor as BasicColorModule
export BasicColorModule
import org/allbinary/graphics/canvas/transition/progress/TitleProgressBarSetProgressRunnable as TitleProgressBarSetProgressRunnableModule
export TitleProgressBarSetProgressRunnableModule
import org/allbinary/graphics/canvas/transition/progress/TitleProgressBarPortionSetProgressRunnable as TitleProgressBarPortionSetProgressRunnableModule
export TitleProgressBarPortionSetProgressRunnableModule
import org/allbinary/graphics/canvas/transition/progress/ShowTitleProgressBarRunnable as ShowTitleProgressBarRunnableModule
export ShowTitleProgressBarRunnableModule
import org/allbinary/graphics/canvas/transition/progress/DismissTitleProgressBarRunnable as DismissTitleProgressBarRunnableModule
export DismissTitleProgressBarRunnableModule
import org/allbinary/graphics/canvas/transition/progress/ProgressCanvas as ProgressCanvasModule
export ProgressCanvasModule

type
    AndroidTitleProgressBar* = ref object of ProgressCanvas
        showTitleProgressBarRunnable*: ShowTitleProgressBarRunnable
        dismissTitleProgressBarRunnable*: DismissTitleProgressBarRunnable
        progressDialogPortionSetProgressRunnable*: TitleProgressBarPortionSetProgressRunnable
        progressDialogSetProgressRunnable*: TitleProgressBarSetProgressRunnable
        progressActivity*: ProgressActivityInterface
        portion*: int32

proc newAndroidTitleProgressBar*(title: string, backgroundBasicColor: BasicColor, foregroundBasicColor: BasicColor): AndroidTitleProgressBar
proc initAndroidTitleProgressBar*(this: AndroidTitleProgressBar, title: string, backgroundBasicColor: BasicColor, foregroundBasicColor: BasicColor)
method init*(this: AndroidTitleProgressBar, activity: ProgressActivityInterface)
method isInitialized*(this: AndroidTitleProgressBar): bool {.base, discardable.}
method start*(this: AndroidTitleProgressBar)
method `end`*(this: AndroidTitleProgressBar)
method addPortion*(this: AndroidTitleProgressBar, value: int32, text: string, index: int32)
method addNormalPortion*(this: AndroidTitleProgressBar, value: int32, text: string)
method setValue*(this: AndroidTitleProgressBar, value: int32)
method waitUntilDisplayed*(this: AndroidTitleProgressBar) {.base.}
method paint*(this: AndroidTitleProgressBar, graphics: Graphics)

import org/allbinary/android/activity/NullProgressActivity as NullProgressActivityModule
export NullProgressActivityModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule


# Java field initializers run after the base initializer
proc initFieldsAndroidTitleProgressBar(this: AndroidTitleProgressBar) =
    this.showTitleProgressBarRunnable = newShowTitleProgressBarRunnable(this, this)
    this.dismissTitleProgressBarRunnable = newDismissTitleProgressBarRunnable(this, this)
    this.progressDialogPortionSetProgressRunnable = newTitleProgressBarPortionSetProgressRunnable(this, this)
    this.progressDialogSetProgressRunnable = newTitleProgressBarSetProgressRunnable(this, this)
    this.progressActivity = NullProgressActivity.NULL_PROGRESS_ACTIVITYStatic
    this.portion = 0
    discard

proc initAndroidTitleProgressBar*(this: AndroidTitleProgressBar, title: string, backgroundBasicColor: BasicColor, foregroundBasicColor: BasicColor) =
        initProgressCanvas(this, title, backgroundBasicColor, foregroundBasicColor)
        this.initFieldsAndroidTitleProgressBar()

proc newAndroidTitleProgressBar*(title: string, backgroundBasicColor: BasicColor, foregroundBasicColor: BasicColor): AndroidTitleProgressBar =
    result = jnewNamed(AndroidTitleProgressBar(), "org.allbinary.graphics.canvas.transition.progress.AndroidTitleProgressBar")
    initAndroidTitleProgressBar(result, title, backgroundBasicColor, foregroundBasicColor)

method init*(this: AndroidTitleProgressBar, activity: ProgressActivityInterface) =
        this.progressActivity = activity

method isInitialized*(this: AndroidTitleProgressBar): bool {.base, discardable.} =
        if (not jSame(this.progressActivity, NullProgressActivity.NULL_PROGRESS_ACTIVITYStatic)):
            return true
        else:
            return false

method start*(this: AndroidTitleProgressBar) =
        try:
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.START_METHOD_NAME)
            jSuperStatement(procCall(ProgressCanvas(this).start()))
            this.progressActivity.runOnUiThread(this.showTitleProgressBarRunnable)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.START_METHOD_NAME, e)

method `end`*(this: AndroidTitleProgressBar) =
        try:
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.END_METHOD_NAME)
            this.progressActivity.runOnUiThread(this.dismissTitleProgressBarRunnable)
            jSuperStatement(procCall(ProgressCanvas(this).`end`()))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.END_METHOD_NAME, e)

method addPortion*(this: AndroidTitleProgressBar, value: int32, text: string, index: int32) =
        try:
            jSuperStatement(procCall(ProgressCanvas(this).addPortion(value, text, index)))
            this.portion = value
            this.progressActivity.runOnUiThread(this.progressDialogPortionSetProgressRunnable)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.ADD_PORTION, e)

method addNormalPortion*(this: AndroidTitleProgressBar, value: int32, text: string) =
        try:
            jSuperStatement(procCall(ProgressCanvas(this).addNormalPortion(value, text)))
            this.portion = value
            this.progressActivity.runOnUiThread(this.progressDialogPortionSetProgressRunnable)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.ADD_PORTION, e)

method setValue*(this: AndroidTitleProgressBar, value: int32) =
        try:
            jSuperStatement(procCall(ProgressCanvas(this).setValue(value)))
            this.progressActivity.runOnUiThread(this.progressDialogSetProgressRunnable)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "setValue", e)

method waitUntilDisplayed*(this: AndroidTitleProgressBar) {.base.} =
        discard

method paint*(this: AndroidTitleProgressBar, graphics: Graphics) =
        discard

when declared(newAndroidTitleProgressBarHook3):
    newAndroidTitleProgressBarHook3 = proc (title: string, backgroundBasicColor: BasicColor, foregroundBasicColor: BasicColor): ProgressCanvas = newAndroidTitleProgressBar(title, backgroundBasicColor, foregroundBasicColor)

