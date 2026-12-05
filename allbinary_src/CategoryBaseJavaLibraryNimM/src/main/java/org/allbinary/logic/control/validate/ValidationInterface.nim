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
import java/lang/Boolean as BooleanModule
export BooleanModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule

type
    ValidationInterface* = ref object of JObject

proc newValidationInterface*(): ValidationInterface = ValidationInterface()



method isValid*(this: ValidationInterface): bool {.base, discardable.} =
        raise newJException("AbstractMethodError", "isValid")

method toValidationInfoNode*(this: ValidationInterface, document: Document): Node {.base, discardable.} =
        raise newJException("AbstractMethodError", "toValidationInfoNode")

method toValidationInfoDoc*(this: ValidationInterface): Document {.base, discardable.} =
        raise newJException("AbstractMethodError", "toValidationInfoDoc")

method validationInfo*(this: ValidationInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "validationInfo")

