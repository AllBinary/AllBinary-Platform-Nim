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
# package org.allbinary.logic.visual.transform.template.customizer.widgets.title

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Boolean as BooleanModule
export BooleanModule
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/control/validate/ValidationInterface as ValidationInterfaceModule
export ValidationInterfaceModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/logic/visual/transform/template/customizer/widgets/title/TitleView as TitleViewModule
export TitleViewModule

type
    TitleValidation* = ref object of TitleView
        logUtilOfTitleValidation*: LogUtil

converter jAsValidationInterface*(value: TitleValidation): ValidationInterface = cast[ValidationInterface](value)
proc newTitleValidation*(): TitleValidation
proc newTitleValidation*(node: Node): TitleValidation
proc newTitleValidation*(hashMap: HashMap): TitleValidation
proc initTitleValidation*(this: TitleValidation)
proc initTitleValidation*(this: TitleValidation, node: Node)
proc initTitleValidation*(this: TitleValidation, hashMap: HashMap)
method isValid*(this: TitleValidation): bool {.base, discardable.}
method validationInfo*(this: TitleValidation): string {.base, discardable.}
method toValidationInfoDoc*(this: TitleValidation): Document {.base, discardable.}
method toValidationInfoNode*(this: TitleValidation, document: Document): Node {.base, discardable.}

import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringValidationUtil as StringValidationUtilModule
export StringValidationUtilModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/logic/visual/transform/template/customizer/widgets/title/TitleData as TitleDataModule
export TitleDataModule


# Java field initializers run after the base initializer
proc initFieldsTitleValidation(this: TitleValidation) =
    this.logUtilOfTitleValidation = LogUtil.getInstance()
    discard

proc initTitleValidation*(this: TitleValidation) =
        initTitleView(this)
        this.initFieldsTitleValidation()

proc newTitleValidation*(): TitleValidation =
    result = jnewNamed(TitleValidation(), "org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleValidation")
    initTitleValidation(result)

proc initTitleValidation*(this: TitleValidation, node: Node) =
        initTitleView(this, node)
        this.initFieldsTitleValidation()

proc newTitleValidation*(node: Node): TitleValidation =
    result = jnewNamed(TitleValidation(), "org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleValidation")
    initTitleValidation(result, node)

proc initTitleValidation*(this: TitleValidation, hashMap: HashMap) =
        initTitleView(this, hashMap)
        this.initFieldsTitleValidation()

proc newTitleValidation*(hashMap: HashMap): TitleValidation =
    result = jnewNamed(TitleValidation(), "org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleValidation")
    initTitleValidation(result, hashMap)

method isValid*(this: TitleValidation): bool {.base, discardable.} =
        try:
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                this.logUtilOfTitleValidation.putF("TitleValidation", this, this.commonStrings.IS_VALID)
            var valid: bool = true
            if (not StringValidationUtil.getInstance().isValidRequired(this.getTitle(), 1, TitleData.getInstance().MAXLEN)):
                valid = false
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                this.logUtilOfTitleValidation.putF(jstr("TitleValidation: ") & jstr(valid), this, this.commonStrings.IS_VALID)
            return valid
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfTitleValidation.put("Failed to validate form", this, this.commonStrings.IS_VALID, e)
            return false

method validationInfo*(this: TitleValidation): string {.base, discardable.} =
        try:
            var stringBuffer: StringMaker = newStringMaker()
            stringBuffer.append("Title is not valid.")
            return stringBuffer.toString()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfTitleValidation.put("Failed to generate validation error info", this, "validationInfo()", e)
            return "Error Validating Form"

method toValidationInfoDoc*(this: TitleValidation): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: TitleValidation, document: Document): Node {.base, discardable.} =
        return nil

when declared(newTitleValidationHook0):
    newTitleValidationHook0 = proc (): TitleView = newTitleValidation()

when declared(newTitleValidationHook1):
    newTitleValidationHook1 = proc (node: Node): TitleView = newTitleValidation(node)

when declared(newTitleValidationHook1):
    newTitleValidationHook1 = proc (hashMap: HashMap): TitleView = newTitleValidation(hashMap)

