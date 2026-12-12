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
# package org.allbinary.logic.visual.transform.template.customizer.includes.style.css.template.retail

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Boolean as BooleanModule
export BooleanModule
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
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
    CssStyleValidation* = ref object of Validation
        logUtil*: LogUtil
        cssStyleElementVector*: BasicArrayList

converter jAsDomNodeInterface*(value: CssStyleValidation): DomNodeInterface = cast[DomNodeInterface](value)
proc newCssStyleValidation*(): CssStyleValidation
proc newCssStyleValidation*(document: Document): CssStyleValidation
proc newCssStyleValidation*(hashMap: HashMap): CssStyleValidation
proc initCssStyleValidation*(this: CssStyleValidation)
proc initCssStyleValidation*(this: CssStyleValidation, document: Document)
proc initCssStyleValidation*(this: CssStyleValidation, hashMap: HashMap)
method isValid*(this: CssStyleValidation): bool {.discardable.}
method validationInfo*(this: CssStyleValidation): string {.discardable.}
method toValidationInfoDoc*(this: CssStyleValidation): Document {.discardable.}
method toValidationInfoNode*(this: CssStyleValidation, document: Document): Node {.discardable.}
method toXmlNode*(this: CssStyleValidation, document: Document): Node {.base, discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/logic/control/validate/ValidationInterface as ValidationInterfaceModule
export ValidationInterfaceModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/visual/dhtml/style/StyleData as StyleDataModule
export StyleDataModule
import org/allbinary/logic/visual/dhtml/style/StylesData as StylesDataModule
export StylesDataModule
import org/allbinary/logic/visual/dhtml/style/StylesValidationFactory as StylesValidationFactoryModule
export StylesValidationFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsCssStyleValidation(this: CssStyleValidation) =
    this.logUtil = LogUtil.getInstance()
    
    discard

proc initCssStyleValidation*(this: CssStyleValidation) =
        initValidation(this)
        this.initFieldsCssStyleValidation()
        this.cssStyleElementVector = newBasicArrayListD()

proc newCssStyleValidation*(): CssStyleValidation =
    result = jnewNamed(CssStyleValidation(), "org.allbinary.logic.visual.transform.template.customizer.includes.style.css.template.retail.CssStyleValidation")
    initCssStyleValidation(result)

proc initCssStyleValidation*(this: CssStyleValidation, document: Document) =
        initValidation(this)
        this.initFieldsCssStyleValidation()
        this.cssStyleElementVector = StylesValidationFactory.getInstance().getInstance(document)

proc newCssStyleValidation*(document: Document): CssStyleValidation =
    result = jnewNamed(CssStyleValidation(), "org.allbinary.logic.visual.transform.template.customizer.includes.style.css.template.retail.CssStyleValidation")
    initCssStyleValidation(result, document)

proc initCssStyleValidation*(this: CssStyleValidation, hashMap: HashMap) =
        initValidation(this)
        this.initFieldsCssStyleValidation()
        this.cssStyleElementVector = StylesValidationFactory.getInstance(hashMap)

proc newCssStyleValidation*(hashMap: HashMap): CssStyleValidation =
    result = jnewNamed(CssStyleValidation(), "org.allbinary.logic.visual.transform.template.customizer.includes.style.css.template.retail.CssStyleValidation")
    initCssStyleValidation(result, hashMap)

method isValid*(this: CssStyleValidation): bool {.discardable.} =
        try:
            var isValid: bool = true
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.IS_VALID)
            var size: int32 = this.cssStyleElementVector.size()
            block:
                var i: int32 = 0
                while i < size:
                    defer: i = i +% 1
                    var styleValidationInterface: ValidationInterface = ValidationInterface(JObject(this.cssStyleElementVector.get(i)))
                    if (not styleValidationInterface.isValid().booleanValue()):
                        isValid = false
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                this.logUtil.putF(jstr("End: ") & jstr(isValid), this, this.commonStrings.IS_VALID)
            return isValid
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put("Failed to validate form", this, this.commonStrings.IS_VALID, e)
            return false

method validationInfo*(this: CssStyleValidation): string {.discardable.} =
        try:
            var stringBuffer: StringMaker = newStringMaker()
            return stringBuffer.toString()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtil.put("Failed to generate validation error info", this, "validationInfo()", e)
            return "Error Validating Form"

method toValidationInfoDoc*(this: CssStyleValidation): Document {.discardable.} =
        return nil

method toValidationInfoNode*(this: CssStyleValidation, document: Document): Node {.discardable.} =
        return nil

method toXmlNode*(this: CssStyleValidation, document: Document): Node {.base, discardable.} =
        var node: Node = document.createElement(StylesData.getInstance().NAME)
        var styleNode: Node = document.createElement(StyleData.getInstance().NAME)
        node.appendChild(styleNode)
        var size: int32 = this.cssStyleElementVector.size()
        block:
            var i: int32 = 0
            while i < size:
                defer: i = i +% 1
                var styleDomNodeInterface: DomNodeInterface = DomNodeInterface(JObject(this.cssStyleElementVector.get(i)))
                styleNode.appendChild(styleDomNodeInterface.toXmlNode(document))
        return node

when declared(newCssStyleValidationHook0):
    newCssStyleValidationHook0 = proc (): Validation = newCssStyleValidation()

when declared(newCssStyleValidationHook1):
    newCssStyleValidationHook1 = proc (document: Document): Validation = newCssStyleValidation(document)

when declared(newCssStyleValidationHook1):
    newCssStyleValidationHook1 = proc (hashMap: HashMap): Validation = newCssStyleValidation(hashMap)

