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
import org/allbinary/media/image/analysis/ColorRange as ColorRangeModule
export ColorRangeModule
import org/allbinary/media/image/analysis/ColorAverage as ColorAverageModule
export ColorAverageModule

type
    ImageColorResults* = ref object of JObject
        colorRange*: ColorRange
        colorAverage*: ColorAverage

proc newImageColorResults*(): ImageColorResults
proc initImageColorResults*(this: ImageColorResults)
method getColorRange*(this: ImageColorResults): ColorRange {.base, discardable.}
method setColorRange*(this: ImageColorResults, colorRange: ColorRange) {.base.}
method getColorAverage*(this: ImageColorResults): ColorAverage {.base, discardable.}
method setColorAverage*(this: ImageColorResults, colorAverage: ColorAverage) {.base.}



# Java field initializers run after the base initializer
proc initFieldsImageColorResults(this: ImageColorResults) =
    
    
    discard

proc initImageColorResults*(this: ImageColorResults) =
        this.initFieldsImageColorResults()
        this.setColorRange(newColorRange())
        this.getColorRange().setMaxRed(-1)
        this.getColorRange().setMaxGreen(-1)
        this.getColorRange().setMaxBlue(-1)
        this.getColorRange().setMinRed(256)
        this.getColorRange().setMinGreen(256)
        this.getColorRange().setMinBlue(256)
        this.setColorAverage(newColorAverage())

proc newImageColorResults*(): ImageColorResults =
    result = jnewNamed(ImageColorResults(), "org.allbinary.media.image.analysis.ImageColorResults")
    initImageColorResults(result)

method getColorRange*(this: ImageColorResults): ColorRange {.base, discardable.} =
        return this.colorRange

method setColorRange*(this: ImageColorResults, colorRange: ColorRange) {.base.} =
        this.colorRange = colorRange

method getColorAverage*(this: ImageColorResults): ColorAverage {.base, discardable.} =
        return this.colorAverage

method setColorAverage*(this: ImageColorResults, colorAverage: ColorAverage) {.base.} =
        this.colorAverage = colorAverage

