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
import java/lang/Integer as IntegerModule
export IntegerModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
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
    ShippingAddressesView* = ref object of HttpStoreComponentView
        logUtilOfShippingAddressesView*: LogUtil
        request*: HttpServletRequest
        streetAddressList*: BasicArrayList

converter jAsDomNodeInterface*(value: ShippingAddressesView): DomNodeInterface = cast[DomNodeInterface](value)
proc newShippingAddressesView*(transformInfoInterface: TransformInfoInterface): ShippingAddressesView
proc initShippingAddressesView*(this: ShippingAddressesView, transformInfoInterface: TransformInfoInterface)
method getRequest*(this: ShippingAddressesView): HttpServletRequest {.base, discardable.}
method toXmlNode*(this: ShippingAddressesView, document: Document): Node {.base, discardable.}
method addDomNodeInterfaces*(this: ShippingAddressesView) {.base.}
method view*(this: ShippingAddressesView): string {.discardable.}

import org/allbinary/business/user/address/ShippingAddressData as ShippingAddressDataModule
export ShippingAddressDataModule
import org/allbinary/business/user/address/StreetAddress as StreetAddressModule
export StreetAddressModule
import org/allbinary/business/user/address/StreetAddressData as StreetAddressDataModule
export StreetAddressDataModule
import org/allbinary/data/tree/dom/ModDomHelper as ModDomHelperModule
export ModDomHelperModule
import org/allbinary/logic/visual/transform/info/TransformInfoHttpInterface as TransformInfoHttpInterfaceModule
export TransformInfoHttpInterfaceModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsShippingAddressesView(this: ShippingAddressesView) =
    this.logUtilOfShippingAddressesView = LogUtil.getInstance()
    
    
    discard

proc initShippingAddressesView*(this: ShippingAddressesView, transformInfoInterface: TransformInfoInterface) =
        initHttpStoreComponentView(this, transformInfoInterface)
        this.initFieldsShippingAddressesView()
        var httpTransformInfoInterface: TransformInfoHttpInterface = TransformInfoHttpInterface(JObject(this.getTransformInfoInterface()))
        this.request = HttpServletRequest(JObject(httpTransformInfoInterface.getPageContext().getRequest()))

proc newShippingAddressesView*(transformInfoInterface: TransformInfoInterface): ShippingAddressesView =
    result = jnewNamed(ShippingAddressesView(), "views.generic.address.shipping.ShippingAddressesView")
    initShippingAddressesView(result, transformInfoInterface)

method getRequest*(this: ShippingAddressesView): HttpServletRequest {.base, discardable.} =
        return this.request

method toXmlNode*(this: ShippingAddressesView, document: Document): Node {.base, discardable.} =
        try:
            var billingAddressesNode: Node = document.createElement(ShippingAddressData.MULTIPLE)
            var size: int32 = this.streetAddressList.size()
            block:
                var index: int32 = 0
                while index < size:
                    defer: index = index +% 1
                    var streetAddress: StreetAddress = StreetAddress(JObject(this.streetAddressList.get(index)))
                    billingAddressesNode.appendChild(streetAddress.toXmlNode(document))
            billingAddressesNode.appendChild(ModDomHelper.createNameValueNodes(document, StreetAddressData.NUMBEROFADDRESSES, this.streetAddressList.size().toString()))
            return billingAddressesNode
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().XSLLOGGINGERROR):
                this.logUtilOfShippingAddressesView.put(this.commonStrings.FAILURE, this, "toXmlNode", e)
            raise e

method addDomNodeInterfaces*(this: ShippingAddressesView) {.base.} =
        this.addDomNodeInterface(DomNodeInterface(JObject(this)))

method view*(this: ShippingAddressesView): string {.discardable.} =
        try:
            this.addDomNodeInterfaces()
            return procCall(HttpStoreComponentView(this).view())
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR):
                this.logUtilOfShippingAddressesView.put(this.commonStrings.EXCEPTION, this, "view()", e)
            raise e

when declared(newShippingAddressesViewHook1):
    newShippingAddressesViewHook1 = proc (transformInfoInterface: TransformInfoInterface): HttpStoreComponentView = newShippingAddressesView(transformInfoInterface)

