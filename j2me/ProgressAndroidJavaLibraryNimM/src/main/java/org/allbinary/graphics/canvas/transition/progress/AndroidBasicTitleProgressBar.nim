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
import java/lang/Integer as IntegerModule
export IntegerModule
import javax/microedition/lcdui/Graphics as GraphicsModule
export GraphicsModule
import javax/microedition/lcdui/Image as JQ_javax_microedition_lcdui_ImageModule
export JQ_javax_microedition_lcdui_ImageModule
import android/app/Activity as ActivityModule
export ActivityModule
import org/allbinary/animation/Animation as AnimationModule
export AnimationModule
import org/allbinary/graphics/color/BasicColor as BasicColorModule
export BasicColorModule
import org/allbinary/graphics/displayable/event/DisplayChangeEvent as DisplayChangeEventModule
export DisplayChangeEventModule
import org/allbinary/graphics/displayable/event/DisplayChangeEventListener as DisplayChangeEventListenerModule
export DisplayChangeEventListenerModule
import org/allbinary/logic/util/event/AllBinaryEventObject as AllBinaryEventObjectModule
export AllBinaryEventObjectModule
import org/allbinary/thread/ARunnable as ARunnableModule
export ARunnableModule
import org/allbinary/graphics/canvas/transition/progress/ProgressCanvas as ProgressCanvasModule
export ProgressCanvasModule

type
    AndroidBasicTitleProgressBar* = ref object of ProgressCanvas
        showTitleProgressBarRunnable*: ARunnable
        dismissTitleProgressBarRunnable*: ARunnable
        titleProgressDialogPortionSetProgressRunnable*: ARunnable
        titleProgressDialogSetProgressRunnable*: ARunnable
        midletActivity*: Activity
        portion*: int32
        IMAGE*: JArray[JQ_javax_microedition_lcdui_ImageModule.Image]
        image*: JQ_javax_microedition_lcdui_ImageModule.Image
        animation*: Animation

converter jAsDisplayChangeEventListener*(value: AndroidBasicTitleProgressBar): DisplayChangeEventListener = cast[DisplayChangeEventListener](value)
converter jAsEventListenerInterface*(value: AndroidBasicTitleProgressBar): EventListenerInterface = cast[EventListenerInterface](value)
proc newAndroidBasicTitleProgressBar*(title: string, backgroundBasicColor: BasicColor, foregroundBasicColor: BasicColor): AndroidBasicTitleProgressBar
proc initAndroidBasicTitleProgressBar*(this: AndroidBasicTitleProgressBar, title: string, backgroundBasicColor: BasicColor, foregroundBasicColor: BasicColor)
method init*(this: AndroidBasicTitleProgressBar) {.base.}
method initActivity*(this: AndroidBasicTitleProgressBar, activity: Activity) {.base.}
method updateCurrent*(this: AndroidBasicTitleProgressBar) {.base.}
method onEvent*(this: AndroidBasicTitleProgressBar, eventObject: AllBinaryEventObject)
method onDisplayChangeEvent*(this: AndroidBasicTitleProgressBar, displayChangeEvent: DisplayChangeEvent)
method loadProgressImages*(this: AndroidBasicTitleProgressBar) {.base.}
method isInitialized*(this: AndroidBasicTitleProgressBar): bool {.base, discardable.}
method start*(this: AndroidBasicTitleProgressBar)
method `end`*(this: AndroidBasicTitleProgressBar)
method addEarlyPortion*(this: AndroidBasicTitleProgressBar, value: int32, text: string, index: int32)
method addPortion*(this: AndroidBasicTitleProgressBar, value: int32, text: string, index: int32)
method addNormalPortion*(this: AndroidBasicTitleProgressBar, value: int32, text: string)
method setValue*(this: AndroidBasicTitleProgressBar, value: int32)
method waitUntilDisplayed*(this: AndroidBasicTitleProgressBar) {.base.}
method setImages*(this: AndroidBasicTitleProgressBar, index: int32, lastWidth: int32, lastHeight: int32) {.base.}
method initOpenGL*(this: AndroidBasicTitleProgressBar, graphics: Graphics) {.base.}
method update*(this: AndroidBasicTitleProgressBar, graphics: Graphics)
method getImage*(this: AndroidBasicTitleProgressBar, index: int32): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.}
method paint2*(this: AndroidBasicTitleProgressBar, graphics: Graphics)
proc setBackgroundResource*(t: typedesc[AndroidBasicTitleProgressBar], background: int32)
method setBackground*(this: AndroidBasicTitleProgressBar, background: bool)
method setPortion*(this: AndroidBasicTitleProgressBar, portion: int32) {.base.}
method getPortion*(this: AndroidBasicTitleProgressBar): int32 {.base, discardable.}

