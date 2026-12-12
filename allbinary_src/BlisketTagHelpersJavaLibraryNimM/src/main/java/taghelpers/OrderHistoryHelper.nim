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
# package taghelpers

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import admin/taghelpers/TagHelper as TagHelperModule
export TagHelperModule
import org/allbinary/business/context/modules/storefront/StoreFrontInterface as StoreFrontInterfaceModule
export StoreFrontInterfaceModule
import org/allbinary/business/user/address/StreetAddress as StreetAddressModule
export StreetAddressModule
import org/allbinary/logic/communication/http/request/session/WeblisketSession as WeblisketSessionModule
export WeblisketSessionModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule

type
    OrderHistoryHelper* = ref object of TagHelper
        logUtil*: LogUtil
        weblisketSession*: WeblisketSession
        storeFrontInterface*: StoreFrontInterface
        propertiesHashMap*: HashMap
        pageContext*: PageContext
        request*: HttpServletRequest
        streetAddress*: StreetAddress
        id*: string
        groupId*: string
        status*: string
        newStatus*: string

proc newOrderHistoryHelper*(propertiesHashMap: HashMap, pageContext: PageContext): OrderHistoryHelper
proc initOrderHistoryHelper*(this: OrderHistoryHelper, propertiesHashMap: HashMap, pageContext: PageContext)
method getFormData*(this: OrderHistoryHelper) {.base.}
method setOrderStatus*(this: OrderHistoryHelper): string {.base, discardable.}

import org/allbinary/business/context/modules/storefront/StoreFrontData as StoreFrontDataModule
export StoreFrontDataModule
import org/allbinary/business/context/modules/storefront/StoreFrontFactory as StoreFrontFactoryModule
export StoreFrontFactoryModule
import org/allbinary/business/user/commerce/inventory/order/OrderData as OrderDataModule
export OrderDataModule
import org/allbinary/business/user/commerce/inventory/order/OrderHistoryData as OrderHistoryDataModule
export OrderHistoryDataModule
import org/allbinary/business/user/commerce/inventory/order/OrderHistoryFactory as OrderHistoryFactoryModule
export OrderHistoryFactoryModule
import org/allbinary/business/user/commerce/inventory/order/OrderHistoryInterface as OrderHistoryInterfaceModule
export OrderHistoryInterfaceModule
import org/allbinary/business/user/commerce/shipping/ShippingMethodData as ShippingMethodDataModule
export ShippingMethodDataModule
import org/allbinary/data/tables/user/commerce/inventory/order/OrderHistoryEntityFactory as OrderHistoryEntityFactoryModule
export OrderHistoryEntityFactoryModule
import org/allbinary/data/tables/user/commerce/inventory/order/OrderHistoryEntityInterface as OrderHistoryEntityInterfaceModule
export OrderHistoryEntityInterfaceModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsOrderHistoryHelper(this: OrderHistoryHelper) =
    this.logUtil = LogUtil.getInstance()
    
    
    
    
    
    
    this.id = ""
    this.groupId = ""
    this.status = ""
    
    discard

proc initOrderHistoryHelper*(this: OrderHistoryHelper, propertiesHashMap: HashMap, pageContext: PageContext) =
        initTagHelper(this)
        this.initFieldsOrderHistoryHelper()
        this.propertiesHashMap = propertiesHashMap
        this.pageContext = pageContext
        this.request = HttpServletRequest(JObject(pageContext.getRequest()))
        var storeName: string = jCastString(propertiesHashMap.get(StoreFrontData.getInstance().NAME))
        this.newStatus = jCastString(propertiesHashMap.get(OrderHistoryData.STATUS))
        if (not jIsNil(storeName)):
            this.storeFrontInterface = StoreFrontFactory.getInstance(storeName)
        this.getFormData()

proc newOrderHistoryHelper*(propertiesHashMap: HashMap, pageContext: PageContext): OrderHistoryHelper =
    result = jnewNamed(OrderHistoryHelper(), "taghelpers.OrderHistoryHelper")
    initOrderHistoryHelper(result, propertiesHashMap, pageContext)

method getFormData*(this: OrderHistoryHelper) {.base.} =
        this.id = this.request.getParameter(OrderData.ID)
        this.groupId = this.request.getParameter(ShippingMethodData.GROUP)
        if (jIsNil(this.newStatus)):
            this.newStatus = this.request.getParameter(OrderHistoryData.STATUS)

method setOrderStatus*(this: OrderHistoryHelper): string {.base, discardable.} =
        try:
            var success: string = jstr("Status successfully set to: ") & jstr(this.status)
            var orderReviewInterface: OrderHistoryInterface = OrderHistoryFactory.getInstance(this.id)
            var status: string = orderReviewInterface.getStatus()
            if jCompareTo(status, OrderHistoryData.CANCELLED) == 0:
                return jstr(jstr("Order ") & jstr(this.id)) & jstr(" Already Cancelled<br/>")
            elif jCompareTo(status, OrderHistoryData.SHIPPED) == 0:
                return jstr(jstr("Order ") & jstr(this.id)) & jstr(" Already Shipped. You can't cancel a shipped order.<br/>")
            elif jCompareTo(status, OrderHistoryData.PREPROCESSING) == 0:
                return jstr(jstr("Order ") & jstr(this.id)) & jstr(" has been cancelled.<br/>")
            elif jCompareTo(status, OrderHistoryData.PARTIALLYSHIPPED) == 0:
                return jstr(jstr("Order ") & jstr(this.id)) & jstr(" Partially Shipped. You can cancel unshipped items, but not the whole order.<br/>")
            elif jCompareTo(status, OrderHistoryData.PROCESSING) == 0:
                var orderHistoryEntityInterface: OrderHistoryEntityInterface = OrderHistoryEntityFactory.getInstance()
                orderHistoryEntityInterface.setStatus(this.id, this.newStatus)
                return jstr(jstr("Order ") & jstr(this.id)) & jstr(" has been cancelled.<br/>")
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "setOrderStatus()")
            return "Error Setting Order Status"
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to set order status"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "setOrderStatus()", e)
            return jstr(jstr(jstr(jstr(error) & jstr("<br/>")) & jstr("Exception: ")) & jstr(e)) & jstr("<br/>")

when declared(newOrderHistoryHelperHook2):
    newOrderHistoryHelperHook2 = proc (propertiesHashMap: HashMap, pageContext: PageContext): TagHelper = newOrderHistoryHelper(propertiesHashMap, pageContext)

