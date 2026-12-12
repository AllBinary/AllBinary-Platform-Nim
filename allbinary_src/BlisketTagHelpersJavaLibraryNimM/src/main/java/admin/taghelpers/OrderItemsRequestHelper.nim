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
import admin/taghelpers/TagHelper as TagHelperModule
export TagHelperModule

type
    OrderItemsRequestHelper* = ref object of TagHelper
        logUtil*: LogUtil
        request*: HttpServletRequest
        id*: string
        groupId*: string
        status*: string

proc newOrderItemsRequestHelper*(hashMap: HashMap, pageContext: PageContext): OrderItemsRequestHelper
proc initOrderItemsRequestHelper*(this: OrderItemsRequestHelper, hashMap: HashMap, pageContext: PageContext)
method getFormData*(this: OrderItemsRequestHelper) {.base.}
method setOrderStatus*(this: OrderItemsRequestHelper, newStatus: string): string {.base, discardable.}
method setOrderStatus*(this: OrderItemsRequestHelper): string {.base, discardable.}

import org/allbinary/business/user/commerce/inventory/order/OrderData as OrderDataModule
export OrderDataModule
import org/allbinary/business/user/commerce/inventory/order/OrderHistoryData as OrderHistoryDataModule
export OrderHistoryDataModule
import org/allbinary/business/user/commerce/shipping/ShippingMethodData as ShippingMethodDataModule
export ShippingMethodDataModule
import org/allbinary/data/tables/user/commerce/inventory/order/OrderItemsEntityFactory as OrderItemsEntityFactoryModule
export OrderItemsEntityFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsOrderItemsRequestHelper(this: OrderItemsRequestHelper) =
    this.logUtil = LogUtil.getInstance()
    
    this.id = ""
    this.groupId = ""
    this.status = ""
    discard

proc initOrderItemsRequestHelper*(this: OrderItemsRequestHelper, hashMap: HashMap, pageContext: PageContext) =
        initTagHelper(this)
        this.initFieldsOrderItemsRequestHelper()
        this.request = HttpServletRequest(JObject(pageContext.getRequest()))
        this.getFormData()

proc newOrderItemsRequestHelper*(hashMap: HashMap, pageContext: PageContext): OrderItemsRequestHelper =
    result = jnewNamed(OrderItemsRequestHelper(), "admin.taghelpers.OrderItemsRequestHelper")
    initOrderItemsRequestHelper(result, hashMap, pageContext)

method getFormData*(this: OrderItemsRequestHelper) {.base.} =
        this.id = this.request.getParameter(OrderData.ID)
        this.groupId = this.request.getParameter(ShippingMethodData.GROUP)
        this.status = this.request.getParameter(OrderHistoryData.STATUS)

method setOrderStatus*(this: OrderItemsRequestHelper, newStatus: string): string {.base, discardable.} =
        var newStatus = newStatus
        try:
            if (jIsNil(newStatus)):
                newStatus = this.status
            var success: string = jstr("Status successfully set to: ") & jstr(newStatus)
            OrderItemsEntityFactory.getInstance().setStatus(this.id, this.groupId, newStatus)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "setOrderStatus(newStatus)")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to view order table"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "setOrderStatus(newStatus)", e)
            return error

method setOrderStatus*(this: OrderItemsRequestHelper): string {.base, discardable.} =
        try:
            var success: string = jstr("Status successfully set to: ") & jstr(this.status)
            OrderItemsEntityFactory.getInstance().setStatus(this.id, this.groupId, this.status)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "setOrderStatus(newStatus)")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to view order table"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "setOrderStatus(newStatus)", e)
            return error

when declared(newOrderItemsRequestHelperHook2):
    newOrderItemsRequestHelperHook2 = proc (hashMap: HashMap, pageContext: PageContext): TagHelper = newOrderItemsRequestHelper(hashMap, pageContext)

