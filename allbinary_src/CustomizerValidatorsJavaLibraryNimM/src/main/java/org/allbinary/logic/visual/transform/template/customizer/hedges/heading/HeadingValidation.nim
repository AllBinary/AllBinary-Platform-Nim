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
# package org.allbinary.logic.visual.transform.template.customizer.hedges.heading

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
import org/allbinary/logic/visual/transform/template/customizer/widgets/logo/LogoValidation as LogoValidationModule
export LogoValidationModule
import org/allbinary/logic/visual/transform/template/customizer/widgets/title/TitleValidation as TitleValidationModule
export TitleValidationModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule

type
    HeadingValidation* = ref object of Validation
        logUtil*: LogUtil
        title*: TitleValidation
        logo*: LogoValidation

converter jAsDomNodeInterface*(value: HeadingValidation): DomNodeInterface = cast[DomNodeInterface](value)
proc newHeadingValidation*(): HeadingValidation
proc newHeadingValidation*(document: Document): HeadingValidation
proc newHeadingValidation*(hashMap: HashMap): HeadingValidation
proc initHeadingValidation*(this: HeadingValidation)
proc initHeadingValidation*(this: HeadingValidation, document: Document)
proc initHeadingValidation*(this: HeadingValidation, hashMap: HashMap)
method getFormData*(this: HeadingValidation, hashMap: HashMap) {.base.}
method isValid*(this: HeadingValidation): bool {.discardable.}
method validationInfo*(this: HeadingValidation): string {.discardable.}
method toValidationInfoDoc*(this: HeadingValidation): Document {.discardable.}
method toValidationInfoNode*(this: HeadingValidation, document: Document): Node {.discardable.}
method toXmlNode*(this: HeadingValidation, document: Document): Node {.base, discardable.}

import org/allbinary/data/tree/dom/DomSearchHelper as DomSearchHelperModule
export DomSearchHelperModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/visual/transform/template/customizer/widgets/logo/LogoData as LogoDataModule
export LogoDataModule
import org/allbinary/logic/visual/transform/template/customizer/widgets/title/TitleData as TitleDataModule
export TitleDataModule
import org/w3c/dom/NodeList as NodeListModule
export NodeListModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/logic/visual/transform/template/customizer/hedges/heading/HeadingData as HeadingDataModule
export HeadingDataModule


# Java field initializers run after the base initializer
proc initFieldsHeadingValidation(this: HeadingValidation) =
    this.logUtil = LogUtil.getInstance()
    
    
    discard

proc initHeadingValidation*(this: HeadingValidation) =
        initValidation(this)
        this.initFieldsHeadingValidation()
        this.title = newTitleValidation()
        this.logo = newLogoValidation()

proc newHeadingValidation*(): HeadingValidation =
    result = jnewNamed(HeadingValidation(), "org.allbinary.logic.visual.transform.template.customizer.hedges.heading.HeadingValidation")
    initHeadingValidation(result)

proc initHeadingValidation*(this: HeadingValidation, document: Document) =
        initValidation(this)
        this.initFieldsHeadingValidation()
        var headingNodeList: NodeList = document.getElementsByTagName(HeadingData.NAME)
        var titleNode: Node = DomSearchHelper.getNode(TitleData.getInstance().NAME, headingNodeList.item(0).getChildNodes())
        var logoNode: Node = DomSearchHelper.getNode(LogoData.getInstance().NAME, headingNodeList.item(0).getChildNodes())
        this.title = newTitleValidation(titleNode)
        this.logo = newLogoValidation(logoNode)

proc newHeadingValidation*(document: Document): HeadingValidation =
    result = jnewNamed(HeadingValidation(), "org.allbinary.logic.visual.transform.template.customizer.hedges.heading.HeadingValidation")
    initHeadingValidation(result, document)

proc initHeadingValidation*(this: HeadingValidation, hashMap: HashMap) =
        initValidation(this)
        this.initFieldsHeadingValidation()
        this.getFormData(hashMap)

proc newHeadingValidation*(hashMap: HashMap): HeadingValidation =
    result = jnewNamed(HeadingValidation(), "org.allbinary.logic.visual.transform.template.customizer.hedges.heading.HeadingValidation")
    initHeadingValidation(result, hashMap)

method getFormData*(this: HeadingValidation, hashMap: HashMap) {.base.} =
        this.title = newTitleValidation(hashMap)
        this.logo = newLogoValidation(hashMap)

method isValid*(this: HeadingValidation): bool {.discardable.} =
        try:
            var valid: bool = true
            var titleValid: bool = true
            var logoValid: bool = true
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.IS_VALID)
            if (not this.title.isValid().booleanValue()):
                titleValid = false
            if (not this.logo.isValid().booleanValue()):
                logoValid = false
                discard
            else:
                this.logo.processLogoFile()
            if (not titleValid.booleanValue()) and (not logoValid.booleanValue()):
                valid = false
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                this.logUtil.putF(jstr("HeadingValidation: ") & jstr(valid), this, this.commonStrings.IS_VALID)
            return valid
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put("Failed to validate form", this, this.commonStrings.IS_VALID, e)
            return false

method validationInfo*(this: HeadingValidation): string {.discardable.} =
        try:
            var valid: bool = true
            var titleValid: bool = true
            var logoValid: bool = true
            var stringBuffer: StringMaker = newStringMaker()
            if (not this.title.isValid().booleanValue()):
                titleValid = false
            if (not this.logo.isValid().booleanValue()):
                logoValid = false
            if (not titleValid.booleanValue()) and (not logoValid.booleanValue()):
                valid = false
            if (not valid.booleanValue()):
                stringBuffer.append("Include a title and/or logo for the header.")
            return stringBuffer.toString()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put("Failed to generate validation error info", this, "validationInfo()", e)
            return "Error Validating Form"

method toValidationInfoDoc*(this: HeadingValidation): Document {.discardable.} =
        return nil

method toValidationInfoNode*(this: HeadingValidation, document: Document): Node {.discardable.} =
        return nil

method toXmlNode*(this: HeadingValidation, document: Document): Node {.base, discardable.} =
        var node: Node = document.createElement(HeadingData.NAME)
        node.appendChild(this.logo.toXmlNode(document))
        node.appendChild(this.title.toXmlNode(document))
        return node

when declared(newHeadingValidationHook0):
    newHeadingValidationHook0 = proc (): Validation = newHeadingValidation()

when declared(newHeadingValidationHook1):
    newHeadingValidationHook1 = proc (document: Document): Validation = newHeadingValidation(document)

when declared(newHeadingValidationHook1):
    newHeadingValidationHook1 = proc (hashMap: HashMap): Validation = newHeadingValidation(hashMap)

