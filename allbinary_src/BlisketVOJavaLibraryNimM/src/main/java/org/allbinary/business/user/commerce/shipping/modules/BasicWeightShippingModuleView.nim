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
# package org.allbinary.business.user.commerce.shipping.modules

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Boolean as BooleanModule
export BooleanModule
import org/allbinary/data/tree/dom/DomNodeInterface as DomNodeInterfaceModule
export DomNodeInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/business/user/commerce/shipping/modules/BasicWeightShippingModule as BasicWeightShippingModuleModule
export BasicWeightShippingModuleModule

type
    BasicWeightShippingModuleView* = ref object of BasicWeightShippingModule
        logUtil*: LogUtil

converter jAsDomNodeInterface*(value: BasicWeightShippingModuleView): DomNodeInterface = cast[DomNodeInterface](value)
proc newBasicWeightShippingModuleView*(): BasicWeightShippingModuleView
proc initBasicWeightShippingModuleView*(this: BasicWeightShippingModuleView)
method isValid*(this: BasicWeightShippingModuleView): bool {.base, discardable.}
method toValidationInfoDoc*(this: BasicWeightShippingModuleView): Document {.base, discardable.}
method toValidationInfoNode*(this: BasicWeightShippingModuleView, document: Document): Node {.base, discardable.}
method validationInfo*(this: BasicWeightShippingModuleView): string {.base, discardable.}
method toXmlNode*(this: BasicWeightShippingModuleView, document: Document): Node {.base, discardable.}
method toXmlDoc*(this: BasicWeightShippingModuleView): Document {.base, discardable.}
method view*(this: BasicWeightShippingModuleView): string {.base, discardable.}

import org/allbinary/business/user/commerce/shipping/ShippingMethodData as ShippingMethodDataModule
export ShippingMethodDataModule
import org/allbinary/data/tree/dom/ModDomHelper as ModDomHelperModule
export ModDomHelperModule
import org/allbinary/data/tree/dom/document/DomDocumentHelper as DomDocumentHelperModule
export DomDocumentHelperModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsBasicWeightShippingModuleView(this: BasicWeightShippingModuleView) =
    this.logUtil = LogUtil.getInstance()
    discard

proc initBasicWeightShippingModuleView*(this: BasicWeightShippingModuleView) =
        initBasicWeightShippingModule(this)
        this.initFieldsBasicWeightShippingModuleView()
        discard

proc newBasicWeightShippingModuleView*(): BasicWeightShippingModuleView =
    result = jnewNamed(BasicWeightShippingModuleView(), "org.allbinary.business.user.commerce.shipping.modules.BasicWeightShippingModuleView")
    initBasicWeightShippingModuleView(result)

method isValid*(this: BasicWeightShippingModuleView): bool {.base, discardable.} =
        return nil

method toValidationInfoDoc*(this: BasicWeightShippingModuleView): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: BasicWeightShippingModuleView, document: Document): Node {.base, discardable.} =
        return nil

method validationInfo*(this: BasicWeightShippingModuleView): string {.base, discardable.} =
        return ""

method toXmlNode*(this: BasicWeightShippingModuleView, document: Document): Node {.base, discardable.} =
        try:
            var shippingMethodNode: Node = document.createElement(ShippingMethodData.NAME)
            shippingMethodNode.appendChild(ModDomHelper.createNameValueNodes(document, ShippingMethodData.NAME, this.getName()))
            shippingMethodNode.appendChild(ModDomHelper.createNameValueNodes(document, ShippingMethodData.DESCRIPTION, this.getDescription()))
            return shippingMethodNode
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "toXmlNode", e)
            return nil

method toXmlDoc*(this: BasicWeightShippingModuleView): Document {.base, discardable.} =
        try:
            var document: Document = DomDocumentHelper.create()
            return document
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "toXmlDoc", e)
            return nil

method view*(this: BasicWeightShippingModuleView): string {.base, discardable.} =
        try:
            return this.commonStrings.NOT_IMPLEMENTED
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "view", e)
            return ""

when declared(newBasicWeightShippingModuleViewHook0):
    newBasicWeightShippingModuleViewHook0 = proc (): BasicWeightShippingModule = newBasicWeightShippingModuleView()

