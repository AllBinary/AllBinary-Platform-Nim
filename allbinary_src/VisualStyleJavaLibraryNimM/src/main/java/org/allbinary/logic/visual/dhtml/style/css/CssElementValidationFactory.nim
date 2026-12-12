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
# package org.allbinary.logic.visual.dhtml.style.css

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/control/validate/ValidationInterface as ValidationInterfaceModule
export ValidationInterfaceModule
import org/w3c/dom/Node as NodeModule
export NodeModule

type
    CssElementValidationFactory* = ref object of JObject

proc newCssElementValidationFactory*(): CssElementValidationFactory
proc initCssElementValidationFactory*(this: CssElementValidationFactory)
proc getInstance*(t: typedesc[CssElementValidationFactory], node: Node): ValidationInterface {.discardable.}

import org/allbinary/logic/visual/dhtml/style/css/CssElementValidation as CssElementValidationModule
export CssElementValidationModule


proc initCssElementValidationFactory*(this: CssElementValidationFactory) =
        discard
        discard

proc newCssElementValidationFactory*(): CssElementValidationFactory =
    result = jnewNamed(CssElementValidationFactory(), "org.allbinary.logic.visual.dhtml.style.css.CssElementValidationFactory")
    initCssElementValidationFactory(result)

proc getInstance*(t: typedesc[CssElementValidationFactory], node: Node): ValidationInterface {.discardable.} =
        return ValidationInterface(JObject(newCssElementValidation(node)))

when defined(jStaticCheck):
    proc jStaticCheckCssElementValidationFactory() {.used.} =
        discard CssElementValidationFactory.getInstance(default(Node))


