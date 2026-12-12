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
# package org.allbinary.media.image.comparison

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/util/event/AllBinaryEventObject as AllBinaryEventObjectModule
export AllBinaryEventObjectModule
import org/allbinary/media/image/comparison/ImageComparisonResult as ImageComparisonResultModule
export ImageComparisonResultModule

type
    ImageComparisonResultsEvent* = ref object of AllBinaryEventObject
        imageComparisonResult*: ImageComparisonResult

proc newImageComparisonResultsEvent*(anyType: JObject, imageComparisonInfo: ImageComparisonResult): ImageComparisonResultsEvent
proc initImageComparisonResultsEvent*(this: ImageComparisonResultsEvent, anyType: JObject, imageComparisonInfo: ImageComparisonResult)
method getImageComparisonResult*(this: ImageComparisonResultsEvent): ImageComparisonResult {.base, discardable.}
method setImageComparisonResult*(this: ImageComparisonResultsEvent, imageComparisonResult: ImageComparisonResult) {.base.}



# Java field initializers run after the base initializer
proc initFieldsImageComparisonResultsEvent(this: ImageComparisonResultsEvent) =
    
    discard

proc initImageComparisonResultsEvent*(this: ImageComparisonResultsEvent, anyType: JObject, imageComparisonInfo: ImageComparisonResult) =
        initAllBinaryEventObject(this, anyType)
        this.initFieldsImageComparisonResultsEvent()
        this.setImageComparisonResult(imageComparisonInfo)

proc newImageComparisonResultsEvent*(anyType: JObject, imageComparisonInfo: ImageComparisonResult): ImageComparisonResultsEvent =
    result = jnewNamed(ImageComparisonResultsEvent(), "org.allbinary.media.image.comparison.ImageComparisonResultsEvent")
    initImageComparisonResultsEvent(result, anyType, imageComparisonInfo)

method getImageComparisonResult*(this: ImageComparisonResultsEvent): ImageComparisonResult {.base, discardable.} =
        return this.imageComparisonResult

method setImageComparisonResult*(this: ImageComparisonResultsEvent, imageComparisonResult: ImageComparisonResult) {.base.} =
        this.imageComparisonResult = imageComparisonResult

when declared(newImageComparisonResultsEventHook2):
    newImageComparisonResultsEventHook2 = proc (anyType: JObject, imageComparisonInfo: ImageComparisonResult): AllBinaryEventObject = newImageComparisonResultsEvent(anyType, imageComparisonInfo)

