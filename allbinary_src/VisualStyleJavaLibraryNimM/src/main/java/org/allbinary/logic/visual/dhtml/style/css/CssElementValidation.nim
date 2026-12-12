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
import java/lang/Boolean as BooleanModule
export BooleanModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/control/validate/ValidationInterface as ValidationInterfaceModule
export ValidationInterfaceModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/logic/visual/dhtml/style/css/CssElementView as CssElementViewModule
export CssElementViewModule

type
    CssElementValidation* = ref object of CssElementView
        logUtilOfCssElementValidation*: LogUtil

converter jAsValidationInterface*(value: CssElementValidation): ValidationInterface = cast[ValidationInterface](value)
proc newCssElementValidation*(): CssElementValidation
proc newCssElementValidation*(node: Node): CssElementValidation
proc initCssElementValidation*(this: CssElementValidation)
proc initCssElementValidation*(this: CssElementValidation, node: Node)
method isValid*(this: CssElementValidation): bool {.base, discardable.}
method validationInfo*(this: CssElementValidation): string {.base, discardable.}
method toValidationInfoDoc*(this: CssElementValidation): Document {.base, discardable.}
method toValidationInfoNode*(this: CssElementValidation, document: Document): Node {.base, discardable.}

import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsCssElementValidation(this: CssElementValidation) =
    this.logUtilOfCssElementValidation = LogUtil.getInstance()
    discard

proc initCssElementValidation*(this: CssElementValidation) =
        initCssElementView(this)
        this.initFieldsCssElementValidation()

proc newCssElementValidation*(): CssElementValidation =
    result = jnewNamed(CssElementValidation(), "org.allbinary.logic.visual.dhtml.style.css.CssElementValidation")
    initCssElementValidation(result)

proc initCssElementValidation*(this: CssElementValidation, node: Node) =
        initCssElementView(this, node)
        this.initFieldsCssElementValidation()

proc newCssElementValidation*(node: Node): CssElementValidation =
    result = jnewNamed(CssElementValidation(), "org.allbinary.logic.visual.dhtml.style.css.CssElementValidation")
    initCssElementValidation(result, node)

method isValid*(this: CssElementValidation): bool {.base, discardable.} =
        try:
            var valid: bool = true
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                this.logUtilOfCssElementValidation.putF("CssElementValidation", this, this.commonStrings.IS_VALID)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                this.logUtilOfCssElementValidation.putF(jstr("CssElementValidation: ") & jstr(valid), this, this.commonStrings.IS_VALID)
            return valid
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfCssElementValidation.put("Failed to validate data", this, this.commonStrings.IS_VALID, e)
            return false

method validationInfo*(this: CssElementValidation): string {.base, discardable.} =
        try:
            var stringBuffer: StringMaker = newStringMaker()
            stringBuffer.append(this.getValue())
            stringBuffer.append(" Css Style is not valid.")
            return stringBuffer.toString()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfCssElementValidation.put("Failed to generate validation info error", this, "validationInfo()", e)
            return "Error Validating Data"

method toValidationInfoDoc*(this: CssElementValidation): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: CssElementValidation, document: Document): Node {.base, discardable.} =
        return nil

when declared(newCssElementValidationHook0):
    newCssElementValidationHook0 = proc (): CssElementView = newCssElementValidation()

when declared(newCssElementValidationHook1):
    newCssElementValidationHook1 = proc (node: Node): CssElementView = newCssElementValidation(node)

