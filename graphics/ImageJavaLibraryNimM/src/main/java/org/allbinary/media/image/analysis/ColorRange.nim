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
import org/allbinary/media/image/analysis/Color as ColorModule
export ColorModule

type
    ColorRange* = ref object of ColorRangeInterface
        minRed*: int32
        maxRed*: int32
        minGreen*: int32
        maxGreen*: int32
        minBlue*: int32
        maxBlue*: int32

proc newColorRange*(): ColorRange
proc initColorRange*(this: ColorRange)
method getMinRed*(this: ColorRange): int32 {.discardable.}
method setMinRed*(this: ColorRange, minRed: int32)
method getMaxRed*(this: ColorRange): int32 {.discardable.}
method setMaxRed*(this: ColorRange, maxRed: int32)
method getMinGreen*(this: ColorRange): int32 {.discardable.}
method setMinGreen*(this: ColorRange, minGreen: int32)
method getMaxGreen*(this: ColorRange): int32 {.discardable.}
method setMaxGreen*(this: ColorRange, maxGreen: int32)
method getMinBlue*(this: ColorRange): int32 {.discardable.}
method setMinBlue*(this: ColorRange, minBlue: int32)
method getMaxBlue*(this: ColorRange): int32 {.discardable.}
method setMaxBlue*(this: ColorRange, maxBlue: int32)
method isInRange*(this: ColorRange, color: Color): bool {.discardable.}
method toString*(this: ColorRange): string {.discardable.}

import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule


# Java field initializers run after the base initializer
proc initFieldsColorRange(this: ColorRange) =
    
    
    
    
    
    
    discard

proc initColorRange*(this: ColorRange) =
        this.initFieldsColorRange()
        this.minRed = 0
        this.maxRed = 0
        this.minGreen = 0
        this.maxGreen = 0
        this.minBlue = 0
        this.maxBlue = 0

proc newColorRange*(): ColorRange =
    result = jnewNamed(ColorRange(), "org.allbinary.media.image.analysis.ColorRange")
    initColorRange(result)

method getMinRed*(this: ColorRange): int32 {.discardable.} =
        return this.minRed

method setMinRed*(this: ColorRange, minRed: int32) =
        this.minRed = minRed

method getMaxRed*(this: ColorRange): int32 {.discardable.} =
        return this.maxRed

method setMaxRed*(this: ColorRange, maxRed: int32) =
        this.maxRed = maxRed

method getMinGreen*(this: ColorRange): int32 {.discardable.} =
        return this.minGreen

method setMinGreen*(this: ColorRange, minGreen: int32) =
        this.minGreen = minGreen

method getMaxGreen*(this: ColorRange): int32 {.discardable.} =
        return this.maxGreen

method setMaxGreen*(this: ColorRange, maxGreen: int32) =
        this.maxGreen = maxGreen

method getMinBlue*(this: ColorRange): int32 {.discardable.} =
        return this.minBlue

method setMinBlue*(this: ColorRange, minBlue: int32) =
        this.minBlue = minBlue

method getMaxBlue*(this: ColorRange): int32 {.discardable.} =
        return this.maxBlue

method setMaxBlue*(this: ColorRange, maxBlue: int32) =
        this.maxBlue = maxBlue

method isInRange*(this: ColorRange, color: Color): bool {.discardable.} =
        if color.getRed() >= this.getMinRed() and color.getRed() <= this.getMaxRed() and color.getGreen() >= this.getMinGreen() and color.getGreen() <= this.getMaxGreen() and color.getBlue() >= this.getMinBlue() and color.getBlue() <= this.getMaxBlue():
            return true
        else:
            return false

method toString*(this: ColorRange): string {.discardable.} =
        var stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append("getMinRed(): ")
        stringBuffer.appendint(this.getMinRed())
        stringBuffer.append(CommonSeps.getInstance().NEW_LINE)
        stringBuffer.append("getMaxRed(): ")
        stringBuffer.appendint(this.getMaxRed())
        stringBuffer.append(CommonSeps.getInstance().NEW_LINE)
        stringBuffer.append("getMinGreen(): ")
        stringBuffer.appendint(this.getMinGreen())
        stringBuffer.append(CommonSeps.getInstance().NEW_LINE)
        stringBuffer.append("getMaxGreen(): ")
        stringBuffer.appendint(this.getMaxGreen())
        stringBuffer.append(CommonSeps.getInstance().NEW_LINE)
        stringBuffer.append("getMinBlue(): ")
        stringBuffer.appendint(this.getMinGreen())
        stringBuffer.append(CommonSeps.getInstance().NEW_LINE)
        stringBuffer.append("getMaxBlue(): ")
        stringBuffer.appendint(this.getMaxBlue())
        return stringBuffer.toString()

