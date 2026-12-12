#[
 
  AllBinary Open License Version 1
  Copyright (c) 2011 AllBinary
  
  By agreeing to this license you and any business entity you represent are
  legally bound to the AllBinary Open License Version 1 legal agreement.
  
  You may obtain the AllBinary Open License Version 1 legal agreement from
  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
  II
  Created By: Travis Berthelot
   
]#
# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.template.customizer.includes.meta

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Boolean as BooleanModule
export BooleanModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/context/modules/storefront/StoreFrontInterface as StoreFrontInterfaceModule
export StoreFrontInterfaceModule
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
    MetasValidation* = ref object of Validation
        logUtil*: LogUtil
        storeFrontInterface*: StoreFrontInterface
        metaValidationVector*: BasicArrayList

converter jAsDomNodeInterface*(value: MetasValidation): DomNodeInterface = cast[DomNodeInterface](value)
proc newMetasValidation*(storeName: string): MetasValidation
proc newMetasValidation*(document: Document): MetasValidation
proc initMetasValidation*(this: MetasValidation, storeName: string)
proc initMetasValidation*(this: MetasValidation, document: Document)
method isValid*(this: MetasValidation): bool {.discardable.}
method validationInfo*(this: MetasValidation): string {.discardable.}
method toValidationInfoDoc*(this: MetasValidation): Document {.discardable.}
method toValidationInfoNode*(this: MetasValidation, document: Document): Node {.discardable.}
method toXmlNode*(this: MetasValidation, document: Document): Node {.base, discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/business/context/modules/storefront/StoreFrontFactory as StoreFrontFactoryModule
export StoreFrontFactoryModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/visual/dhtml/html/head/meta/HtmlMetaAttributeDataFactory as HtmlMetaAttributeDataFactoryModule
export HtmlMetaAttributeDataFactoryModule
import org/allbinary/logic/visual/dhtml/html/head/meta/HtmlMetaAttributeValuesData as HtmlMetaAttributeValuesDataModule
export HtmlMetaAttributeValuesDataModule
import org/allbinary/logic/visual/dhtml/html/head/meta/HtmlMetasData as HtmlMetasDataModule
export HtmlMetasDataModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/logic/visual/transform/template/customizer/includes/meta/MetaValidation as MetaValidationModule
export MetaValidationModule


# Java field initializers run after the base initializer
proc initFieldsMetasValidation(this: MetasValidation) =
    this.logUtil = LogUtil.getInstance()
    
    
    discard

proc initMetasValidation*(this: MetasValidation, storeName: string) =
        initValidation(this)
        this.initFieldsMetasValidation()
        this.storeFrontInterface = StoreFrontFactory.getInstance(storeName)
        this.metaValidationVector = newBasicArrayListD()
        var contentValue: string = jstr(this.storeFrontInterface.getName()) & jstr(" E-Commerce Site")
        var keywordsMetaValidation: MetaValidation = newMetaValidation(HtmlMetaAttributeDataFactory.getInstance().NAME, "Keywords", HtmlMetaAttributeValuesData.getInstance().KEYWORDS, contentValue)
        var abstractMetaValidation: MetaValidation = newMetaValidation(HtmlMetaAttributeDataFactory.getInstance().NAME, "Abstract", HtmlMetaAttributeValuesData.getInstance().ABSTRACT, contentValue)
        var descriptionMetaValidation: MetaValidation = newMetaValidation(HtmlMetaAttributeDataFactory.getInstance().NAME, "Description", HtmlMetaAttributeValuesData.getInstance().DESCRIPTION, contentValue)
        this.metaValidationVector.add(keywordsMetaValidation)
        this.metaValidationVector.add(abstractMetaValidation)
        this.metaValidationVector.add(descriptionMetaValidation)

proc newMetasValidation*(storeName: string): MetasValidation =
    result = jnewNamed(MetasValidation(), "org.allbinary.logic.visual.transform.template.customizer.includes.meta.MetasValidation")
    initMetasValidation(result, storeName)

proc initMetasValidation*(this: MetasValidation, document: Document) =
        initValidation(this)
        this.initFieldsMetasValidation()
        raise newJException("Exception", CommonStrings.getInstance().NOT_IMPLEMENTED)

proc newMetasValidation*(document: Document): MetasValidation =
    result = jnewNamed(MetasValidation(), "org.allbinary.logic.visual.transform.template.customizer.includes.meta.MetasValidation")
    initMetasValidation(result, document)

method isValid*(this: MetasValidation): bool {.discardable.} =
        try:
            var valid: bool = true
            return valid
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put("Failed to validate form", this, this.commonStrings.IS_VALID, e)
            return false

method validationInfo*(this: MetasValidation): string {.discardable.} =
        try:
            var stringBuffer: StringMaker = newStringMaker()
            return stringBuffer.toString()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put("Failed to generate validation error info", this, "validationInfo()", e)
            return "Error Validating Form"

method toValidationInfoDoc*(this: MetasValidation): Document {.discardable.} =
        return nil

method toValidationInfoNode*(this: MetasValidation, document: Document): Node {.discardable.} =
        return nil

method toXmlNode*(this: MetasValidation, document: Document): Node {.base, discardable.} =
        var node: Node = document.createElement(HtmlMetasData.getInstance().NAME)
        var metaArray: JArray[MetaValidation] = cast[JArray[MetaValidation]](this.metaValidationVector.toArrayType(newJArray[MetaValidation](this.metaValidationVector.size(), default(MetaValidation))))
        var size: int32 = metaArray.length
        block:
            var i: int32 = 0
            while i < size:
                defer: i = i +% 1
                var metaValidation: MetaValidation = metaArray[i]
                node.appendChild(metaValidation.toXmlNode(document))
        return node

when declared(newMetasValidationHook1):
    newMetasValidationHook1 = proc (storeName: string): Validation = newMetasValidation(storeName)

when declared(newMetasValidationHook1):
    newMetasValidationHook1 = proc (document: Document): Validation = newMetasValidation(document)

