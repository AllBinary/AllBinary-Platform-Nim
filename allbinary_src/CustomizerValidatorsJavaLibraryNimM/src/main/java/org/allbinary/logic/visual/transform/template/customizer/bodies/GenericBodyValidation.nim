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
# package org.allbinary.logic.visual.transform.template.customizer.bodies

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
    GenericBodyValidation* = ref object of Validation
        logUtil*: LogUtil
        body*: string

converter jAsDomNodeInterface*(value: GenericBodyValidation): DomNodeInterface = cast[DomNodeInterface](value)
proc newGenericBodyValidation*(): GenericBodyValidation
proc newGenericBodyValidation*(document: Document): GenericBodyValidation
proc newGenericBodyValidation*(hashMap: HashMap): GenericBodyValidation
proc initGenericBodyValidation*(this: GenericBodyValidation)
proc initGenericBodyValidation*(this: GenericBodyValidation, document: Document)
proc initGenericBodyValidation*(this: GenericBodyValidation, hashMap: HashMap)
method getFormData*(this: GenericBodyValidation, hashMap: HashMap) {.base.}
method isValid*(this: GenericBodyValidation): bool {.discardable.}
method validationInfo*(this: GenericBodyValidation): string {.discardable.}
method toValidationInfoDoc*(this: GenericBodyValidation): Document {.discardable.}
method toValidationInfoNode*(this: GenericBodyValidation, document: Document): Node {.discardable.}
method toXmlNode*(this: GenericBodyValidation, document: Document): Node {.base, discardable.}

import org/allbinary/data/tree/dom/DomData as DomDataModule
export DomDataModule
import org/allbinary/data/tree/dom/DomNodeHelper as DomNodeHelperModule
export DomNodeHelperModule
import org/allbinary/data/tree/dom/DomSearchHelper as DomSearchHelperModule
export DomSearchHelperModule
import org/allbinary/data/tree/dom/ModDomHelper as ModDomHelperModule
export ModDomHelperModule
import org/allbinary/logic/communication/sql/AbSqlData as AbSqlDataModule
export AbSqlDataModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/logic/string/StringValidationUtil as StringValidationUtilModule
export StringValidationUtilModule
import org/w3c/dom/NodeList as NodeListModule
export NodeListModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/logic/visual/transform/template/customizer/bodies/BodyData as BodyDataModule
export BodyDataModule


# Java field initializers run after the base initializer
proc initFieldsGenericBodyValidation(this: GenericBodyValidation) =
    this.logUtil = LogUtil.getInstance()
    
    discard

proc initGenericBodyValidation*(this: GenericBodyValidation) =
        initValidation(this)
        this.initFieldsGenericBodyValidation()
        this.body = StringUtil.getInstance().EMPTY_STRING

proc newGenericBodyValidation*(): GenericBodyValidation =
    result = jnewNamed(GenericBodyValidation(), "org.allbinary.logic.visual.transform.template.customizer.bodies.GenericBodyValidation")
    initGenericBodyValidation(result)

proc initGenericBodyValidation*(this: GenericBodyValidation, document: Document) =
        initValidation(this)
        this.initFieldsGenericBodyValidation()
        var nodeList: NodeList = document.getElementsByTagName(BodyData.getInstance().NAME)
        block:
            var index: int32 = 0
            while index < nodeList.getLength():
                defer: index = index +% 1
                var aBodyNode: Node = nodeList.item(index)
                var aBodyValueNode: Node = DomSearchHelper.getNode(DomData.VALUE, aBodyNode.getChildNodes())
                this.body = DomNodeHelper.getTextNodeValue(aBodyValueNode)

proc newGenericBodyValidation*(document: Document): GenericBodyValidation =
    result = jnewNamed(GenericBodyValidation(), "org.allbinary.logic.visual.transform.template.customizer.bodies.GenericBodyValidation")
    initGenericBodyValidation(result, document)

proc initGenericBodyValidation*(this: GenericBodyValidation, hashMap: HashMap) =
        initValidation(this)
        this.initFieldsGenericBodyValidation()
        this.getFormData(hashMap)

proc newGenericBodyValidation*(hashMap: HashMap): GenericBodyValidation =
    result = jnewNamed(GenericBodyValidation(), "org.allbinary.logic.visual.transform.template.customizer.bodies.GenericBodyValidation")
    initGenericBodyValidation(result, hashMap)

method getFormData*(this: GenericBodyValidation, hashMap: HashMap) {.base.} =
        this.body = jCastString(hashMap.get(BodyData.getInstance().NAME))

method isValid*(this: GenericBodyValidation): bool {.discardable.} =
        try:
            var isValid: bool = true
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.IS_VALID)
            if (not StringValidationUtil.getInstance().isValidNotRequired(this.body, BodyData.getInstance().MIN, AbSqlData.MAXBLOB)):
                isValid = false
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                this.logUtil.putF(jstr("BodyValidation: ") & jstr(isValid), this, this.commonStrings.IS_VALID)
            return isValid
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put("Failed to validate form", this, this.commonStrings.IS_VALID, e)
            return false

method validationInfo*(this: GenericBodyValidation): string {.discardable.} =
        try:
            var stringBuffer: StringMaker = newStringMaker()
            block:
                stringBuffer.append("Error: Data submitted is < ")
                stringBuffer.appendint(BodyData.getInstance().MIN)
                stringBuffer.append(" or > ")
                stringBuffer.appendint(AbSqlData.MAXBLOB)
            return stringBuffer.toString()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put("Failed to generate validation error info", this, "validationInfo()", e)
            return "Error Validating Form"

method toValidationInfoDoc*(this: GenericBodyValidation): Document {.discardable.} =
        return nil

method toValidationInfoNode*(this: GenericBodyValidation, document: Document): Node {.discardable.} =
        return nil

method toXmlNode*(this: GenericBodyValidation, document: Document): Node {.base, discardable.} =
        var node: Node = ModDomHelper.createNameValueNodes(document, BodyData.getInstance().NAME, this.body)
        return node

when declared(newGenericBodyValidationHook0):
    newGenericBodyValidationHook0 = proc (): Validation = newGenericBodyValidation()

when declared(newGenericBodyValidationHook1):
    newGenericBodyValidationHook1 = proc (document: Document): Validation = newGenericBodyValidation(document)

when declared(newGenericBodyValidationHook1):
    newGenericBodyValidationHook1 = proc (hashMap: HashMap): Validation = newGenericBodyValidation(hashMap)

