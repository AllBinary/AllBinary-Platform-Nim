#[
 
  AllBinary Open License Version 1
  Copyright (c) 2011 AllBinary
  
  By agreeing to this license you and any business entity you represent are
  legally bound to the AllBinary Open License Version 1 legal agreement.
  
  You may obtain the AllBinary Open License Version 1 legal agreement from
  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
  III
  Created By: Travis Berthelot
   
]#
# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.template.customizer.includes.meta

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
import org/allbinary/logic/visual/dhtml/html/head/meta/HtmlMetaAttributeData as HtmlMetaAttributeDataModule
export HtmlMetaAttributeDataModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule

type
    MetaValidation* = ref object of Validation
        logUtil*: LogUtil
        label*: string
        name*: string
        httpEquiv*: string
        content*: string

converter jAsDomNodeInterface*(value: MetaValidation): DomNodeInterface = cast[DomNodeInterface](value)
proc newMetaValidation*(htmlMetaAttributeData: HtmlMetaAttributeData, label: string, attributeValue: string, contentValue: string): MetaValidation
proc newMetaValidation*(document: Document): MetaValidation
proc initMetaValidation*(this: MetaValidation, htmlMetaAttributeData: HtmlMetaAttributeData, label: string, attributeValue: string, contentValue: string)
proc initMetaValidation*(this: MetaValidation, document: Document)
method isValid*(this: MetaValidation): bool {.discardable.}
method validationInfo*(this: MetaValidation): string {.discardable.}
method toValidationInfoDoc*(this: MetaValidation): Document {.discardable.}
method toValidationInfoNode*(this: MetaValidation, document: Document): Node {.discardable.}
method toHashMap*(this: MetaValidation): HashMap {.base, discardable.}
method toXmlNode*(this: MetaValidation, document: Document): Node {.base, discardable.}

import org/allbinary/data/tree/dom/ModDomHelper as ModDomHelperModule
export ModDomHelperModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/visual/dhtml/html/head/meta/HtmlMetaAttributeDataFactory as HtmlMetaAttributeDataFactoryModule
export HtmlMetaAttributeDataFactoryModule
import org/allbinary/logic/visual/dhtml/html/head/meta/HtmlMetaData as HtmlMetaDataModule
export HtmlMetaDataModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsMetaValidation(this: MetaValidation) =
    this.logUtil = LogUtil.getInstance()
    
    this.name = ""
    this.httpEquiv = ""
    
    discard

proc initMetaValidation*(this: MetaValidation, htmlMetaAttributeData: HtmlMetaAttributeData, label: string, attributeValue: string, contentValue: string) =
        initValidation(this)
        this.initFieldsMetaValidation()
        this.label = label
        if htmlMetaAttributeData.equals(HtmlMetaAttributeDataFactory.getInstance().HTTP_EQUIV):
            this.httpEquiv = attributeValue
            discard
        elif htmlMetaAttributeData.equals(HtmlMetaAttributeDataFactory.getInstance().NAME):
            this.name = attributeValue
        this.content = contentValue

proc newMetaValidation*(htmlMetaAttributeData: HtmlMetaAttributeData, label: string, attributeValue: string, contentValue: string): MetaValidation =
    result = jnewNamed(MetaValidation(), "org.allbinary.logic.visual.transform.template.customizer.includes.meta.MetaValidation")
    initMetaValidation(result, htmlMetaAttributeData, label, attributeValue, contentValue)

proc initMetaValidation*(this: MetaValidation, document: Document) =
        initValidation(this)
        this.initFieldsMetaValidation()
        raise newJException("Exception", CommonStrings.getInstance().NOT_IMPLEMENTED)

proc newMetaValidation*(document: Document): MetaValidation =
    result = jnewNamed(MetaValidation(), "org.allbinary.logic.visual.transform.template.customizer.includes.meta.MetaValidation")
    initMetaValidation(result, document)

method isValid*(this: MetaValidation): bool {.discardable.} =
        try:
            var valid: bool = true
            return valid
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put("Failed to validate form", this, this.commonStrings.IS_VALID, e)
            return false

method validationInfo*(this: MetaValidation): string {.discardable.} =
        try:
            var stringBuffer: StringMaker = newStringMaker()
            return stringBuffer.toString()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put("Failed to generate validation error info", this, "validationInfo()", e)
            return "Error Validating Form"

method toValidationInfoDoc*(this: MetaValidation): Document {.discardable.} =
        return nil

method toValidationInfoNode*(this: MetaValidation, document: Document): Node {.discardable.} =
        return nil

method toHashMap*(this: MetaValidation): HashMap {.base, discardable.} =
        var hashMap: HashMap = StdUtil.getInstance().createHashMap()
        var htmlMetaAttributeDataFactory: HtmlMetaAttributeDataFactory = HtmlMetaAttributeDataFactory.getInstance()
        hashMap.put(HtmlMetaData.getInstance().LABEL.toString(), this.label)
        hashMap.put(htmlMetaAttributeDataFactory.NAME.toString(), this.name)
        hashMap.put(htmlMetaAttributeDataFactory.HTTP_EQUIV.toString(), this.httpEquiv)
        hashMap.put(htmlMetaAttributeDataFactory.CONTENT.toString(), this.content)
        return hashMap

method toXmlNode*(this: MetaValidation, document: Document): Node {.base, discardable.} =
        var node: Node = ModDomHelper.createNameValueNodes(document, HtmlMetaData.getInstance().NAME.toString(), this.toHashMap())
        return node

when declared(newMetaValidationHook4):
    newMetaValidationHook4 = proc (htmlMetaAttributeData: HtmlMetaAttributeData, label: string, attributeValue: string, contentValue: string): Validation = newMetaValidation(htmlMetaAttributeData, label, attributeValue, contentValue)

when declared(newMetaValidationHook1):
    newMetaValidationHook1 = proc (document: Document): Validation = newMetaValidation(document)

