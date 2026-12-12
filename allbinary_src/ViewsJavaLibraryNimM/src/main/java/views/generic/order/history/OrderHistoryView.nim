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
# package views.generic.order.history

{.warning[UnusedImport]: off.}
import allbinary_java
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
    OrderHistoryView* = ref object of HttpStoreComponentView
        logUtilOfOrderHistoryView*: LogUtil
        request*: HttpServletRequest
        shipped*: string
        partiallyShipped*: string
        processing*: string
        preprocessing*: string
        cancelled*: string

converter jAsDomNodeInterface*(value: OrderHistoryView): DomNodeInterface = cast[DomNodeInterface](value)
proc newOrderHistoryView*(transformInfoInterface: TransformInfoInterface): OrderHistoryView
proc initOrderHistoryView*(this: OrderHistoryView, transformInfoInterface: TransformInfoInterface)
method toXmlNode*(this: OrderHistoryView, document: Document): Node {.base, discardable.}
method addDomNodeInterfaces*(this: OrderHistoryView) {.base.}
method view*(this: OrderHistoryView): string {.discardable.}

import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/user/commerce/inventory/order/OrderData as OrderDataModule
export OrderDataModule
import org/allbinary/business/user/commerce/inventory/order/OrderHistory as OrderHistoryModule
export OrderHistoryModule
import org/allbinary/business/user/commerce/inventory/order/OrderHistoryData as OrderHistoryDataModule
export OrderHistoryDataModule
import org/allbinary/data/tables/user/commerce/inventory/order/OrderHistoryEntity as OrderHistoryEntityModule
export OrderHistoryEntityModule
import org/allbinary/data/tree/dom/ModDomHelper as ModDomHelperModule
export ModDomHelperModule
import org/allbinary/globals/GLOBALS2 as GLOBALS2Module
export GLOBALS2Module
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsOrderHistoryView(this: OrderHistoryView) =
    this.logUtilOfOrderHistoryView = LogUtil.getInstance()
    
    
    
    
    
    
    discard

proc initOrderHistoryView*(this: OrderHistoryView, transformInfoInterface: TransformInfoInterface) =
        initHttpStoreComponentView(this, transformInfoInterface)
        this.initFieldsOrderHistoryView()
        this.request = HttpServletRequest(JObject(this.getPageContext().getRequest()))
        this.preprocessing = this.request.getParameter(OrderHistoryData.PREPROCESSINGNAME)
        this.shipped = this.request.getParameter(OrderHistoryData.SHIPPEDNAME)
        this.partiallyShipped = this.request.getParameter(OrderHistoryData.PARTIALLYSHIPPEDNAME)
        this.processing = this.request.getParameter(OrderHistoryData.PROCESSINGNAME)
        this.cancelled = this.request.getParameter(OrderHistoryData.CANCELLEDNAME)

proc newOrderHistoryView*(transformInfoInterface: TransformInfoInterface): OrderHistoryView =
    result = jnewNamed(OrderHistoryView(), "views.generic.order.history.OrderHistoryView")
    initOrderHistoryView(result, transformInfoInterface)

method toXmlNode*(this: OrderHistoryView, document: Document): Node {.base, discardable.} =
        try:
            let node: Node = document.createElement(OrderData.ORDERS)
            let orderHistoryEntity: OrderHistoryEntity = newOrderHistoryEntity()
            let orderReviewVector: BasicArrayList = orderHistoryEntity.getOrders(this.getWeblisketSession().getUserName())
            let size: int32 = orderReviewVector.size()
            block:
                var index: int32 = 0
                while index < size:
                    defer: index = index +% 1
                    var orderHistory: OrderHistory = OrderHistory(JObject(orderReviewVector.get(index)))
                    var orderHistoryNode: Node = orderHistory.toXmlNode(document)
                    var orderNode: Node = document.createElement(orderHistory.getPaymentMethod())
                    node.appendChild(orderHistory.toXmlNode(document))
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                this.logUtilOfOrderHistoryView.putF("Attempt to View a users order history", this, "view")
            node.appendChild(ModDomHelper.createNameValueNodes(document, OrderHistoryData.PREPROCESSINGNAME, OrderHistoryData.PREPROCESSING))
            node.appendChild(ModDomHelper.createNameValueNodes(document, OrderHistoryData.PROCESSINGNAME, OrderHistoryData.PROCESSING))
            node.appendChild(ModDomHelper.createNameValueNodes(document, OrderHistoryData.CANCELLEDNAME, OrderHistoryData.CANCELLED))
            node.appendChild(ModDomHelper.createNameValueNodes(document, OrderHistoryData.PARTIALLYSHIPPEDNAME, OrderHistoryData.PARTIALLYSHIPPED))
            node.appendChild(ModDomHelper.createNameValueNodes(document, OrderHistoryData.SHIPPEDNAME, OrderHistoryData.SHIPPED))
            node.appendChild(ModDomHelper.createNameValueNodes(document, GLOBALS2.VIEWNAME, GLOBALS2.VIEW))
            return node
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().XSLLOGGINGERROR):
                this.logUtilOfOrderHistoryView.put(this.commonStrings.FAILURE, this, "toXmlNode", e)
            raise e

method addDomNodeInterfaces*(this: OrderHistoryView) {.base.} =
        this.addDomNodeInterface(DomNodeInterface(JObject(this)))

method view*(this: OrderHistoryView): string {.discardable.} =
        try:
            this.addDomNodeInterfaces()
            return procCall(HttpStoreComponentView(this).view())
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR):
                this.logUtilOfOrderHistoryView.put(this.commonStrings.EXCEPTION, this, "view()", e)
            raise e

when declared(newOrderHistoryViewHook1):
    newOrderHistoryViewHook1 = proc (transformInfoInterface: TransformInfoInterface): HttpStoreComponentView = newOrderHistoryView(transformInfoInterface)

