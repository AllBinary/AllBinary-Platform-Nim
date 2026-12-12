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
# package admin.taghelpers

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/system/security/licensing/AbeClientInformationInterface as AbeClientInformationInterfaceModule
export AbeClientInformationInterfaceModule
import admin/taghelpers/TagHelper as TagHelperModule
export TagHelperModule

type
    OrderHistoryRequestHelper* = ref object of TagHelper
        logUtil*: LogUtil
        abeClientInformation*: AbeClientInformationInterface
        request*: HttpServletRequest
        id*: string
        groupId*: string
        status*: string

proc newOrderHistoryRequestHelper*(hashMap: HashMap, pageContext: PageContext): OrderHistoryRequestHelper
proc initOrderHistoryRequestHelper*(this: OrderHistoryRequestHelper, hashMap: HashMap, pageContext: PageContext)
method getFormData*(this: OrderHistoryRequestHelper) {.base.}
method setOrderStatus*(this: OrderHistoryRequestHelper): string {.base, discardable.}
method setOrderStatus*(this: OrderHistoryRequestHelper, newStatus: string): string {.base, discardable.}

import org/allbinary/business/user/commerce/inventory/order/OrderData as OrderDataModule
export OrderDataModule
import org/allbinary/business/user/commerce/inventory/order/OrderHistory as OrderHistoryModule
export OrderHistoryModule
import org/allbinary/business/user/commerce/inventory/order/OrderHistoryData as OrderHistoryDataModule
export OrderHistoryDataModule
import org/allbinary/business/user/commerce/inventory/order/status/OrderStatusEmail as OrderStatusEmailModule
export OrderStatusEmailModule
import org/allbinary/business/user/commerce/shipping/ShippingMethodData as ShippingMethodDataModule
export ShippingMethodDataModule
import org/allbinary/data/tables/user/commerce/inventory/order/OrderHistoryEntityFactory as OrderHistoryEntityFactoryModule
export OrderHistoryEntityFactoryModule
import org/allbinary/data/tables/user/commerce/inventory/order/OrderItemsEntityFactory as OrderItemsEntityFactoryModule
export OrderItemsEntityFactoryModule
import org/allbinary/logic/system/security/licensing/ServiceClientInformationInterfaceFactory as ServiceClientInformationInterfaceFactoryModule
export ServiceClientInformationInterfaceFactoryModule
import org/allbinary/string/CommonPhoneStrings as CommonPhoneStringsModule
export CommonPhoneStringsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsOrderHistoryRequestHelper(this: OrderHistoryRequestHelper) =
    this.logUtil = LogUtil.getInstance()
    this.abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance()
    
    this.id = ""
    this.groupId = ""
    this.status = ""
    discard

proc initOrderHistoryRequestHelper*(this: OrderHistoryRequestHelper, hashMap: HashMap, pageContext: PageContext) =
        initTagHelper(this)
        this.initFieldsOrderHistoryRequestHelper()
        this.request = HttpServletRequest(JObject(pageContext.getRequest()))
        this.getFormData()

proc newOrderHistoryRequestHelper*(hashMap: HashMap, pageContext: PageContext): OrderHistoryRequestHelper =
    result = jnewNamed(OrderHistoryRequestHelper(), "admin.taghelpers.OrderHistoryRequestHelper")
    initOrderHistoryRequestHelper(result, hashMap, pageContext)

method getFormData*(this: OrderHistoryRequestHelper) {.base.} =
        this.id = this.request.getParameter(OrderData.ID)
        this.groupId = this.request.getParameter(ShippingMethodData.GROUP)
        this.status = this.request.getParameter(OrderHistoryData.STATUS)

method setOrderStatus*(this: OrderHistoryRequestHelper): string {.base, discardable.} =
        try:
            if jCompareTo(this.groupId, CommonPhoneStrings.getInstance().ZERO) != 0:
                if OrderItemsEntityFactory.getInstance().isEverythingShipped(this.id):
                    this.status = OrderHistoryData.SHIPPED
                    discard
                else:
                    this.status = OrderHistoryData.PARTIALLYSHIPPED
            var success: string = jstr("Status successfully set to: ") & jstr(this.status)
            OrderHistoryEntityFactory.getInstance().setStatus(this.id, this.status)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF("Success", this, "setOrderStatus()")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to set order status"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "setOrderStatus()", e)
            return error

method setOrderStatus*(this: OrderHistoryRequestHelper, newStatus: string): string {.base, discardable.} =
        var newStatus = newStatus
        try:
            if (jIsNil(newStatus)):
                newStatus = this.status
            var success: string = jstr("Status successfully set to: ") & jstr(newStatus)
            OrderHistoryEntityFactory.getInstance().setStatus(this.id, newStatus)
            let orderHistory: OrderHistory = OrderHistoryEntityFactory.getInstance().getOrder(this.id)
            newOrderStatusEmail(this.abeClientInformation, orderHistory).process()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF("Success", this, "setOrderStatus()")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to view order table"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "setOrderStatus(newStatus)", e)
            return error

when declared(newOrderHistoryRequestHelperHook2):
    newOrderHistoryRequestHelperHook2 = proc (hashMap: HashMap, pageContext: PageContext): TagHelper = newOrderHistoryRequestHelper(hashMap, pageContext)

