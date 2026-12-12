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
# package views.generic.order

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/business/user/commerce/inventory/basket/BasketReview as BasketReviewModule
export BasketReviewModule
import org/allbinary/business/user/commerce/inventory/order/Order as OrderModule
export OrderModule
import org/allbinary/business/user/commerce/inventory/order/OrderHistory as OrderHistoryModule
export OrderHistoryModule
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
    OrderView* = ref object of HttpStoreComponentView
        logUtilOfOrderView*: LogUtil
        request*: HttpServletRequest
        order*: Order
        orderHistory*: OrderHistory
        basketReview*: BasketReview

converter jAsDomNodeInterface*(value: OrderView): DomNodeInterface = cast[DomNodeInterface](value)
proc newOrderView*(transformInfoInterface: TransformInfoInterface): OrderView
proc initOrderView*(this: OrderView, transformInfoInterface: TransformInfoInterface)
method getFormData*(this: OrderView) {.base.}
method toXmlNode*(this: OrderView, document: Document): Node {.base, discardable.}
method addDomNodeInterfaces*(this: OrderView) {.base.}
method view*(this: OrderView): string {.discardable.}

import org/allbinary/business/user/commerce/inventory/basket/Basket as BasketModule
export BasketModule
import org/allbinary/business/user/commerce/inventory/order/OrderData as OrderDataModule
export OrderDataModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsOrderView(this: OrderView) =
    this.logUtilOfOrderView = LogUtil.getInstance()
    
    
    
    
    discard

proc initOrderView*(this: OrderView, transformInfoInterface: TransformInfoInterface) =
        initHttpStoreComponentView(this, transformInfoInterface)
        this.initFieldsOrderView()
        this.request = HttpServletRequest(JObject(this.getPageContext().getRequest()))
        this.getFormData()

proc newOrderView*(transformInfoInterface: TransformInfoInterface): OrderView =
    result = jnewNamed(OrderView(), "views.generic.order.OrderView")
    initOrderView(result, transformInfoInterface)

method getFormData*(this: OrderView) {.base.} =
        var id: string = this.request.getParameter(OrderData.ID)
        if (jIsNil(id)):
            id = this.getWeblisketSession().getOrder().getId()
        this.order = newOrder(newBasket())
        this.order.setId(id)

method toXmlNode*(this: OrderView, document: Document): Node {.base, discardable.} =
        try:
            var orderHistoryNode: Node = this.orderHistory.toXmlNode(document)
            var node: Node = document.createElement(this.orderHistory.getPaymentMethod())
            orderHistoryNode.appendChild(this.basketReview.toXmlNode(document))
            node.appendChild(orderHistoryNode)
            return node
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().XSLLOGGINGERROR):
                this.logUtilOfOrderView.put(this.commonStrings.FAILURE, this, "toXmlNode", e)
            return nil

method addDomNodeInterfaces*(this: OrderView) {.base.} =
        this.addDomNodeInterface(DomNodeInterface(JObject(this)))

method view*(this: OrderView): string {.discardable.} =
        try:
            this.addDomNodeInterfaces()
            return procCall(HttpStoreComponentView(this).view())
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR):
                this.logUtilOfOrderView.put(this.commonStrings.EXCEPTION, this, "view()", e)
            raise e

when declared(newOrderViewHook1):
    newOrderViewHook1 = proc (transformInfoInterface: TransformInfoInterface): HttpStoreComponentView = newOrderView(transformInfoInterface)

