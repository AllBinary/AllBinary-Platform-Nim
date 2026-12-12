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
# package org.allbinary.input.automation.module

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/input/media/image/capture/ScreenCaptureImagesWorker as ScreenCaptureImagesWorkerModule
export ScreenCaptureImagesWorkerModule
import org/allbinary/media/image/comparison/ImageComparisonWorker as ImageComparisonWorkerModule
export ImageComparisonWorkerModule
import org/allbinary/media/image/comparison/SaveImageComparisonWorker as SaveImageComparisonWorkerModule
export SaveImageComparisonWorkerModule
import org/allbinary/media/image/comparison/motion/MotionRectanglesWorker as MotionRectanglesWorkerModule
export MotionRectanglesWorkerModule
import org/allbinary/media/image/comparison/motion/SaveMotionRectanglesResultsWorker as SaveMotionRectanglesResultsWorkerModule
export SaveMotionRectanglesResultsWorkerModule
import org/allbinary/media/image/comparison/motion/TestInputForMotionRectanglesResultsWorker as TestInputForMotionRectanglesResultsWorkerModule
export TestInputForMotionRectanglesResultsWorkerModule

type
    TestInputAutomationWorker* = ref object of JObject
        captureWorker*: ScreenCaptureImagesWorker
        imageComparisonWorker*: ImageComparisonWorker
        motionRectanglesWorker*: MotionRectanglesWorker
        changedPixelsImageComparisonResultsWorker*: SaveImageComparisonWorker
        saveMotionRectanglesAsImagesWorker*: SaveMotionRectanglesResultsWorker
        moveMouseToFirstMotionRectanglesResultsWorker*: TestInputForMotionRectanglesResultsWorker

proc newTestInputAutomationWorker*(): TestInputAutomationWorker
proc initTestInputAutomationWorker*(this: TestInputAutomationWorker)



# Java field initializers run after the base initializer
proc initFieldsTestInputAutomationWorker(this: TestInputAutomationWorker) =
    
    
    
    
    
    
    discard

proc initTestInputAutomationWorker*(this: TestInputAutomationWorker) =
        this.initFieldsTestInputAutomationWorker()
        this.captureWorker = newScreenCaptureImagesWorker()
        this.changedPixelsImageComparisonResultsWorker = newSaveImageComparisonWorker()
        this.saveMotionRectanglesAsImagesWorker = newSaveMotionRectanglesResultsWorker()
        this.moveMouseToFirstMotionRectanglesResultsWorker = newTestInputForMotionRectanglesResultsWorker()
        this.motionRectanglesWorker.addListenerInterface(this.saveMotionRectanglesAsImagesWorker)
        this.motionRectanglesWorker.addListenerInterface(this.moveMouseToFirstMotionRectanglesResultsWorker)
        this.imageComparisonWorker.addListenerInterface(this.changedPixelsImageComparisonResultsWorker)
        this.imageComparisonWorker.addListenerInterface(this.motionRectanglesWorker)
        this.captureWorker.addListenerInterface(this.imageComparisonWorker)

proc newTestInputAutomationWorker*(): TestInputAutomationWorker =
    result = jnewNamed(TestInputAutomationWorker(), "org.allbinary.input.automation.module.TestInputAutomationWorker")
    initTestInputAutomationWorker(result)

