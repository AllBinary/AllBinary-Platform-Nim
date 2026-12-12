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
# package views.generic.shipping

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Float as FloatModule
export FloatModule
import org/allbinary/business/context/modules/storefront/StoreFrontInterface as StoreFrontInterfaceModule
export StoreFrontInterfaceModule
import org/allbinary/business/user/commerce/shipping/ShippingMethods as ShippingMethodsModule
export ShippingMethodsModule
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
    ShippingMethodsView* = ref object of HttpStoreComponentView
        logUtilOfShippingMethodsView*: LogUtil
        shippingMethods*: ShippingMethods
        storeFrontInterface*: StoreFrontInterface

converter jAsDomNodeInterface*(value: ShippingMethodsView): DomNodeInterface = cast[DomNodeInterface](value)
proc newShippingMethodsView*(transformInfoInterface: TransformInfoInterface): ShippingMethodsView
proc initShippingMethodsView*(this: ShippingMethodsView, transformInfoInterface: TransformInfoInterface)
method toXmlNode*(this: ShippingMethodsView, document: Document): Node {.base, discardable.}
method addDomNodeInterfaces*(this: ShippingMethodsView) {.base.}
method view*(this: ShippingMethodsView): string {.discardable.}

import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/context/modules/storefront/StoreFrontFactory as StoreFrontFactoryModule
export StoreFrontFactoryModule
import org/allbinary/business/entry/EntryData as EntryDataModule
export EntryDataModule
import org/allbinary/business/user/address/StreetAddress as StreetAddressModule
export StreetAddressModule
import org/allbinary/business/user/commerce/inventory/basket/BasketInterface as BasketInterfaceModule
export BasketInterfaceModule
import org/allbinary/business/user/commerce/inventory/order/OrderInterface as OrderInterfaceModule
export OrderInterfaceModule
import org/allbinary/business/user/commerce/money/Money as MoneyModule
export MoneyModule
import org/allbinary/business/user/commerce/money/tax/TaxFactory as TaxFactoryModule
export TaxFactoryModule
import org/allbinary/business/user/commerce/shipping/ShippingMethodsData as ShippingMethodsDataModule
export ShippingMethodsDataModule
import org/allbinary/business/user/commerce/shipping/modules/ShippingInterface as ShippingInterfaceModule
export ShippingInterfaceModule
import org/allbinary/data/tables/user/address/StreetAddressesEntityInterface as StreetAddressesEntityInterfaceModule
export StreetAddressesEntityInterfaceModule
import org/allbinary/data/tables/user/address/shipping/ShippingAddressesEntityFactory as ShippingAddressesEntityFactoryModule
export ShippingAddressesEntityFactoryModule
import org/allbinary/data/tree/dom/ModDomHelper as ModDomHelperModule
export ModDomHelperModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsShippingMethodsView(this: ShippingMethodsView) =
    this.logUtilOfShippingMethodsView = LogUtil.getInstance()
    
    
    discard

proc initShippingMethodsView*(this: ShippingMethodsView, transformInfoInterface: TransformInfoInterface) =
        initHttpStoreComponentView(this, transformInfoInterface)
        this.initFieldsShippingMethodsView()
        this.storeFrontInterface = StoreFrontFactory.getInstance(this.getTransformInfoInterface().getStoreName())
        this.shippingMethods = newShippingMethods(this.abeClientInformation, this.storeFrontInterface)

proc newShippingMethodsView*(transformInfoInterface: TransformInfoInterface): ShippingMethodsView =
    result = jnewNamed(ShippingMethodsView(), "views.generic.shipping.ShippingMethodsView")
    initShippingMethodsView(result, transformInfoInterface)

method toXmlNode*(this: ShippingMethodsView, document: Document): Node {.base, discardable.} =
        try:
            var shippingMethodsNode: Node = document.createElement(ShippingMethodsData.SHIPPINGMETHODSORDERSUMMARIES)
            var order: OrderInterface = this.getWeblisketSession().getOrder()
            var basket: BasketInterface = this.getWeblisketSession().getOrder().getBasket()
            var shippingAddressesEntityInterface: StreetAddressesEntityInterface = ShippingAddressesEntityFactory.getInstance().getInstance(this.getWeblisketSession().getUserName())
            var streetAddress: StreetAddress = shippingAddressesEntityInterface.getDefault()
            var shippingVector: BasicArrayList = this.shippingMethods.get()
            let size: int32 = shippingVector.size()
            block:
                var index: int32 = 0
                while index < size:
                    defer: index = index +% 1
                    var shippingMethodNode: Node = document.createElement(ShippingMethodsData.SHIPPINGMETHODORDERSUMMARY)
                    var shipping: ShippingInterface = ShippingInterface(JObject(shippingVector.get(index)))
                    var shippingView: DomNodeInterface = DomNodeInterface(JObject(shipping))
                    shippingMethodNode.appendChild(shippingView.toXmlNode(document))
                    var shippingCost: Money = shipping.getCost(order)
                    var subTotal: Money = basket.getSubTotal()
                    var taxRate: float32 = jUnboxFloat(TaxFactory.getInstance().getInstance(this.abeClientInformation, this.storeFrontInterface).getTaxRate(streetAddress, this.storeFrontInterface))
                    var tax: Money = newMoney()
                    var total: Money = newMoney()
                    total.add(shippingCost.toString())
                    total.add(subTotal.toString())
                    tax.add(total.toString())
                    tax.multiply(taxRate)
                    total.add(tax.toString())
                    shippingMethodNode.appendChild(ModDomHelper.createNameValueNodes(document, ShippingMethodsData.SHIPPINGCOST, shippingCost.toString()))
                    shippingMethodNode.appendChild(ModDomHelper.createNameValueNodes(document, ShippingMethodsData.TAXRATE, taxRate.toString()))
                    shippingMethodNode.appendChild(ModDomHelper.createNameValueNodes(document, ShippingMethodsData.SUBTOTAL, subTotal.toString()))
                    shippingMethodNode.appendChild(ModDomHelper.createNameValueNodes(document, ShippingMethodsData.TAX, tax.toString()))
                    shippingMethodNode.appendChild(ModDomHelper.createNameValueNodes(document, ShippingMethodsData.TOTAL, total.toString()))
                    shippingMethodNode.appendChild(ModDomHelper.createNameValueNodes(document, EntryData.getInstance().DEFAULT, this.shippingMethods.getDefault().getName()))
                    shippingMethodsNode.appendChild(shippingMethodNode)
            return shippingMethodsNode
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().XSLLOGGINGERROR):
                this.logUtilOfShippingMethodsView.put(this.commonStrings.FAILURE, this, "toXmlNode", e)
            raise e

method addDomNodeInterfaces*(this: ShippingMethodsView) {.base.} =
        this.addDomNodeInterface(DomNodeInterface(JObject(this)))

method view*(this: ShippingMethodsView): string {.discardable.} =
        try:
            this.addDomNodeInterfaces()
            return procCall(HttpStoreComponentView(this).view())
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to view ShippingMethods"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR):
                this.logUtilOfShippingMethodsView.put(this.commonStrings.EXCEPTION, this, "view()", e)
            return error

when declared(newShippingMethodsViewHook1):
    newShippingMethodsViewHook1 = proc (transformInfoInterface: TransformInfoInterface): HttpStoreComponentView = newShippingMethodsView(transformInfoInterface)