var AndroidBasicTitleProgressBar_RESOURCEValue: string
var AndroidBasicTitleProgressBar_RESOURCESet = false
var AndroidBasicTitleProgressBar_RESOURCEFailed = false
proc RESOURCE*(t: typedesc[AndroidBasicTitleProgressBar]): string =
    if not AndroidBasicTitleProgressBar_RESOURCESet:
        AndroidBasicTitleProgressBar_RESOURCESet = true
        try:
            AndroidBasicTitleProgressBar_RESOURCEValue = "ProgressImage"
        except JException:
            AndroidBasicTitleProgressBar_RESOURCEFailed = true
            raise
    elif AndroidBasicTitleProgressBar_RESOURCEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AndroidBasicTitleProgressBar")
    AndroidBasicTitleProgressBar_RESOURCEValue

import javax/microedition/lcdui/NullImage as NullImageModule
export NullImageModule
import org/allbinary/AndroidUtil as AndroidUtilModule
export AndroidUtilModule
import org/allbinary/image/GameFeatureImageCacheFactory as GameFeatureImageCacheFactoryModule
export GameFeatureImageCacheFactoryModule
import org/allbinary/image/PreResourceImageUtil as PreResourceImageUtilModule
export PreResourceImageUtilModule
import org/allbinary/logic/communication/log/ForcedLogUtil as ForcedLogUtilModule
export ForcedLogUtilModule
import org/allbinary/logic/java/exception/ExceptionUtil as ExceptionUtilModule
export ExceptionUtilModule
import org/allbinary/animation/NullAnimationFactory as NullAnimationFactoryModule
export NullAnimationFactoryModule
import org/allbinary/game/configuration/feature/Features as FeaturesModule
export FeaturesModule
import org/allbinary/game/configuration/feature/MainFeatureFactory as MainFeatureFactoryModule
export MainFeatureFactoryModule
import org/allbinary/graphics/displayable/DisplayInfoSingleton as DisplayInfoSingletonModule
export DisplayInfoSingletonModule
import org/allbinary/graphics/displayable/event/DisplayChangeEventHandler as DisplayChangeEventHandlerModule
export DisplayChangeEventHandlerModule
import org/allbinary/image/ImageCacheFactory as ImageCacheFactoryModule
export ImageCacheFactoryModule
import org/allbinary/media/image/ImageScaleUtil as ImageScaleUtilModule
export ImageScaleUtilModule
import org/allbinary/animation/AnimationBehavior as AnimationBehaviorModule
export AnimationBehaviorModule
import org/allbinary/animation/image/ImageAnimation as ImageAnimationModule
export ImageAnimationModule
import org/allbinary/data/resource/ResourceUtil as ResourceUtilModule
export ResourceUtilModule
import org/allbinary/logic/util/event/EventStrings as EventStringsModule
export EventStringsModule
import org/allbinary/thread/NullRunnable as NullRunnableModule
export NullRunnableModule
import org/allbinary/graphics/canvas/transition/progress/ShowTitleProgressBarRunnable as ShowTitleProgressBarRunnableModule
export ShowTitleProgressBarRunnableModule
import org/allbinary/graphics/canvas/transition/progress/DismissTitleProgressBarRunnable as DismissTitleProgressBarRunnableModule
export DismissTitleProgressBarRunnableModule
import org/allbinary/graphics/canvas/transition/progress/TitleProgressBarSetProgressRunnable as TitleProgressBarSetProgressRunnableModule
export TitleProgressBarSetProgressRunnableModule
import org/allbinary/graphics/canvas/transition/progress/TitleProgressBarPortionSetProgressRunnable as TitleProgressBarPortionSetProgressRunnableModule
export TitleProgressBarPortionSetProgressRunnableModule

