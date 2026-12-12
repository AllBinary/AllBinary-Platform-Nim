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
# package views.admin.orderhistory

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Boolean as BooleanModule
export BooleanModule
import org/allbinary/data/tree/dom/DomNodeInterface as DomNodeInterfaceModule
export DomNodeInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/control/validate/ValidationComponentInterface as ValidationComponentInterfaceModule
export ValidationComponentInterfaceModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import views/business/context/modules/storefront/HttpStoreComponentView as HttpStoreComponentViewModule
export HttpStoreComponentViewModule

type
    UserNameOrderHistoryView* = ref object of HttpStoreComponentView
        logUtilOfUserNameOrderHistoryView*: LogUtil
        request*: HttpServletRequest
        userName*: string
        shipped*: string
        partiallyShipped*: string
        processing*: string
        preprocessing*: string
        cancelled*: string
        ON*: string

converter jAsValidationComponentInterface*(value: UserNameOrderHistoryView): ValidationComponentInterface = cast[ValidationComponentInterface](value)
converter jAsTransformInterface*(value: UserNameOrderHistoryView): TransformInterface = cast[TransformInterface](value)
converter jAsDomDocumentMappingInterface*(value: UserNameOrderHistoryView): DomDocumentMappingInterface = cast[DomDocumentMappingInterface](value)
converter jAsCompositeTransformInfoInterface*(value: UserNameOrderHistoryView): CompositeTransformInfoInterface = cast[CompositeTransformInfoInterface](value)
converter jAsValidationInterface*(value: UserNameOrderHistoryView): ValidationInterface = cast[ValidationInterface](value)
converter jAsDomNodeInterface*(value: UserNameOrderHistoryView): DomNodeInterface = cast[DomNodeInterface](value)
proc newUserNameOrderHistoryView*(transformInfoInterface: TransformInfoInterface): UserNameOrderHistoryView
proc initUserNameOrderHistoryView*(this: UserNameOrderHistoryView, transformInfoInterface: TransformInfoInterface)
method addDomNodeInterfaces*(this: UserNameOrderHistoryView) {.base.}
method view*(this: UserNameOrderHistoryView): string {.discardable.}
method toXmlNode*(this: UserNameOrderHistoryView, document: Document): Node {.base, discardable.}
method isValid*(this: UserNameOrderHistoryView): bool {.base, discardable.}
method toValidationInfoDoc*(this: UserNameOrderHistoryView): Document {.base, discardable.}
method toValidationInfoNode*(this: UserNameOrderHistoryView, document: Document): Node {.base, discardable.}
method validationInfo*(this: UserNameOrderHistoryView): string {.base, discardable.}
method getTransformInfoInterface*(this: UserNameOrderHistoryView): TransformInfoInterface {.discardable.}

import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/user/UserData as UserDataModule
export UserDataModule
import org/allbinary/business/user/commerce/inventory/order/OrderData as OrderDataModule
export OrderDataModule
import org/allbinary/business/user/commerce/inventory/order/OrderHistory as OrderHistoryModule
export OrderHistoryModule
import org/allbinary/business/user/commerce/inventory/order/OrderHistoryData as OrderHistoryDataModule
export OrderHistoryDataModule
import org/allbinary/business/user/username/UserName as UserNameModule
export UserNameModule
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
proc initFieldsUserNameOrderHistoryView(this: UserNameOrderHistoryView) =
    this.logUtilOfUserNameOrderHistoryView = LogUtil.getInstance()
    
    
    
    
    
    
    
    this.ON = "on"
    discard

proc initUserNameOrderHistoryView*(this: UserNameOrderHistoryView, transformInfoInterface: TransformInfoInterface) =
        initHttpStoreComponentView(this, transformInfoInterface)
        this.initFieldsUserNameOrderHistoryView()
        this.request = HttpServletRequest(JObject(this.getPageContext().getRequest()))
        this.userName = this.request.getParameter(UserData.USERNAME)
        this.preprocessing = this.request.getParameter(OrderHistoryData.PREPROCESSINGNAME)
        this.shipped = this.request.getParameter(OrderHistoryData.SHIPPEDNAME)
        this.partiallyShipped = this.request.getParameter(OrderHistoryData.PARTIALLYSHIPPEDNAME)
        this.processing = this.request.getParameter(OrderHistoryData.PROCESSINGNAME)
        this.cancelled = this.request.getParameter(OrderHistoryData.CANCELLEDNAME)

proc newUserNameOrderHistoryView*(transformInfoInterface: TransformInfoInterface): UserNameOrderHistoryView =
    result = jnewNamed(UserNameOrderHistoryView(), "views.admin.orderhistory.UserNameOrderHistoryView")
    initUserNameOrderHistoryView(result, transformInfoInterface)

method addDomNodeInterfaces*(this: UserNameOrderHistoryView) {.base.} =
        this.addDomNodeInterface(DomNodeInterface(JObject(this)))

method view*(this: UserNameOrderHistoryView): string {.discardable.} =
        try:
            this.addDomNodeInterfaces()
            return procCall(HttpStoreComponentView(this).view())
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR):
                this.logUtilOfUserNameOrderHistoryView.put(this.commonStrings.EXCEPTION, this, "view()", e)
            raise e

method toXmlNode*(this: UserNameOrderHistoryView, document: Document): Node {.base, discardable.} =
        try:
            var node: Node = document.createElement(OrderData.ORDERS)
            var orderHistoryEntity: OrderHistoryEntity = newOrderHistoryEntity()
            var orderReviewVector: BasicArrayList = orderHistoryEntity.getOrders(this.userName)
            var size: int32 = orderReviewVector.size()
            block:
                var index: int32 = 0
                while index < size:
                    defer: index = index +% 1
                    var orderHistory: OrderHistory = OrderHistory(JObject(orderReviewVector.get(index)))
                    var orderHistoryNode: Node = orderHistory.toXmlNode(document)
                    var orderNode: Node = document.createElement(orderHistory.getPaymentMethod())
                    node.appendChild(orderHistory.toXmlNode(document))
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                this.logUtilOfUserNameOrderHistoryView.putF("Attempt to View a users order history", this, "view")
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
                this.logUtilOfUserNameOrderHistoryView.put(this.commonStrings.FAILURE, this, "toXmlNode", e)
            return nil

method isValid*(this: UserNameOrderHistoryView): bool {.base, discardable.} =
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            this.logUtilOfUserNameOrderHistoryView.putF("Started", this, this.commonStrings.IS_VALID)
        if UserName.getInstance().isValid(this.userName) == true:
            return true
        return false

method toValidationInfoDoc*(this: UserNameOrderHistoryView): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: UserNameOrderHistoryView, document: Document): Node {.base, discardable.} =
        return nil

method validationInfo*(this: UserNameOrderHistoryView): string {.base, discardable.} =
        if (jIsNil(this.userName)):
            return "No User Name Specified<br />"
        if UserName.getInstance().isValid(this.userName) == false:
            return "Invalid User Name<br />"
        return "Unknown Error<br />"

method getTransformInfoInterface*(this: UserNameOrderHistoryView): TransformInfoInterface {.discardable.} =
        return procCall(HttpStoreComponentView(this).getTransformInfoInterface())

when declared(newUserNameOrderHistoryViewHook1):
    newUserNameOrderHistoryViewHook1 = proc (transformInfoInterface: TransformInfoInterface): HttpStoreComponentView = newUserNameOrderHistoryView(transformInfoInterface)

