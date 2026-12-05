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
import org/allbinary/media/image/analysis/Color as ColorModule
export ColorModule

type
    ColorRangeInterface* = ref object of JObject

proc newColorRangeInterface*(): ColorRangeInterface = ColorRangeInterface()



method getMinRed*(this: ColorRangeInterface): int32 {.base, discardable.} =
        raise newJException("AbstractMethodError", "getMinRed")

method setMinRed*(this: ColorRangeInterface, minRed: int32) {.base.} =
        raise newJException("AbstractMethodError", "setMinRed")

method getMaxRed*(this: ColorRangeInterface): int32 {.base, discardable.} =
        raise newJException("AbstractMethodError", "getMaxRed")

method setMaxRed*(this: ColorRangeInterface, maxRed: int32) {.base.} =
        raise newJException("AbstractMethodError", "setMaxRed")

method getMinGreen*(this: ColorRangeInterface): int32 {.base, discardable.} =
        raise newJException("AbstractMethodError", "getMinGreen")

method setMinGreen*(this: ColorRangeInterface, minGreen: int32) {.base.} =
        raise newJException("AbstractMethodError", "setMinGreen")

method getMaxGreen*(this: ColorRangeInterface): int32 {.base, discardable.} =
        raise newJException("AbstractMethodError", "getMaxGreen")

method setMaxGreen*(this: ColorRangeInterface, maxGreen: int32) {.base.} =
        raise newJException("AbstractMethodError", "setMaxGreen")

method getMinBlue*(this: ColorRangeInterface): int32 {.base, discardable.} =
        raise newJException("AbstractMethodError", "getMinBlue")

method setMinBlue*(this: ColorRangeInterface, minBlue: int32) {.base.} =
        raise newJException("AbstractMethodError", "setMinBlue")

method getMaxBlue*(this: ColorRangeInterface): int32 {.base, discardable.} =
        raise newJException("AbstractMethodError", "getMaxBlue")

method setMaxBlue*(this: ColorRangeInterface, maxBlue: int32) {.base.} =
        raise newJException("AbstractMethodError", "setMaxBlue")

method isInRange*(this: ColorRangeInterface, color: Color): bool {.base, discardable.} =
        raise newJException("AbstractMethodError", "isInRange")

