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
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/allbinary/business/user/commerce/shipping/modules/PickUpShippingModule as PickUpShippingModuleModule
export PickUpShippingModuleModule

type
    PickUpShippingModuleView* = ref object of PickUpShippingModule
        logUtil*: LogUtil

converter jAsDomNodeInterface*(value: PickUpShippingModuleView): DomNodeInterface = cast[DomNodeInterface](value)
proc newPickUpShippingModuleView*(): PickUpShippingModuleView
proc initPickUpShippingModuleView*(this: PickUpShippingModuleView)
method isValid*(this: PickUpShippingModuleView): bool {.base, discardable.}
method toValidationInfoDoc*(this: PickUpShippingModuleView): Document {.base, discardable.}
method toValidationInfoNode*(this: PickUpShippingModuleView, document: Document): Node {.base, discardable.}
method toXmlDoc*(this: PickUpShippingModuleView): Document {.base, discardable.}
method toXmlNode*(this: PickUpShippingModuleView, document: Document): Node {.base, discardable.}
method validationInfo*(this: PickUpShippingModuleView): string {.base, discardable.}
method view*(this: PickUpShippingModuleView): string {.base, discardable.}

import org/allbinary/business/user/commerce/shipping/ShippingMethodData as ShippingMethodDataModule
export ShippingMethodDataModule
import org/allbinary/data/tree/dom/ModDomHelper as ModDomHelperModule
export ModDomHelperModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsPickUpShippingModuleView(this: PickUpShippingModuleView) =
    this.logUtil = LogUtil.getInstance()
    discard

proc initPickUpShippingModuleView*(this: PickUpShippingModuleView) =
        initPickUpShippingModule(this)
        this.initFieldsPickUpShippingModuleView()
        discard

proc newPickUpShippingModuleView*(): PickUpShippingModuleView =
    result = jnewNamed(PickUpShippingModuleView(), "org.allbinary.business.user.commerce.shipping.modules.PickUpShippingModuleView")
    initPickUpShippingModuleView(result)

method isValid*(this: PickUpShippingModuleView): bool {.base, discardable.} =
        return nil

method toValidationInfoDoc*(this: PickUpShippingModuleView): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: PickUpShippingModuleView, document: Document): Node {.base, discardable.} =
        return nil

method toXmlDoc*(this: PickUpShippingModuleView): Document {.base, discardable.} =
        return nil

method toXmlNode*(this: PickUpShippingModuleView, document: Document): Node {.base, discardable.} =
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

method validationInfo*(this: PickUpShippingModuleView): string {.base, discardable.} =
        return ""

method view*(this: PickUpShippingModuleView): string {.base, discardable.} =
        return ""

when declared(newPickUpShippingModuleViewHook0):
    newPickUpShippingModuleViewHook0 = proc (): PickUpShippingModule = newPickUpShippingModuleView()

