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
# package org.allbinary.input.automation.module.generic

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Long as LongModule
export LongModule
import java/lang/Thread as ThreadModule
export ThreadModule
import java/awt/image/BufferedImage as BufferedImageModule
export BufferedImageModule
import java/io/File as FileModule
export FileModule
import org/allbinary/input/automation/module/generic/configuration/profile/SavedCaptureGenericProfileDataWorkerType as SavedCaptureGenericProfileDataWorkerTypeModule
export SavedCaptureGenericProfileDataWorkerTypeModule
import org/allbinary/input/media/image/capture/CaptureWorkerInterface as CaptureWorkerInterfaceModule
export CaptureWorkerInterfaceModule
import org/allbinary/input/media/image/capture/ScreenScavangerRobot as ScreenScavangerRobotModule
export ScreenScavangerRobotModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/util/event/handler/BasicEventHandler as BasicEventHandlerModule
export BasicEventHandlerModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule

type
    SavedCaptureImagesWorker* = ref object of BasicEventHandler
        logUtilOfSavedCaptureImagesWorker*: LogUtil
        commonStringsOfSavedCaptureImagesWorker*: CommonStrings
        running*: bool
        screenScavangerRobot*: ScreenScavangerRobot
        savedCaptureGenericProfileDataWorkerType*: SavedCaptureGenericProfileDataWorkerType

converter jAsCaptureWorkerInterface*(value: SavedCaptureImagesWorker): CaptureWorkerInterface = cast[CaptureWorkerInterface](value)
converter jAsRunnableInterface*(value: SavedCaptureImagesWorker): RunnableInterface = cast[RunnableInterface](value)
converter jAsBasicEventHandlerInterface*(value: SavedCaptureImagesWorker): BasicEventHandlerInterface = cast[BasicEventHandlerInterface](value)
proc newSavedCaptureImagesWorker*(savedCaptureGenericProfileDataWorkerType: SavedCaptureGenericProfileDataWorkerType): SavedCaptureImagesWorker
proc initSavedCaptureImagesWorker*(this: SavedCaptureImagesWorker, savedCaptureGenericProfileDataWorkerType: SavedCaptureGenericProfileDataWorkerType)
method setThread*(this: SavedCaptureImagesWorker, thread: JThread) {.base.}
method isRunning*(this: SavedCaptureImagesWorker): bool {.base, discardable.}
method setRunning*(this: SavedCaptureImagesWorker, running: bool) {.base.}
method run*(this: SavedCaptureImagesWorker)

import org/allbinary/input/media/image/capture/CapturedBufferedImagesCacheSingleton as CapturedBufferedImagesCacheSingletonModule
export CapturedBufferedImagesCacheSingletonModule
import org/allbinary/input/media/image/capture/CapturedImageWorkerResultsEvent as CapturedImageWorkerResultsEventModule
export CapturedImageWorkerResultsEventModule
import org/allbinary/input/media/image/capture/ProcessingFrameIndexFactory as ProcessingFrameIndexFactoryModule
export ProcessingFrameIndexFactoryModule
import org/allbinary/logic/java/number/LongUtil as LongUtilModule
export LongUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/visual/media/MediaDataFactory as MediaDataFactoryModule
export MediaDataFactoryModule
import org/allbinary/media/image/cache/BufferedImageFrameCacheable as BufferedImageFrameCacheableModule
export BufferedImageFrameCacheableModule
import org/allbinary/string/CommonLabels as CommonLabelsModule
export CommonLabelsModule
import org/allbinary/time/TimeDelayHelper as TimeDelayHelperModule
export TimeDelayHelperModule

var SavedCaptureImagesWorker_indexValue: int64
var SavedCaptureImagesWorker_indexSet = false
proc index*(t: typedesc[SavedCaptureImagesWorker]): int64 =
    if not SavedCaptureImagesWorker_indexSet:
        SavedCaptureImagesWorker_indexSet = true
    SavedCaptureImagesWorker_indexValue
proc `index=`*(t: typedesc[SavedCaptureImagesWorker], value: int64) =
    SavedCaptureImagesWorker_indexSet = true
    SavedCaptureImagesWorker_indexValue = value


# Java field initializers run after the base initializer
proc initFieldsSavedCaptureImagesWorker(this: SavedCaptureImagesWorker) =
    this.logUtilOfSavedCaptureImagesWorker = LogUtil.getInstance()
    this.commonStringsOfSavedCaptureImagesWorker = CommonStrings.getInstance()
    this.running = false
    
    
    discard