var AndroidBasicTitleProgressBar_backgroundValue: int32
var AndroidBasicTitleProgressBar_backgroundSet = false
var AndroidBasicTitleProgressBar_backgroundFailed = false
proc background*(t: typedesc[AndroidBasicTitleProgressBar]): int32 =
    if not AndroidBasicTitleProgressBar_backgroundSet:
        AndroidBasicTitleProgressBar_backgroundSet = true
        try:
            AndroidBasicTitleProgressBar_backgroundValue = 0
        except JException:
            AndroidBasicTitleProgressBar_backgroundFailed = true
            raise
    elif AndroidBasicTitleProgressBar_backgroundFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AndroidBasicTitleProgressBar")
    AndroidBasicTitleProgressBar_backgroundValue
proc `background=`*(t: typedesc[AndroidBasicTitleProgressBar], value: int32) =
    AndroidBasicTitleProgressBar_backgroundSet = true
    AndroidBasicTitleProgressBar_backgroundValue = value


# Java field initializers run after the base initializer
proc initFieldsAndroidBasicTitleProgressBar(this: AndroidBasicTitleProgressBar) =
    this.showTitleProgressBarRunnable = NullRunnable.getInstance()
    this.dismissTitleProgressBarRunnable = NullRunnable.getInstance()
    this.titleProgressDialogPortionSetProgressRunnable = NullRunnable.getInstance()
    this.titleProgressDialogSetProgressRunnable = NullRunnable.getInstance()
    this.midletActivity = AndroidUtil.NULL_ACTIVITY
    this.portion = 0
    this.IMAGE = newJArray[JQ_javax_microedition_lcdui_ImageModule.Image](4, default(JQ_javax_microedition_lcdui_ImageModule.Image))
    this.image = NullImage.NULL_IMAGEStatic
    this.animation = NullAnimationFactory.getFactoryInstance().getInstance(0)
    discard

proc initAndroidBasicTitleProgressBar*(this: AndroidBasicTitleProgressBar, title: string, backgroundBasicColor: BasicColor, foregroundBasicColor: BasicColor) =
        initProgressCanvas(this, title, backgroundBasicColor, foregroundBasicColor)
        this.initFieldsAndroidBasicTitleProgressBar()
        this.init()
        DisplayChangeEventHandler.getInstance().addListenerInterface(this)
        let size: int32 = this.IMAGE.length
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                this.IMAGE[index] = NullImage.NULL_IMAGEStatic

proc newAndroidBasicTitleProgressBar*(title: string, backgroundBasicColor: BasicColor, foregroundBasicColor: BasicColor): AndroidBasicTitleProgressBar =
    result = jnewNamed(AndroidBasicTitleProgressBar(), "org.allbinary.graphics.canvas.transition.progress.AndroidBasicTitleProgressBar")
    initAndroidBasicTitleProgressBar(result, title, backgroundBasicColor, foregroundBasicColor)

method init*(this: AndroidBasicTitleProgressBar) {.base.} =
        try:
            if AndroidBasicTitleProgressBar.background != 0:
                ResourceUtil.getInstance().addResource(AndroidBasicTitleProgressBar.RESOURCE, AndroidBasicTitleProgressBar.background)
                GameFeatureImageCacheFactory.init()
                this.image = ImageCacheFactory.getInstance().getWithKey(AndroidBasicTitleProgressBar.RESOURCE)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.INIT, e)

method initActivity*(this: AndroidBasicTitleProgressBar, activity: Activity) {.base.} =
        try:
            if this.midletActivity != activity:
                this.midletActivity = activity
                this.showTitleProgressBarRunnable = newShowTitleProgressBarRunnable(this.midletActivity, this)
                this.dismissTitleProgressBarRunnable = newDismissTitleProgressBarRunnable(this.midletActivity, this)
                this.titleProgressDialogSetProgressRunnable = newTitleProgressBarSetProgressRunnable(this.midletActivity, this)
                this.titleProgressDialogPortionSetProgressRunnable = newTitleProgressBarPortionSetProgressRunnable(this.midletActivity, this)
                this.loadProgressImages()
            this.updateCurrent()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.INIT, e)

method updateCurrent*(this: AndroidBasicTitleProgressBar) {.base.} =
        try:
            if (not this.isBackground()):
                this.animation = NullAnimationFactory.getFactoryInstance().getInstance(0)
                discard
            elif AndroidBasicTitleProgressBar.background != 0:
                var displayInfo: DisplayInfoSingleton = DisplayInfoSingleton.getInstance()
                var currentImage: JQ_javax_microedition_lcdui_ImageModule.Image = nil
                if displayInfo.isPortrait():
                    currentImage = this.getImage(0)
                    discard
                else:
                    currentImage = this.getImage(2)
                if (jIsNil(currentImage)):
                    this.animation = NullAnimationFactory.getFactoryInstance().getInstance(0)
                    discard
                else:
                    this.animation = newImageAnimation(currentImage, AnimationBehavior.getInstance())
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.UPDATE, e)

