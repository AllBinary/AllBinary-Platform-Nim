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
# package views.generic.address.shipping

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/business/user/address/StreetAddress as StreetAddressModule
export StreetAddressModule
import org/allbinary/data/tree/dom/DomNodeInterface as DomNodeInterfaceModule
export DomNodeInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import views/business/context/modules/storefront/HttpStoreComponentView as HttpStoreComponentViewModule
export HttpStoreComponentViewModule

type
    ShippingAddressView* = ref object of HttpStoreComponentView
        logUtilOfShippingAddressView*: LogUtil
        request*: HttpServletRequest
        streetAddress*: StreetAddress

converter jAsDomNodeInterface*(value: ShippingAddressView): DomNodeInterface = cast[DomNodeInterface](value)
proc newShippingAddressView*(transformInfoInterface: TransformInfoInterface): ShippingAddressView
proc initShippingAddressView*(this: ShippingAddressView, transformInfoInterface: TransformInfoInterface)
method getRequest*(this: ShippingAddressView): HttpServletRequest {.base, discardable.}
method toXmlNode*(this: ShippingAddressView, document: Document): Node {.base, discardable.}
method addDomNodeInterfaces*(this: ShippingAddressView) {.base.}
method view*(this: ShippingAddressView): string {.discardable.}

import org/allbinary/business/user/address/StreetAddressData as StreetAddressDataModule
export StreetAddressDataModule
import org/allbinary/logic/visual/transform/info/TransformInfoHttpInterface as TransformInfoHttpInterfaceModule
export TransformInfoHttpInterfaceModule
import views/generic/address/StatesView as StatesViewModule
export StatesViewModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsShippingAddressView(this: ShippingAddressView) =
    this.logUtilOfShippingAddressView = LogUtil.getInstance()
    
    
    discard

proc initShippingAddressView*(this: ShippingAddressView, transformInfoInterface: TransformInfoInterface) =
        initHttpStoreComponentView(this, transformInfoInterface)
        this.initFieldsShippingAddressView()
        var httpTransformInfoInterface: TransformInfoHttpInterface = TransformInfoHttpInterface(JObject(this.getTransformInfoInterface()))
        this.request = HttpServletRequest(JObject(httpTransformInfoInterface.getPageContext().getRequest()))

proc newShippingAddressView*(transformInfoInterface: TransformInfoInterface): ShippingAddressView =
    result = jnewNamed(ShippingAddressView(), "views.generic.address.shipping.ShippingAddressView")
    initShippingAddressView(result, transformInfoInterface)

method getRequest*(this: ShippingAddressView): HttpServletRequest {.base, discardable.} =
        return this.request

method toXmlNode*(this: ShippingAddressView, document: Document): Node {.base, discardable.} =
        try:
            var formNode: Node = document.createElement(StreetAddressData.FORM)
            formNode.appendChild(this.streetAddress.toXmlNode(document))
            return formNode
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().XSLLOGGINGERROR):
                this.logUtilOfShippingAddressView.put(this.commonStrings.FAILURE, this, "toXmlNode", e)
            raise e

method addDomNodeInterfaces*(this: ShippingAddressView) {.base.} =
        this.addDomNodeInterface(DomNodeInterface(JObject(this)))
        this.addDomNodeInterface(DomNodeInterface(JObject(newStatesView())))

method view*(this: ShippingAddressView): string {.discardable.} =
        try:
            this.addDomNodeInterfaces()
            return procCall(HttpStoreComponentView(this).view())
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR):
                this.logUtilOfShippingAddressView.put(this.commonStrings.EXCEPTION, this, "view()", e)
            raise e

when declared(newShippingAddressViewHook1):
    newShippingAddressViewHook1 = proc (transformInfoInterface: TransformInfoInterface): HttpStoreComponentView = newShippingAddressView(transformInfoInterface)

