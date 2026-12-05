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
# package org.allbinary.logic.control.contraints.size

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/control/contraints/size/SizeConstraintInterface as SizeConstraintInterfaceModule
export SizeConstraintInterfaceModule

type
    TwoDimensionalConstraintInterface* = ref object of JObject

proc newTwoDimensionalConstraintInterface*(): TwoDimensionalConstraintInterface = TwoDimensionalConstraintInterface()



method getHeight*(this: TwoDimensionalConstraintInterface): SizeConstraintInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "getHeight")

method getWidth*(this: TwoDimensionalConstraintInterface): SizeConstraintInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "getWidth")

method setHeight*(this: TwoDimensionalConstraintInterface, heightSizeConstraintInterface: SizeConstraintInterface) {.base.} =
        raise newJException("AbstractMethodError", "setHeight")

method setWidth*(this: TwoDimensionalConstraintInterface, widthSizeConstraintInterface: SizeConstraintInterface) {.base.} =
        raise newJException("AbstractMethodError", "setWidth")

