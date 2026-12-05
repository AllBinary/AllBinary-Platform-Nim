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
# package org.allbinary.input.automation.actions.script.condition

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/media/image/analysis/ColorRangeInterface as ColorRangeInterfaceModule
export ColorRangeInterfaceModule
import org/allbinary/input/automation/actions/script/condition/Point as PointModule
export PointModule

type
    ColorAtActionScriptConditionInterface* = ref object of JObject

proc newColorAtActionScriptConditionInterface*(): ColorAtActionScriptConditionInterface = ColorAtActionScriptConditionInterface()



method getPoint*(this: ColorAtActionScriptConditionInterface): Point {.base, discardable.} =
        raise newJException("AbstractMethodError", "getPoint")

method setPoint*(this: ColorAtActionScriptConditionInterface, point: Point) {.base.} =
        raise newJException("AbstractMethodError", "setPoint")

method getColorRangeInterface*(this: ColorAtActionScriptConditionInterface): ColorRangeInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "getColorRangeInterface")

method setColorRangeInterface*(this: ColorAtActionScriptConditionInterface, colorRangeInterface: ColorRangeInterface) {.base.} =
        raise newJException("AbstractMethodError", "setColorRangeInterface")

method log*(this: ColorAtActionScriptConditionInterface) {.base.} =
        raise newJException("AbstractMethodError", "log")