proc initSavedCaptureImagesWorker*(this: SavedCaptureImagesWorker, savedCaptureGenericProfileDataWorkerType: SavedCaptureGenericProfileDataWorkerType) =
        initBasicEventHandler(this)
        this.initFieldsSavedCaptureImagesWorker()
        this.savedCaptureGenericProfileDataWorkerType = savedCaptureGenericProfileDataWorkerType
        this.screenScavangerRobot = newScreenScavangerRobot()
        SavedCaptureImagesWorker.index = ProcessingFrameIndexFactory.next()

proc newSavedCaptureImagesWorker*(savedCaptureGenericProfileDataWorkerType: SavedCaptureGenericProfileDataWorkerType): SavedCaptureImagesWorker =
    result = jnewNamed(SavedCaptureImagesWorker(), "org.allbinary.input.automation.module.generic.SavedCaptureImagesWorker")
    initSavedCaptureImagesWorker(result, savedCaptureGenericProfileDataWorkerType)

method setThread*(this: SavedCaptureImagesWorker, thread: JThread) {.base.} =
        discard

method isRunning*(this: SavedCaptureImagesWorker): bool {.base, discardable.} =
        return this.running

method setRunning*(this: SavedCaptureImagesWorker, running: bool) {.base.} =
        this.running = running

method run*(this: SavedCaptureImagesWorker) =
        try:
            this.logUtilOfSavedCaptureImagesWorker.putF(this.commonStringsOfSavedCaptureImagesWorker.START, this, this.commonStringsOfSavedCaptureImagesWorker.RUN)
            this.setRunning(true)
            var timeHelper: TimeDelayHelper = newTimeDelayHelper(1000)
            while this.isRunning():
                timeHelper.setStartTimeTNT()
                var frame: int64 = SavedCaptureImagesWorker.index
                var filePathStringBuffer: StringMaker = newStringMaker()
                filePathStringBuffer.append(this.savedCaptureGenericProfileDataWorkerType.getPath())
                filePathStringBuffer.append(LongUtil.fillIn(frame.toString()))
                filePathStringBuffer.append(MediaDataFactory.getInstance().JPG.getExtension())
                var filePath: string = filePathStringBuffer.toString()
                this.logUtilOfSavedCaptureImagesWorker.putF(jstr("Loading Image File Path: ") & jstr(filePath), this, this.commonStringsOfSavedCaptureImagesWorker.RUN)
                var file: JFile = newJFile(filePath)
                if file.isFile():
                    var bufferedImage: BufferedImage = ImageIO.read(file)
                    SavedCaptureImagesWorker.index = SavedCaptureImagesWorker.index +% 1
                    CapturedBufferedImagesCacheSingleton.getInstance().add(newBufferedImageFrameCacheable(bufferedImage, frame))
                    var capturedImageEvent: CapturedImageWorkerResultsEvent = newCapturedImageWorkerResultsEvent(this, frame, bufferedImage)
                    this.fireEvent(capturedImageEvent)
                    discard
                else:
                    this.logUtilOfSavedCaptureImagesWorker.putF(jstr("Could Not Load File: ") & jstr(filePath), this, this.commonStringsOfSavedCaptureImagesWorker.RUN)
                this.logUtilOfSavedCaptureImagesWorker.putF(jstr(CommonLabels.getInstance().ELAPSED) & jstr(timeHelper.getElapsedTNT()), this, this.commonStringsOfSavedCaptureImagesWorker.RUN)
                this.setRunning(false)
            this.logUtilOfSavedCaptureImagesWorker.putF(this.commonStringsOfSavedCaptureImagesWorker.END, this, this.commonStringsOfSavedCaptureImagesWorker.RUN)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtilOfSavedCaptureImagesWorker.put(this.commonStringsOfSavedCaptureImagesWorker.EXCEPTION, this, this.commonStringsOfSavedCaptureImagesWorker.RUN, e)

when defined(jStaticCheck):
    proc jStaticCheckSavedCaptureImagesWorker() {.used.} =
        discard SavedCaptureImagesWorker.index


when defined(jClinits):
    proc jclinitSavedCaptureImagesWorker*() =
        discard SavedCaptureImagesWorker.index


when declared(newSavedCaptureImagesWorkerHook1):
    newSavedCaptureImagesWorkerHook1 = proc (savedCaptureGenericProfileDataWorkerType: SavedCaptureGenericProfileDataWorkerType): BasicEventHandler = newSavedCaptureImagesWorker(savedCaptureGenericProfileDataWorkerType)

