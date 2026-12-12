#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2025 AllBinary 
   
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
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/logic/control/validate/ValidationInterface as ValidationInterfaceModule
export ValidationInterfaceModule

type
    Validation* = ref object of ValidationInterface
        commonStrings*: CommonStrings

proc newValidation*(): Validation
method isValid*(this: Validation): bool {.discardable.}
method toValidationInfoNode*(this: Validation, document: Document): Node {.discardable.}
method toValidationInfoDoc*(this: Validation): Document {.discardable.}
method validationInfo*(this: Validation): string {.discardable.}



# Java field initializers run after the base initializer
proc initFieldsValidation(this: Validation) =
    this.commonStrings = CommonStrings.getInstance()
    discard

proc initValidation*(this: Validation) =
    this.initFieldsValidation()

proc newValidation*(): Validation =
    result = jnewNamed(Validation(), "org.allbinary.logic.control.validate.Validation")
    initValidation(result)

method isValid*(this: Validation): bool {.discardable.} =
        raise newJException("RuntimeException", "")

method toValidationInfoNode*(this: Validation, document: Document): Node {.discardable.} =
        raise newJException("RuntimeException", "")

method toValidationInfoDoc*(this: Validation): Document {.discardable.} =
        raise newJException("RuntimeException", "")

method validationInfo*(this: Validation): string {.discardable.} =
        raise newJException("RuntimeException", "")

