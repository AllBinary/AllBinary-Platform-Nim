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
# package org.allbinary.logic.visual.dhtml.style.css.property

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/control/validate/ValidationInterface as ValidationInterfaceModule
export ValidationInterfaceModule
import org/w3c/dom/Node as NodeModule
export NodeModule

type
    CssPropertyValidationFactory* = ref object of JObject

proc newCssPropertyValidationFactory*(): CssPropertyValidationFactory
proc initCssPropertyValidationFactory*(this: CssPropertyValidationFactory)
proc getInstance*(t: typedesc[CssPropertyValidationFactory], node: Node): ValidationInterface {.discardable.}

import org/allbinary/logic/visual/dhtml/style/css/property/font/FontFamilyValidation as FontFamilyValidationModule
export FontFamilyValidationModule


proc initCssPropertyValidationFactory*(this: CssPropertyValidationFactory) =
        discard
        discard

proc newCssPropertyValidationFactory*(): CssPropertyValidationFactory =
    result = jnewNamed(CssPropertyValidationFactory(), "org.allbinary.logic.visual.dhtml.style.css.property.CssPropertyValidationFactory")
    initCssPropertyValidationFactory(result)

proc getInstance*(t: typedesc[CssPropertyValidationFactory], node: Node): ValidationInterface {.discardable.} =
        return ValidationInterface(JObject(newFontFamilyValidation(node)))

when defined(jStaticCheck):
    proc jStaticCheckCssPropertyValidationFactory() {.used.} =
        discard CssPropertyValidationFactory.getInstance(default(Node))


