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
# package org.allbinary.logic.visual.dhtml.style.css.property.font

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
import org/allbinary/logic/visual/dhtml/style/css/property/font/FontFamilyView as FontFamilyViewModule
export FontFamilyViewModule

type
    FontFamilyValidation* = ref object of FontFamilyView
        logUtil*: LogUtil

converter jAsValidationInterface*(value: FontFamilyValidation): ValidationInterface = cast[ValidationInterface](value)
proc newFontFamilyValidation*(): FontFamilyValidation
proc newFontFamilyValidation*(node: Node): FontFamilyValidation
proc initFontFamilyValidation*(this: FontFamilyValidation)
proc initFontFamilyValidation*(this: FontFamilyValidation, node: Node)
method isValid*(this: FontFamilyValidation): bool {.base, discardable.}
method validationInfo*(this: FontFamilyValidation): string {.base, discardable.}
method toValidationInfoDoc*(this: FontFamilyValidation): Document {.base, discardable.}
method toValidationInfoNode*(this: FontFamilyValidation, document: Document): Node {.base, discardable.}

import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsFontFamilyValidation(this: FontFamilyValidation) =
    this.logUtil = LogUtil.getInstance()
    discard

proc initFontFamilyValidation*(this: FontFamilyValidation) =
        initFontFamilyView(this)
        this.initFieldsFontFamilyValidation()

proc newFontFamilyValidation*(): FontFamilyValidation =
    result = jnewNamed(FontFamilyValidation(), "org.allbinary.logic.visual.dhtml.style.css.property.font.FontFamilyValidation")
    initFontFamilyValidation(result)

proc initFontFamilyValidation*(this: FontFamilyValidation, node: Node) =
        initFontFamilyView(this, node)
        this.initFieldsFontFamilyValidation()

proc newFontFamilyValidation*(node: Node): FontFamilyValidation =
    result = jnewNamed(FontFamilyValidation(), "org.allbinary.logic.visual.dhtml.style.css.property.font.FontFamilyValidation")
    initFontFamilyValidation(result, node)

method isValid*(this: FontFamilyValidation): bool {.base, discardable.} =
        try:
            var valid: bool = true
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                this.logUtil.putF("FontFamilyValidation", this, this.commonStrings.IS_VALID)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                this.logUtil.putF(jstr("CssValidation: ") & jstr(valid), this, this.commonStrings.IS_VALID)
            return valid
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtil.put("Failed to validate data", this, this.commonStrings.IS_VALID, e)
            return false

method validationInfo*(this: FontFamilyValidation): string {.base, discardable.} =
        try:
            var stringBuffer: StringMaker = newStringMaker()
            stringBuffer.append("Css Font Family Property Validation Error")
            return stringBuffer.toString()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtil.put("Failed to generate validation info error", this, "validationInfo()", e)
            return "Error Validating Data"

method toValidationInfoDoc*(this: FontFamilyValidation): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: FontFamilyValidation, document: Document): Node {.base, discardable.} =
        return nil

when declared(newFontFamilyValidationHook0):
    newFontFamilyValidationHook0 = proc (): FontFamilyView = newFontFamilyValidation()

when declared(newFontFamilyValidationHook1):
    newFontFamilyValidationHook1 = proc (node: Node): FontFamilyView = newFontFamilyValidation(node)

