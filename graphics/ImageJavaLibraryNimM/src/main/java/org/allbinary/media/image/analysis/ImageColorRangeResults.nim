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
import org/allbinary/media/image/analysis/ColorRangeInterface as ColorRangeInterfaceModule
export ColorRangeInterfaceModule

type
    ImageColorRangeResults* = ref object of JObject
        colorRangeInterface*: ColorRangeInterface
        matchingPixelsChecked*: int64
        totalPixelsChecked*: int64

proc newImageColorRangeResults*(): ImageColorRangeResults
proc initImageColorRangeResults*(this: ImageColorRangeResults)
method getColorRangeInterface*(this: ImageColorRangeResults): ColorRangeInterface {.base, discardable.}
method setColorRangeInterface*(this: ImageColorRangeResults, colorRangeInterface: ColorRangeInterface) {.base.}
method getMatchingPixelsChecked*(this: ImageColorRangeResults): int64 {.base, discardable.}
method setMatchingPixelsChecked*(this: ImageColorRangeResults, matchingPixelsChecked: int64) {.base.}
method addMatchingPixelsChecked*(this: ImageColorRangeResults) {.base.}
method getTotalPixelsChecked*(this: ImageColorRangeResults): int64 {.base, discardable.}
method addTotalPixelsChecked*(this: ImageColorRangeResults) {.base.}
method setTotalPixelsChecked*(this: ImageColorRangeResults, totalPixelsChecked: int64) {.base.}
method getPercent*(this: ImageColorRangeResults): float32 {.base, discardable.}

import org/allbinary/media/image/analysis/ColorRange as ColorRangeModule
export ColorRangeModule


# Java field initializers run after the base initializer
proc initFieldsImageColorRangeResults(this: ImageColorRangeResults) =
    
    this.matchingPixelsChecked = 0
    this.totalPixelsChecked = 0
    discard

proc initImageColorRangeResults*(this: ImageColorRangeResults) =
        this.initFieldsImageColorRangeResults()
        this.setColorRangeInterface(ColorRangeInterface(JObject(newColorRange())))

proc newImageColorRangeResults*(): ImageColorRangeResults =
    result = jnewNamed(ImageColorRangeResults(), "org.allbinary.media.image.analysis.ImageColorRangeResults")
    initImageColorRangeResults(result)

method getColorRangeInterface*(this: ImageColorRangeResults): ColorRangeInterface {.base, discardable.} =
        return this.colorRangeInterface

method setColorRangeInterface*(this: ImageColorRangeResults, colorRangeInterface: ColorRangeInterface) {.base.} =
        this.colorRangeInterface = colorRangeInterface

method getMatchingPixelsChecked*(this: ImageColorRangeResults): int64 {.base, discardable.} =
        return this.matchingPixelsChecked

method setMatchingPixelsChecked*(this: ImageColorRangeResults, matchingPixelsChecked: int64) {.base.} =
        this.matchingPixelsChecked = matchingPixelsChecked

method addMatchingPixelsChecked*(this: ImageColorRangeResults) {.base.} =
        this.matchingPixelsChecked = this.matchingPixelsChecked +% 1

method getTotalPixelsChecked*(this: ImageColorRangeResults): int64 {.base, discardable.} =
        return this.totalPixelsChecked

method addTotalPixelsChecked*(this: ImageColorRangeResults) {.base.} =
        this.totalPixelsChecked = this.totalPixelsChecked +% 1

method setTotalPixelsChecked*(this: ImageColorRangeResults, totalPixelsChecked: int64) {.base.} =
        this.totalPixelsChecked = totalPixelsChecked

method getPercent*(this: ImageColorRangeResults): float32 {.base, discardable.} =
        return (float32(this.getMatchingPixelsChecked()) / float32(float32(this.getTotalPixelsChecked())))