method onEvent*(this: AndroidBasicTitleProgressBar, eventObject: AllBinaryEventObject) =
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this)

method onDisplayChangeEvent*(this: AndroidBasicTitleProgressBar, displayChangeEvent: DisplayChangeEvent) =
        try:
            this.loadProgressImages()
            this.updateCurrent()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.putF(jstr(this.commonStrings.EXCEPTION_LABEL) & jstr(ExceptionUtil.getInstance().getStackTrace(e)), this, this.canvasStrings.ON_DISPLAY_CHANGE_EVENT)
            this.animation = NullAnimationFactory.getFactoryInstance().getInstance(0)

method loadProgressImages*(this: AndroidBasicTitleProgressBar) {.base.} =
        try:
            var displayInfo: DisplayInfoSingleton = DisplayInfoSingleton.getInstance()
            var lastWidth: int32 = displayInfo.getLastWidth()
            var lastHeight: int32 = displayInfo.getLastHeight()
            if displayInfo.isPortraitWH(lastWidth, lastHeight):
                this.setImages(0, lastWidth, lastHeight)
                discard
            else:
                this.setImages(2, lastWidth, lastHeight)
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "IllegalArgumentException"):
                let e = jexception
                this.logUtil.putF(jstr("IllegalArgumentException ") & jstr(ExceptionUtil.getInstance().getStackTrace(e)), this, "loadProgressImages")
                this.animation = NullAnimationFactory.getFactoryInstance().getInstance(0)
            else:
                let e = jexception
                this.logUtil.putF(jstr(this.commonStrings.EXCEPTION_LABEL) & jstr(ExceptionUtil.getInstance().getStackTrace(e)), this, "loadProgressImages")
                this.animation = NullAnimationFactory.getFactoryInstance().getInstance(0)

method isInitialized*(this: AndroidBasicTitleProgressBar): bool {.base, discardable.} =
        if (not jSame(this.midletActivity, AndroidUtil.NULL_ACTIVITY)):
            return true
        else:
            return false

method start*(this: AndroidBasicTitleProgressBar) =
        try:
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.START_METHOD_NAME)
            jSuperStatement(procCall(ProgressCanvas(this).start()))
            this.midletActivity.runOnUiThread(this.showTitleProgressBarRunnable)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.START_METHOD_NAME, e)

method `end`*(this: AndroidBasicTitleProgressBar) =
        try:
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.END_METHOD_NAME)
            this.midletActivity.runOnUiThread(this.dismissTitleProgressBarRunnable)
            jSuperStatement(procCall(ProgressCanvas(this).`end`()))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.END_METHOD_NAME, e)

method addEarlyPortion*(this: AndroidBasicTitleProgressBar, value: int32, text: string, index: int32) =
        try:
            this.portion = value
            jSuperStatement(procCall(ProgressCanvas(this).addEarlyPortion(value, text, index)))
            if (not jSame(this.midletActivity, AndroidUtil.NULL_ACTIVITY)):
                this.midletActivity.runOnUiThread(this.titleProgressDialogPortionSetProgressRunnable)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.ADD_PORTION, e)

method addPortion*(this: AndroidBasicTitleProgressBar, value: int32, text: string, index: int32) =
        try:
            this.portion = value
            jSuperStatement(procCall(ProgressCanvas(this).addPortion(value, text, index)))
            this.midletActivity.runOnUiThread(this.titleProgressDialogPortionSetProgressRunnable)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.ADD_PORTION, e)

method addNormalPortion*(this: AndroidBasicTitleProgressBar, value: int32, text: string) =
        try:
            this.portion = value
            jSuperStatement(procCall(ProgressCanvas(this).addNormalPortion(value, text)))
            this.midletActivity.runOnUiThread(this.titleProgressDialogPortionSetProgressRunnable)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.ADD_PORTION, e)

method setValue*(this: AndroidBasicTitleProgressBar, value: int32) =
        try:
            jSuperStatement(procCall(ProgressCanvas(this).setValue(value)))
            this.midletActivity.runOnUiThread(this.titleProgressDialogSetProgressRunnable)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "setValue", e)

method waitUntilDisplayed*(this: AndroidBasicTitleProgressBar) {.base.} =
        discard

