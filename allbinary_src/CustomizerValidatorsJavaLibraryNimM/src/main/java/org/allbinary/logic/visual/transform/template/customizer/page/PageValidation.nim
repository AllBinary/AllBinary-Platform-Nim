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
# package org.allbinary.logic.visual.transform.template.customizer.page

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
import org/allbinary/logic/visual/transform/template/customizer/widgets/title/TitleValidation as TitleValidationModule
export TitleValidationModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule

type
    PageValidation* = ref object of Validation
        logUtil*: LogUtil
        title*: TitleValidation

converter jAsDomNodeInterface*(value: PageValidation): DomNodeInterface = cast[DomNodeInterface](value)
proc newPageValidation*(): PageValidation
proc newPageValidation*(document: Document): PageValidation
proc newPageValidation*(hashMap: HashMap): PageValidation
proc initPageValidation*(this: PageValidation)
proc initPageValidation*(this: PageValidation, document: Document)
proc initPageValidation*(this: PageValidation, hashMap: HashMap)
method getFormData*(this: PageValidation, hashMap: HashMap) {.base.}
method isValid*(this: PageValidation): bool {.discardable.}
method validationInfo*(this: PageValidation): string {.discardable.}
method toValidationInfoDoc*(this: PageValidation): Document {.discardable.}
method toValidationInfoNode*(this: PageValidation, document: Document): Node {.discardable.}
method toXmlNode*(this: PageValidation, document: Document): Node {.base, discardable.}

import org/allbinary/business/page/PageData as PageDataModule
export PageDataModule
import org/allbinary/data/tree/dom/DomSearchHelper as DomSearchHelperModule
export DomSearchHelperModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/visual/transform/template/customizer/widgets/title/TitleData as TitleDataModule
export TitleDataModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsPageValidation(this: PageValidation) =
    this.logUtil = LogUtil.getInstance()
    
    discard

proc initPageValidation*(this: PageValidation) =
        initValidation(this)
        this.initFieldsPageValidation()
        this.title = newTitleValidation()

proc newPageValidation*(): PageValidation =
    result = jnewNamed(PageValidation(), "org.allbinary.logic.visual.transform.template.customizer.page.PageValidation")
    initPageValidation(result)

proc initPageValidation*(this: PageValidation, document: Document) =
        initValidation(this)
        this.initFieldsPageValidation()
        var node: Node = DomSearchHelper.getNode(TitleData.getInstance().NAME, document.getElementsByTagName(PageData.getInstance().NAME))
        this.title = newTitleValidation(node)

proc newPageValidation*(document: Document): PageValidation =
    result = jnewNamed(PageValidation(), "org.allbinary.logic.visual.transform.template.customizer.page.PageValidation")
    initPageValidation(result, document)

proc initPageValidation*(this: PageValidation, hashMap: HashMap) =
        initValidation(this)
        this.initFieldsPageValidation()
        this.getFormData(hashMap)

proc newPageValidation*(hashMap: HashMap): PageValidation =
    result = jnewNamed(PageValidation(), "org.allbinary.logic.visual.transform.template.customizer.page.PageValidation")
    initPageValidation(result, hashMap)

method getFormData*(this: PageValidation, hashMap: HashMap) {.base.} =
        this.title = newTitleValidation(hashMap)

method isValid*(this: PageValidation): bool {.discardable.} =
        try:
            var valid: bool = true
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                this.logUtil.putF("PageValidation", this, this.commonStrings.IS_VALID)
            if (not this.title.isValid().booleanValue()):
                valid = false
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                this.logUtil.putF(jstr("PageValidation: ") & jstr(valid), this, this.commonStrings.IS_VALID)
            return valid
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put("Failed to validate form", this, this.commonStrings.IS_VALID, e)
            return false

method validationInfo*(this: PageValidation): string {.discardable.} =
        try:
            var stringBuffer: StringMaker = newStringMaker()
            if (not this.title.isValid().booleanValue()):
                stringBuffer.append(this.title.validationInfo())
            return stringBuffer.toString()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put("Failed to generate validation error info", this, "validationInfo()", e)
            return "Error Validating Form"

method toValidationInfoDoc*(this: PageValidation): Document {.discardable.} =
        return nil

method toValidationInfoNode*(this: PageValidation, document: Document): Node {.discardable.} =
        return nil

method toXmlNode*(this: PageValidation, document: Document): Node {.base, discardable.} =
        var node: Node = document.createElement(PageData.getInstance().NAME)
        node.appendChild(this.title.toXmlNode(document))
        return node

when declared(newPageValidationHook0):
    newPageValidationHook0 = proc (): Validation = newPageValidation()

when declared(newPageValidationHook1):
    newPageValidationHook1 = proc (document: Document): Validation = newPageValidation(document)

when declared(newPageValidationHook1):
    newPageValidationHook1 = proc (hashMap: HashMap): Validation = newPageValidation(hashMap)

