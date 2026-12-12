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
# package org.allbinary.logic.visual.transform.template.customizer.includes.style.css

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Boolean as BooleanModule
export BooleanModule
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/data/tree/dom/DomNodeInterface as DomNodeInterfaceModule
export DomNodeInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/control/validate/Validation as ValidationModule
export ValidationModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule

type
    GenericCssStyleValidation* = ref object of Validation
        logUtil*: LogUtil

converter jAsDomNodeInterface*(value: GenericCssStyleValidation): DomNodeInterface = cast[DomNodeInterface](value)
proc newGenericCssStyleValidation*(): GenericCssStyleValidation
proc newGenericCssStyleValidation*(document: Document): GenericCssStyleValidation
proc newGenericCssStyleValidation*(hashMap: HashMap): GenericCssStyleValidation
proc initGenericCssStyleValidation*(this: GenericCssStyleValidation)
proc initGenericCssStyleValidation*(this: GenericCssStyleValidation, document: Document)
proc initGenericCssStyleValidation*(this: GenericCssStyleValidation, hashMap: HashMap)
method getFormData*(this: GenericCssStyleValidation, hashMap: HashMap) {.base.}
method isValid*(this: GenericCssStyleValidation): bool {.discardable.}
method validationInfo*(this: GenericCssStyleValidation): string {.discardable.}
method toValidationInfoDoc*(this: GenericCssStyleValidation): Document {.discardable.}
method toValidationInfoNode*(this: GenericCssStyleValidation, document: Document): Node {.discardable.}
method toXmlNode*(this: GenericCssStyleValidation, document: Document): Node {.base, discardable.}

import org/allbinary/data/tree/dom/ModDomHelper as ModDomHelperModule
export ModDomHelperModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/logic/visual/dhtml/style/StylesData as StylesDataModule
export StylesDataModule
import org/allbinary/logic/visual/transform/template/customizer/bodies/BodyData as BodyDataModule
export BodyDataModule
import org/w3c/dom/NodeList as NodeListModule
export NodeListModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsGenericCssStyleValidation(this: GenericCssStyleValidation) =
    this.logUtil = LogUtil.getInstance()
    discard

proc initGenericCssStyleValidation*(this: GenericCssStyleValidation) =
        initValidation(this)
        this.initFieldsGenericCssStyleValidation()
        discard

proc newGenericCssStyleValidation*(): GenericCssStyleValidation =
    result = jnewNamed(GenericCssStyleValidation(), "org.allbinary.logic.visual.transform.template.customizer.includes.style.css.GenericCssStyleValidation")
    initGenericCssStyleValidation(result)

proc initGenericCssStyleValidation*(this: GenericCssStyleValidation, document: Document) =
        initValidation(this)
        this.initFieldsGenericCssStyleValidation()
        var nodeList: NodeList = document.getElementsByTagName(StylesData.getInstance().NAME)

proc newGenericCssStyleValidation*(document: Document): GenericCssStyleValidation =
    result = jnewNamed(GenericCssStyleValidation(), "org.allbinary.logic.visual.transform.template.customizer.includes.style.css.GenericCssStyleValidation")
    initGenericCssStyleValidation(result, document)

proc initGenericCssStyleValidation*(this: GenericCssStyleValidation, hashMap: HashMap) =
        initValidation(this)
        this.initFieldsGenericCssStyleValidation()
        this.getFormData(hashMap)

proc newGenericCssStyleValidation*(hashMap: HashMap): GenericCssStyleValidation =
    result = jnewNamed(GenericCssStyleValidation(), "org.allbinary.logic.visual.transform.template.customizer.includes.style.css.GenericCssStyleValidation")
    initGenericCssStyleValidation(result, hashMap)

method getFormData*(this: GenericCssStyleValidation, hashMap: HashMap) {.base.} =
        discard

method isValid*(this: GenericCssStyleValidation): bool {.discardable.} =
        try:
            var isValid: bool = true
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.IS_VALID)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                this.logUtil.putF(jstr("End: ") & jstr(isValid), this, this.commonStrings.IS_VALID)
            return isValid
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put("Failed to validate form", this, this.commonStrings.IS_VALID, e)
            return false

method validationInfo*(this: GenericCssStyleValidation): string {.discardable.} =
        try:
            var stringBuffer: StringMaker = newStringMaker()
            return stringBuffer.toString()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtil.put("Failed to generate validation error info", this, "validationInfo()", e)
            return "Error Validating Form"

method toValidationInfoDoc*(this: GenericCssStyleValidation): Document {.discardable.} =
        return nil

method toValidationInfoNode*(this: GenericCssStyleValidation, document: Document): Node {.discardable.} =
        return nil

method toXmlNode*(this: GenericCssStyleValidation, document: Document): Node {.base, discardable.} =
        var node: Node = ModDomHelper.createNameValueNodes(document, BodyData.getInstance().NAME, StringUtil.getInstance().EMPTY_STRING)
        return node

when declared(newGenericCssStyleValidationHook0):
    newGenericCssStyleValidationHook0 = proc (): Validation = newGenericCssStyleValidation()

when declared(newGenericCssStyleValidationHook1):
    newGenericCssStyleValidationHook1 = proc (document: Document): Validation = newGenericCssStyleValidation(document)

when declared(newGenericCssStyleValidationHook1):
    newGenericCssStyleValidationHook1 = proc (hashMap: HashMap): Validation = newGenericCssStyleValidation(hashMap)

