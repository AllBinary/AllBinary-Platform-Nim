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

type
    ColorAverage* = ref object of JObject
        avgRed*: float32
        avgGreen*: float32
        avgBlue*: float32

proc newColorAverage*(): ColorAverage
proc initColorAverage*(this: ColorAverage)
method toString*(this: ColorAverage): string {.discardable.}
method getAvgRed*(this: ColorAverage): float32 {.base, discardable.}
method setAvgRed*(this: ColorAverage, avgRed: float32) {.base.}
method getAvgGreen*(this: ColorAverage): float32 {.base, discardable.}
method setAvgGreen*(this: ColorAverage, avgGreen: float32) {.base.}
method getAvgBlue*(this: ColorAverage): float32 {.base, discardable.}
method setAvgBlue*(this: ColorAverage, avgBlue: float32) {.base.}

import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule


# Java field initializers run after the base initializer
proc initFieldsColorAverage(this: ColorAverage) =
    this.avgRed = 0.0'f32
    this.avgGreen = 0.0'f32
    this.avgBlue = 0.0'f32
    discard

proc initColorAverage*(this: ColorAverage) =
        this.initFieldsColorAverage()
        this.setAvgRed(0)
        this.setAvgGreen(0)
        this.setAvgBlue(0)

proc newColorAverage*(): ColorAverage =
    result = jnewNamed(ColorAverage(), "org.allbinary.media.image.analysis.ColorAverage")
    initColorAverage(result)

method toString*(this: ColorAverage): string {.discardable.} =
        var stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append("getAvgRed(): ")
        stringBuffer.appendfloat(this.getAvgRed())
        stringBuffer.append(CommonSeps.getInstance().NEW_LINE)
        stringBuffer.append("getAvgRed(): ")
        stringBuffer.appendfloat(this.getAvgRed())
        stringBuffer.append(CommonSeps.getInstance().NEW_LINE)
        stringBuffer.append("getAvgGreen(): ")
        stringBuffer.appendfloat(this.getAvgGreen())
        stringBuffer.append(CommonSeps.getInstance().NEW_LINE)
        return stringBuffer.toString()

method getAvgRed*(this: ColorAverage): float32 {.base, discardable.} =
        return this.avgRed

method setAvgRed*(this: ColorAverage, avgRed: float32) {.base.} =
        this.avgRed = avgRed

method getAvgGreen*(this: ColorAverage): float32 {.base, discardable.} =
        return this.avgGreen

method setAvgGreen*(this: ColorAverage, avgGreen: float32) {.base.} =
        this.avgGreen = avgGreen

method getAvgBlue*(this: ColorAverage): float32 {.base, discardable.} =
        return this.avgBlue

method setAvgBlue*(this: ColorAverage, avgBlue: float32) {.base.} =
        this.avgBlue = avgBlue

