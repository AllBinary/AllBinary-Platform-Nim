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
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/logic/control/validate/ValidatorBase as ValidatorBaseModule
export ValidatorBaseModule

type
    GenericValidator* = ref object of ValidatorBase

proc newGenericValidator*(): GenericValidator
proc initGenericValidator*(this: GenericValidator)
method toValidationInfoDoc*(this: GenericValidator): Document {.base, discardable.}
method toValidationInfoNode*(this: GenericValidator, document: Document): Node {.base, discardable.}



proc initGenericValidator*(this: GenericValidator) =
        initValidatorBase(this)
        discard
        discard

proc newGenericValidator*(): GenericValidator =
    result = jnewNamed(GenericValidator(), "org.allbinary.logic.control.validate.GenericValidator")
    initGenericValidator(result)

method toValidationInfoDoc*(this: GenericValidator): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: GenericValidator, document: Document): Node {.base, discardable.} =
        return nil

when declared(newGenericValidatorHook0):
    newGenericValidatorHook0 = proc (): ValidatorBase = newGenericValidator()

