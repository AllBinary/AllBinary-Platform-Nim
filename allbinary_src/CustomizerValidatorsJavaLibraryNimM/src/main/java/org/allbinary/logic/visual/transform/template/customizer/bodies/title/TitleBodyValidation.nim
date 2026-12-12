#[
 
  AllBinary Open License Version 1
  Copyright (c) 2011 AllBinary
  
  By agreeing to this license you and any business entity you represent are
  legally bound to the AllBinary Open License Version 1 leIIgal agreement.
  
  You may obtain the AllBinary Open License Version 1 legal agreement from
  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
  
  Created By: Travis Berthelot
   
]#
# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.template.customizer.bodies.title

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
import org/allbinary/logic/visual/transform/template/customizer/widgets/title/TitleNotRequiredValidation as TitleNotRequiredValidationModule
export TitleNotRequiredValidationModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule

type
    TitleBodyValidation* = ref object of Validation
        logUtil*: LogUtil
        body*: string
        titleValidation*: TitleNotRequiredValidation

converter jAsDomNodeInterface*(value: TitleBodyValidation): DomNodeInterface = cast[DomNodeInterface](value)
proc newTitleBodyValidation*(): TitleBodyValidation
proc newTitleBodyValidation*(document: Document): TitleBodyValidation
proc newTitleBodyValidation*(hashMap: HashMap): TitleBodyValidation
proc initTitleBodyValidation*(this: TitleBodyValidation)
proc initTitleBodyValidation*(this: TitleBodyValidation, document: Document)
proc initTitleBodyValidation*(this: TitleBodyValidation, hashMap: HashMap)
method getFormData*(this: TitleBodyValidation, hashMap: HashMap) {.base.}
method isValid*(this: TitleBodyValidation): bool {.discardable.}
method validationInfo*(this: TitleBodyValidation): string {.discardable.}
method toValidationInfoDoc*(this: TitleBodyValidation): Document {.discardable.}
method toValidationInfoNode*(this: TitleBodyValidation, document: Document): Node {.discardable.}
method toXmlNode*(this: TitleBodyValidation, document: Document): Node {.base, discardable.}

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
import org/allbinary/logic/visual/transform/template/customizer/bodies/BodyData as BodyDataModule
export BodyDataModule
import org/allbinary/logic/visual/transform/template/customizer/widgets/title/TitleData as TitleDataModule
export TitleDataModule
import org/w3c/dom/NodeList as NodeListModule
export NodeListModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsTitleBodyValidation(this: TitleBodyValidation) =
    this.logUtil = LogUtil.getInstance()
    
    
    discard

proc initTitleBodyValidation*(this: TitleBodyValidation) =
        initValidation(this)
        this.initFieldsTitleBodyValidation()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
        let stringUtil: StringUtil = StringUtil.getInstance()
        this.body = stringUtil.EMPTY_STRING
        this.titleValidation = newTitleNotRequiredValidation()

proc newTitleBodyValidation*(): TitleBodyValidation =
    result = jnewNamed(TitleBodyValidation(), "org.allbinary.logic.visual.transform.template.customizer.bodies.title.TitleBodyValidation")
    initTitleBodyValidation(result)

proc initTitleBodyValidation*(this: TitleBodyValidation, document: Document) =
        initValidation(this)
        this.initFieldsTitleBodyValidation()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            this.logUtil.putF(this.commonStrings.CONSTRUCTOR, this, "Constructor(document)")
        var nodeList: NodeList = document.getElementsByTagName(BodyData.getInstance().NAME)
        block:
            var index: int32 = 0
            while index < nodeList.getLength():
                defer: index = index +% 1
                var aBodyNode: Node = nodeList.item(index)
                var aBodyValueNode: Node = DomSearchHelper.getNode(DomData.VALUE, aBodyNode.getChildNodes())
                this.body = DomNodeHelper.getTextNodeValue(aBodyValueNode)
                var titleNode: Node = DomSearchHelper.getNode(TitleData.getInstance().NAME, aBodyNode.getChildNodes())
                this.titleValidation = newTitleNotRequiredValidation(titleNode)
                if index > 1:
                    if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                        this.logUtil.putF("To Many Body Nodes", this, this.commonStrings.CONSTRUCTOR)

proc newTitleBodyValidation*(document: Document): TitleBodyValidation =
    result = jnewNamed(TitleBodyValidation(), "org.allbinary.logic.visual.transform.template.customizer.bodies.title.TitleBodyValidation")
    initTitleBodyValidation(result, document)

proc initTitleBodyValidation*(this: TitleBodyValidation, hashMap: HashMap) =
        initValidation(this)
        this.initFieldsTitleBodyValidation()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            this.logUtil.putF(this.commonStrings.START, this, "Constructor(hashmap)")
        this.getFormData(hashMap)

proc newTitleBodyValidation*(hashMap: HashMap): TitleBodyValidation =
    result = jnewNamed(TitleBodyValidation(), "org.allbinary.logic.visual.transform.template.customizer.bodies.title.TitleBodyValidation")
    initTitleBodyValidation(result, hashMap)

method getFormData*(this: TitleBodyValidation, hashMap: HashMap) {.base.} =
        this.body = jCastString(hashMap.get(BodyData.getInstance().NAME))
        this.titleValidation = newTitleNotRequiredValidation(hashMap)

method isValid*(this: TitleBodyValidation): bool {.discardable.} =
        try:
            var isValid: bool = true
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                this.logUtil.putF("TitleBodyValidation", this, this.commonStrings.IS_VALID)
            if (not StringValidationUtil.getInstance().isValidNotRequired(this.body, BodyData.getInstance().MIN, AbSqlData.MAXBLOB)):
                isValid = false
            if (not this.titleValidation.isValid().booleanValue()):
                isValid = false
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                this.logUtil.putF(jstr("TitleBodyValidation: ") & jstr(isValid), this, this.commonStrings.IS_VALID)
            return isValid
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put("Failed to validate form", this, this.commonStrings.IS_VALID, e)
            return false

method validationInfo*(this: TitleBodyValidation): string {.discardable.} =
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
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtil.put("Failed to generate validation error info", this, "validationInfo()", e)
            return "Error Validating Form"

method toValidationInfoDoc*(this: TitleBodyValidation): Document {.discardable.} =
        return nil

method toValidationInfoNode*(this: TitleBodyValidation, document: Document): Node {.discardable.} =
        return nil

method toXmlNode*(this: TitleBodyValidation, document: Document): Node {.base, discardable.} =
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            this.logUtil.putF(jstr("Title Body: ") & jstr(this.body), this, "toXmlNode(document)")
        var node: Node = ModDomHelper.createNameValueNodes(document, BodyData.getInstance().NAME, this.body)
        node.appendChild(this.titleValidation.toXmlNode(document))
        return node

when declared(newTitleBodyValidationHook0):
    newTitleBodyValidationHook0 = proc (): Validation = newTitleBodyValidation()

when declared(newTitleBodyValidationHook1):
    newTitleBodyValidationHook1 = proc (document: Document): Validation = newTitleBodyValidation(document)

when declared(newTitleBodyValidationHook1):
    newTitleBodyValidationHook1 = proc (hashMap: HashMap): Validation = newTitleBodyValidation(hashMap)

