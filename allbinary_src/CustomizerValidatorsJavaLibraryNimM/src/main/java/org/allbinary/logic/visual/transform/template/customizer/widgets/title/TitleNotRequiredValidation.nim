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
    TitleNotRequiredValidation* = ref object of TitleView
        logUtilOfTitleNotRequiredValidation*: LogUtil

converter jAsValidationInterface*(value: TitleNotRequiredValidation): ValidationInterface = cast[ValidationInterface](value)
proc newTitleNotRequiredValidation*(): TitleNotRequiredValidation
proc newTitleNotRequiredValidation*(node: Node): TitleNotRequiredValidation
proc newTitleNotRequiredValidation*(hashMap: HashMap): TitleNotRequiredValidation
proc initTitleNotRequiredValidation*(this: TitleNotRequiredValidation)
proc initTitleNotRequiredValidation*(this: TitleNotRequiredValidation, node: Node)
proc initTitleNotRequiredValidation*(this: TitleNotRequiredValidation, hashMap: HashMap)
method isValid*(this: TitleNotRequiredValidation): bool {.base, discardable.}
method validationInfo*(this: TitleNotRequiredValidation): string {.base, discardable.}
method toValidationInfoDoc*(this: TitleNotRequiredValidation): Document {.base, discardable.}
method toValidationInfoNode*(this: TitleNotRequiredValidation, document: Document): Node {.base, discardable.}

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
proc initFieldsTitleNotRequiredValidation(this: TitleNotRequiredValidation) =
    this.logUtilOfTitleNotRequiredValidation = LogUtil.getInstance()
    discard

proc initTitleNotRequiredValidation*(this: TitleNotRequiredValidation) =
        initTitleView(this)
        this.initFieldsTitleNotRequiredValidation()

proc newTitleNotRequiredValidation*(): TitleNotRequiredValidation =
    result = jnewNamed(TitleNotRequiredValidation(), "org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleNotRequiredValidation")
    initTitleNotRequiredValidation(result)

proc initTitleNotRequiredValidation*(this: TitleNotRequiredValidation, node: Node) =
        initTitleView(this, node)
        this.initFieldsTitleNotRequiredValidation()

proc newTitleNotRequiredValidation*(node: Node): TitleNotRequiredValidation =
    result = jnewNamed(TitleNotRequiredValidation(), "org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleNotRequiredValidation")
    initTitleNotRequiredValidation(result, node)

proc initTitleNotRequiredValidation*(this: TitleNotRequiredValidation, hashMap: HashMap) =
        initTitleView(this, hashMap)
        this.initFieldsTitleNotRequiredValidation()

proc newTitleNotRequiredValidation*(hashMap: HashMap): TitleNotRequiredValidation =
    result = jnewNamed(TitleNotRequiredValidation(), "org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleNotRequiredValidation")
    initTitleNotRequiredValidation(result, hashMap)

method isValid*(this: TitleNotRequiredValidation): bool {.base, discardable.} =
        try:
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                this.logUtilOfTitleNotRequiredValidation.putF(this.commonStrings.START, this, this.commonStrings.IS_VALID)
            var valid: bool = true
            if (not StringValidationUtil.getInstance().isValidNotRequired(this.getTitle(), 0, TitleData.getInstance().MAXLEN)):
                valid = false
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                var stringBuffer: StringMaker = newStringMaker()
                stringBuffer.append("Title: ")
                stringBuffer.append(this.getTitle())
                stringBuffer.append("End: ")
                stringBuffer.appendboolean(valid)
                this.logUtilOfTitleNotRequiredValidation.putF(stringBuffer.toString(), this, this.commonStrings.IS_VALID)
            return valid
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfTitleNotRequiredValidation.put("Failed to validate form", this, this.commonStrings.IS_VALID, e)
            return false

method validationInfo*(this: TitleNotRequiredValidation): string {.base, discardable.} =
        try:
            var stringBuffer: StringMaker = newStringMaker()
            stringBuffer.append("Title is not valid.")
            return stringBuffer.toString()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfTitleNotRequiredValidation.put("Failed to generate validation error info", this, "validationInfo()", e)
            return "Error Validating Form"

method toValidationInfoDoc*(this: TitleNotRequiredValidation): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: TitleNotRequiredValidation, document: Document): Node {.base, discardable.} =
        return nil

when declared(newTitleNotRequiredValidationHook0):
    newTitleNotRequiredValidationHook0 = proc (): TitleView = newTitleNotRequiredValidation()

when declared(newTitleNotRequiredValidationHook1):
    newTitleNotRequiredValidationHook1 = proc (node: Node): TitleView = newTitleNotRequiredValidation(node)

when declared(newTitleNotRequiredValidationHook1):
    newTitleNotRequiredValidationHook1 = proc (hashMap: HashMap): TitleView = newTitleNotRequiredValidation(hashMap)

