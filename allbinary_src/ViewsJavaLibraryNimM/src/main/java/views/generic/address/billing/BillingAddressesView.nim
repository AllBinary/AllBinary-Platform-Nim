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
# package views.generic.address.billing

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
    BillingAddressesView* = ref object of HttpStoreComponentView
        logUtilOfBillingAddressesView*: LogUtil
        request*: HttpServletRequest
        streetAddresses*: BasicArrayList

converter jAsDomNodeInterface*(value: BillingAddressesView): DomNodeInterface = cast[DomNodeInterface](value)
proc newBillingAddressesView*(transformInfoInterface: TransformInfoInterface): BillingAddressesView
proc initBillingAddressesView*(this: BillingAddressesView, transformInfoInterface: TransformInfoInterface)
method getRequest*(this: BillingAddressesView): HttpServletRequest {.base, discardable.}
method toXmlNode*(this: BillingAddressesView, document: Document): Node {.base, discardable.}
method addDomNodeInterfaces*(this: BillingAddressesView) {.base.}
method view*(this: BillingAddressesView): string {.discardable.}

import org/allbinary/business/user/address/BillingAddressData as BillingAddressDataModule
export BillingAddressDataModule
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
proc initFieldsBillingAddressesView(this: BillingAddressesView) =
    this.logUtilOfBillingAddressesView = LogUtil.getInstance()
    
    
    discard

proc initBillingAddressesView*(this: BillingAddressesView, transformInfoInterface: TransformInfoInterface) =
        initHttpStoreComponentView(this, transformInfoInterface)
        this.initFieldsBillingAddressesView()
        var httpTransformInfoInterface: TransformInfoHttpInterface = TransformInfoHttpInterface(JObject(this.getTransformInfoInterface()))
        this.request = HttpServletRequest(JObject(httpTransformInfoInterface.getPageContext().getRequest()))

proc newBillingAddressesView*(transformInfoInterface: TransformInfoInterface): BillingAddressesView =
    result = jnewNamed(BillingAddressesView(), "views.generic.address.billing.BillingAddressesView")
    initBillingAddressesView(result, transformInfoInterface)

method getRequest*(this: BillingAddressesView): HttpServletRequest {.base, discardable.} =
        return this.request

method toXmlNode*(this: BillingAddressesView, document: Document): Node {.base, discardable.} =
        try:
            var billingAddressesNode: Node = document.createElement(BillingAddressData.MULTIPLE)
            var size: int32 = this.streetAddresses.size()
            block:
                var index: int32 = 0
                while index < size:
                    defer: index = index +% 1
                    var streetAddress: StreetAddress = StreetAddress(JObject(this.streetAddresses.get(index)))
                    billingAddressesNode.appendChild(streetAddress.toXmlNode(document))
            billingAddressesNode.appendChild(ModDomHelper.createNameValueNodes(document, StreetAddressData.NUMBEROFADDRESSES, this.streetAddresses.size().toString()))
            return billingAddressesNode
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().XSLLOGGINGERROR):
                this.logUtilOfBillingAddressesView.put(this.commonStrings.FAILURE, this, "toXmlNode", e)
            return nil

method addDomNodeInterfaces*(this: BillingAddressesView) {.base.} =
        this.addDomNodeInterface(DomNodeInterface(JObject(this)))

method view*(this: BillingAddressesView): string {.discardable.} =
        try:
            this.addDomNodeInterfaces()
            return procCall(HttpStoreComponentView(this).view())
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR):
                this.logUtilOfBillingAddressesView.put(this.commonStrings.EXCEPTION, this, "view()", e)
            raise e

when declared(newBillingAddressesViewHook1):
    newBillingAddressesViewHook1 = proc (transformInfoInterface: TransformInfoInterface): HttpStoreComponentView = newBillingAddressesView(transformInfoInterface)

