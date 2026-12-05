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
# package org.allbinary.logic.control.validate

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/visual/transform/TransformInterface as TransformInterfaceModule
export TransformInterfaceModule
import org/allbinary/logic/control/validate/ValidationInterface as ValidationInterfaceModule
export ValidationInterfaceModule

type
    ValidationComponentInterface* = ref object of TransformInterface

converter jAsValidationInterface*(value: ValidationComponentInterface): ValidationInterface = cast[ValidationInterface](value)
proc newValidationComponentInterface*(): ValidationComponentInterface = ValidationComponentInterface()



