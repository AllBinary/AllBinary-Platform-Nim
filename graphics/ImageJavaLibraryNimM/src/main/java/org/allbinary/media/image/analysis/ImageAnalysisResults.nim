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
# package org.allbinary.media.image.analysis

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/media/image/analysis/ImageColorRangeResults as ImageColorRangeResultsModule
export ImageColorRangeResultsModule
import org/allbinary/media/image/analysis/ImageColorResults as ImageColorResultsModule
export ImageColorResultsModule

type
    ImageAnalysisResults* = ref object of JObject
        imageColorRangeResults*: ImageColorRangeResults
        imageColorResults*: ImageColorResults
        averageAmbientLevel*: float32

proc newImageAnalysisResults*(): ImageAnalysisResults
proc initImageAnalysisResults*(this: ImageAnalysisResults)
method getImageColorRangeResults*(this: ImageAnalysisResults): ImageColorRangeResults {.base, discardable.}
method setImageColorRangeResults*(this: ImageAnalysisResults, imageColorRangeResults: ImageColorRangeResults) {.base.}
method getAverageAmbientLevel*(this: ImageAnalysisResults): float32 {.base, discardable.}
method setAverageAmbientLevel*(this: ImageAnalysisResults, averageAmbientLevel: float32) {.base.}
method getImageColorResults*(this: ImageAnalysisResults): ImageColorResults {.base, discardable.}
method setImageColorResults*(this: ImageAnalysisResults, imageColorResults: ImageColorResults) {.base.}



# Java field initializers run after the base initializer
proc initFieldsImageAnalysisResults(this: ImageAnalysisResults) =
    
    
    this.averageAmbientLevel = 0.0'f32
    discard

proc initImageAnalysisResults*(this: ImageAnalysisResults) =
        this.initFieldsImageAnalysisResults()
        this.imageColorRangeResults = newImageColorRangeResults()
        this.imageColorResults = newImageColorResults()

proc newImageAnalysisResults*(): ImageAnalysisResults =
    result = jnewNamed(ImageAnalysisResults(), "org.allbinary.media.image.analysis.ImageAnalysisResults")
    initImageAnalysisResults(result)

method getImageColorRangeResults*(this: ImageAnalysisResults): ImageColorRangeResults {.base, discardable.} =
        return this.imageColorRangeResults

method setImageColorRangeResults*(this: ImageAnalysisResults, imageColorRangeResults: ImageColorRangeResults) {.base.} =
        this.imageColorRangeResults = imageColorRangeResults

method getAverageAmbientLevel*(this: ImageAnalysisResults): float32 {.base, discardable.} =
        return this.averageAmbientLevel

method setAverageAmbientLevel*(this: ImageAnalysisResults, averageAmbientLevel: float32) {.base.} =
        this.averageAmbientLevel = averageAmbientLevel

method getImageColorResults*(this: ImageAnalysisResults): ImageColorResults {.base, discardable.} =
        return this.imageColorResults

method setImageColorResults*(this: ImageAnalysisResults, imageColorResults: ImageColorResults) {.base.} =
        this.imageColorResults = imageColorResults