method setImages*(this: AndroidBasicTitleProgressBar, index: int32, lastWidth: int32, lastHeight: int32) {.base.} =
        let image: JQ_javax_microedition_lcdui_ImageModule.Image = this.image
        if (not jSame(image, NullImage.NULL_IMAGEStatic)):
            if Features.getInstance().isFeature(MainFeatureFactory.getInstance().FULL_SCREEN):
                if this.IMAGE[index] == NullImage.NULL_IMAGEStatic:
                    this.IMAGE[index] = ImageScaleUtil.getInstance().createImage2(ImageCacheFactory.getInstance(), image, float32(lastWidth), float32(image.getWidth()), float32(lastHeight) - float32(20'f32), float32(image.getHeight()), false)
            else:
                var nextIndex: int32 = index +% 1
                if this.IMAGE[nextIndex] == NullImage.NULL_IMAGEStatic:
                    this.IMAGE[nextIndex] = ImageScaleUtil.getInstance().createImage2(ImageCacheFactory.getInstance(), image, float32(lastWidth), float32(image.getWidth()), float32(lastHeight) - float32(28'f32), float32(image.getHeight()), false)

method initOpenGL*(this: AndroidBasicTitleProgressBar, graphics: Graphics) {.base.} =
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.INIT)
        this.image = GameFeatureImageCacheFactory.getInstance().getWithKey(AndroidBasicTitleProgressBar.RESOURCE)
        var preResourceImageUtil: PreResourceImageUtil = PreResourceImageUtil.getInstance()
        var size: int32 = this.IMAGE.length
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                if this.IMAGE[index] != NullImage.NULL_IMAGEStatic:
                    this.IMAGE[index] = preResourceImageUtil.encapsulate(this.IMAGE[index])
        this.updateCurrent()

method update*(this: AndroidBasicTitleProgressBar, graphics: Graphics) =
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.UPDATE)
        this.initOpenGL(graphics)
        this.image = GameFeatureImageCacheFactory.getInstance().getWithKey(AndroidBasicTitleProgressBar.RESOURCE)
        var preResourceImageUtil: PreResourceImageUtil = PreResourceImageUtil.getInstance()
        var size: int32 = this.IMAGE.length
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                if this.IMAGE[index] != NullImage.NULL_IMAGEStatic:
                    preResourceImageUtil.update(graphics, this.IMAGE[index])

method getImage*(this: AndroidBasicTitleProgressBar, index: int32): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.} =
        var image: JQ_javax_microedition_lcdui_ImageModule.Image = NullImage.NULL_IMAGEStatic
        if Features.getInstance().isFeature(MainFeatureFactory.getInstance().FULL_SCREEN):
            image = this.IMAGE[index]
            discard
        else:
            image = this.IMAGE[index +% 1]
        return image

method paint2*(this: AndroidBasicTitleProgressBar, graphics: Graphics) =
        try:
            this.animation.paintXY(graphics, 0, 20)
            jSuperStatement(procCall(ProgressCanvas(this).paint2(graphics)))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.canvasStrings.PAINT, e)

proc setBackgroundResource*(t: typedesc[AndroidBasicTitleProgressBar], background: int32) =
        AndroidBasicTitleProgressBar.background = background

method setBackground*(this: AndroidBasicTitleProgressBar, background: bool) =
        jSuperStatement(procCall(ProgressCanvas(this).setBackground(background)))
        this.updateCurrent()

method setPortion*(this: AndroidBasicTitleProgressBar, portion: int32) {.base.} =
        this.portion = portion

method getPortion*(this: AndroidBasicTitleProgressBar): int32 {.base, discardable.} =
        return this.portion

when defined(jStaticCheck):
    proc jStaticCheckAndroidBasicTitleProgressBar() {.used.} =
        AndroidBasicTitleProgressBar.setBackgroundResource(default(int32))
        discard AndroidBasicTitleProgressBar.background


when defined(jClinits):
    proc jclinitAndroidBasicTitleProgressBar*() =
        discard AndroidBasicTitleProgressBar.background


when declared(newAndroidBasicTitleProgressBarHook3):
    newAndroidBasicTitleProgressBarHook3 = proc (title: string, backgroundBasicColor: BasicColor, foregroundBasicColor: BasicColor): ProgressCanvas = newAndroidBasicTitleProgressBar(title, backgroundBasicColor, foregroundBasicColor)

