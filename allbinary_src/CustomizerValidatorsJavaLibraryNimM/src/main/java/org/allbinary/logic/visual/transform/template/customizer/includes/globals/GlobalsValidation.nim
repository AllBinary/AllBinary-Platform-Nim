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
# package org.allbinary.logic.visual.transform.template.customizer.includes.globals

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Boolean as BooleanModule
export BooleanModule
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
    GlobalsValidation* = ref object of Validation
        logUtil*: LogUtil
        storeFrontInterface*: StoreFrontInterface

converter jAsDomNodeInterface*(value: GlobalsValidation): DomNodeInterface = cast[DomNodeInterface](value)
proc newGlobalsValidation*(storeName: string): GlobalsValidation
proc newGlobalsValidation*(document: Document): GlobalsValidation
proc initGlobalsValidation*(this: GlobalsValidation, storeName: string)
proc initGlobalsValidation*(this: GlobalsValidation, document: Document)
method isValid*(this: GlobalsValidation): bool {.discardable.}
method validationInfo*(this: GlobalsValidation): string {.discardable.}
method toValidationInfoDoc*(this: GlobalsValidation): Document {.discardable.}
method toValidationInfoNode*(this: GlobalsValidation, document: Document): Node {.discardable.}
method toXmlNode*(this: GlobalsValidation, document: Document): Node {.base, discardable.}

import org/allbinary/business/context/modules/storefront/StoreFrontFactory as StoreFrontFactoryModule
export StoreFrontFactoryModule
import org/allbinary/business/context/modules/storefront/StoreFrontView as StoreFrontViewModule
export StoreFrontViewModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/logic/visual/transform/template/customizer/includes/globals/GlobalsData as GlobalsDataModule
export GlobalsDataModule


# Java field initializers run after the base initializer
proc initFieldsGlobalsValidation(this: GlobalsValidation) =
    this.logUtil = LogUtil.getInstance()
    
    discard

proc initGlobalsValidation*(this: GlobalsValidation, storeName: string) =
        initValidation(this)
        this.initFieldsGlobalsValidation()
        this.storeFrontInterface = StoreFrontFactory.getInstance(storeName)

proc newGlobalsValidation*(storeName: string): GlobalsValidation =
    result = jnewNamed(GlobalsValidation(), "org.allbinary.logic.visual.transform.template.customizer.includes.globals.GlobalsValidation")
    initGlobalsValidation(result, storeName)

proc initGlobalsValidation*(this: GlobalsValidation, document: Document) =
        initValidation(this)
        this.initFieldsGlobalsValidation()
        raise newJException("Exception", CommonStrings.getInstance().NOT_IMPLEMENTED)

proc newGlobalsValidation*(document: Document): GlobalsValidation =
    result = jnewNamed(GlobalsValidation(), "org.allbinary.logic.visual.transform.template.customizer.includes.globals.GlobalsValidation")
    initGlobalsValidation(result, document)

method isValid*(this: GlobalsValidation): bool {.discardable.} =
        try:
            var valid: bool = true
            return valid
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put("Failed to validate form", this, this.commonStrings.IS_VALID, e)
            return false

method validationInfo*(this: GlobalsValidation): string {.discardable.} =
        try:
            var stringBuffer: StringMaker = newStringMaker()
            return stringBuffer.toString()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put("Failed to generate validation error info", this, "validationInfo()", e)
            return "Error Validating Form"

method toValidationInfoDoc*(this: GlobalsValidation): Document {.discardable.} =
        return nil

method toValidationInfoNode*(this: GlobalsValidation, document: Document): Node {.discardable.} =
        return nil

method toXmlNode*(this: GlobalsValidation, document: Document): Node {.base, discardable.} =
        var node: Node = document.createElement(GlobalsData.NAME)
        node.appendChild(newStoreFrontView(this.storeFrontInterface).toXmlNode(document))
        return node

when declared(newGlobalsValidationHook1):
    newGlobalsValidationHook1 = proc (storeName: string): Validation = newGlobalsValidation(storeName)

when declared(newGlobalsValidationHook1):
    newGlobalsValidationHook1 = proc (document: Document): Validation = newGlobalsValidation(document)

