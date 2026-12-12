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
    UpdateOrderHelper* = ref object of TagHelper
        logUtil*: LogUtil
        request*: HttpServletRequest
        entryId*: string
        orderId*: string
        userName*: string
        storeName*: string
        shipDate*: string
        orderDate*: string
        transDate*: string
        cancelDate*: string
        status*: string
        paymentMethod*: string
        name*: string
        `type`*: string
        expiration*: string
        number*: string
        encryption*: string
        billingName*: string
        billingStreet*: string
        billingCity*: string
        billingState*: string
        billingCode*: string
        billingCountry*: string
        shippingName*: string
        shippingStreet*: string
        shippingCity*: string
        shippingState*: string
        shippingCode*: string
        shippingCountry*: string
        shippingMethodName*: string
        subTotal*: string
        shippingCost*: string
        tax*: string
        total*: string
        special*: string
        userComment*: string
        userCancelComment*: string
        storeComment*: string
        storeCancelComment*: string

proc newUpdateOrderHelper*(hashMap: HashMap, pageContext: PageContext): UpdateOrderHelper
proc initUpdateOrderHelper*(this: UpdateOrderHelper, hashMap: HashMap, pageContext: PageContext)
method getFormData*(this: UpdateOrderHelper) {.base.}
method update*(this: UpdateOrderHelper): string {.base, discardable.}

import org/allbinary/business/context/modules/storefront/StoreFrontData as StoreFrontDataModule
export StoreFrontDataModule
import org/allbinary/business/entry/EntryData as EntryDataModule
export EntryDataModule
import org/allbinary/business/user/UserData as UserDataModule
export UserDataModule
import org/allbinary/business/user/address/BillingAddressData as BillingAddressDataModule
export BillingAddressDataModule
import org/allbinary/business/user/address/ShippingAddressData as ShippingAddressDataModule
export ShippingAddressDataModule
import org/allbinary/business/user/commerce/inventory/order/OrderData as OrderDataModule
export OrderDataModule
import org/allbinary/business/user/commerce/inventory/order/OrderHistoryData as OrderHistoryDataModule
export OrderHistoryDataModule
import org/allbinary/business/user/commerce/money/payment/PaymentData as PaymentDataModule
export PaymentDataModule
import org/allbinary/business/user/commerce/shipping/ShippingMethodData as ShippingMethodDataModule
export ShippingMethodDataModule
import org/allbinary/data/tables/user/commerce/inventory/order/OrderHistoryEntityFactory as OrderHistoryEntityFactoryModule
export OrderHistoryEntityFactoryModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsUpdateOrderHelper(this: UpdateOrderHelper) =
    this.logUtil = LogUtil.getInstance()
    
    this.entryId = ""
    this.orderId = ""
    this.userName = ""
    this.storeName = ""
    this.shipDate = ""
    this.orderDate = ""
    this.transDate = ""
    this.cancelDate = ""
    this.status = ""
    this.paymentMethod = ""
    this.name = ""
    this.`type` = ""
    this.expiration = ""
    this.number = ""
    this.encryption = ""
    this.billingName = ""
    this.billingStreet = ""
    this.billingCity = ""
    this.billingState = ""
    this.billingCode = ""
    this.billingCountry = ""
    this.shippingName = ""
    this.shippingStreet = ""
    this.shippingCity = ""
    this.shippingState = ""
    this.shippingCode = ""
    this.shippingCountry = ""
    this.shippingMethodName = ""
    this.subTotal = ""
    this.shippingCost = ""
    this.tax = ""
    this.total = ""
    this.special = ""
    this.userComment = ""
    this.userCancelComment = ""
    this.storeComment = ""
    this.storeCancelComment = ""
    discard

proc initUpdateOrderHelper*(this: UpdateOrderHelper, hashMap: HashMap, pageContext: PageContext) =
        initTagHelper(this)
        this.initFieldsUpdateOrderHelper()
        this.request = HttpServletRequest(JObject(pageContext.getRequest()))
        this.getFormData()

proc newUpdateOrderHelper*(hashMap: HashMap, pageContext: PageContext): UpdateOrderHelper =
    result = jnewNamed(UpdateOrderHelper(), "admin.taghelpers.UpdateOrderHelper")
    initUpdateOrderHelper(result, hashMap, pageContext)

method getFormData*(this: UpdateOrderHelper) {.base.} =
        this.entryId = this.request.getParameter(EntryData.getInstance().ID)
        this.orderId = this.request.getParameter(OrderData.ID)
        this.userName = this.request.getParameter(UserData.USERNAME)
        this.storeName = this.request.getParameter(StoreFrontData.getInstance().NAME)
        this.shipDate = this.request.getParameter(OrderHistoryData.SHIPPEDDATE)
        this.orderDate = this.request.getParameter(OrderHistoryData.ORDERDATE)
        this.transDate = this.request.getParameter(OrderHistoryData.TRANSDATE)
        this.cancelDate = this.request.getParameter(OrderHistoryData.CANCELDATE)
        this.status = this.request.getParameter(OrderHistoryData.STATUS)
        this.paymentMethod = this.request.getParameter(PaymentData.METHOD)
        this.name = this.request.getParameter(PaymentData.NAME)
        this.`type` = this.request.getParameter(PaymentData.TYPE)
        this.expiration = this.request.getParameter(PaymentData.EXPIRATION)
        this.number = this.request.getParameter(PaymentData.NUMBERStatic)
        this.encryption = this.request.getParameter(EntryData.getInstance().ENCRYPTION)
        this.billingName = this.request.getParameter(BillingAddressData.NAME)
        this.billingStreet = this.request.getParameter(BillingAddressData.STREET)
        this.billingCity = this.request.getParameter(BillingAddressData.CITY)
        this.billingState = this.request.getParameter(BillingAddressData.STATE)
        this.billingCode = this.request.getParameter(BillingAddressData.CODE)
        this.billingCountry = this.request.getParameter(BillingAddressData.COUNTRY)
        this.shippingName = this.request.getParameter(ShippingAddressData.NAME)
        this.shippingStreet = this.request.getParameter(ShippingAddressData.STREET)
        this.shippingCity = this.request.getParameter(ShippingAddressData.CITY)
        this.shippingState = this.request.getParameter(ShippingAddressData.STATE)
        this.shippingCode = this.request.getParameter(ShippingAddressData.CODE)
        this.shippingCountry = this.request.getParameter(ShippingAddressData.COUNTRY)
        this.shippingMethodName = this.request.getParameter(ShippingMethodData.NAME)
        this.subTotal = this.request.getParameter(OrderHistoryData.SUBTOTAL)
        this.shippingCost = this.request.getParameter(OrderHistoryData.SHIPPINGCOST)
        this.tax = this.request.getParameter(OrderHistoryData.TAX)
        this.total = this.request.getParameter(OrderHistoryData.TOTAL)
        this.special = this.request.getParameter(EntryData.getInstance().SPECIAL)
        this.userComment = this.request.getParameter(OrderData.CUSTOMERCOMMENT)
        this.userCancelComment = this.request.getParameter(OrderData.CUSTOMERCANCELCOMMENT)
        this.storeComment = this.request.getParameter(OrderData.STORECOMMENT)
        this.storeCancelComment = this.request.getParameter(OrderData.STORECANCELCOMMENT)

method update*(this: UpdateOrderHelper): string {.base, discardable.} =
        try:
            var success: string = "Successful update"
            var orderHashMap: HashMap = StdUtil.getInstance().createHashMap()
            var whereHashMap: HashMap = StdUtil.getInstance().createHashMap()
            orderHashMap.put(EntryData.getInstance().ID, this.entryId)
            orderHashMap.put(OrderData.ID, this.orderId)
            orderHashMap.put(UserData.USERNAME, this.userName)
            orderHashMap.put(StoreFrontData.getInstance().NAME, this.storeName)
            orderHashMap.put(OrderHistoryData.SHIPPEDDATE, this.shipDate)
            orderHashMap.put(OrderHistoryData.ORDERDATE, this.orderDate)
            orderHashMap.put(OrderHistoryData.TRANSDATE, this.transDate)
            orderHashMap.put(OrderHistoryData.CANCELDATE, this.cancelDate)
            orderHashMap.put(OrderHistoryData.STATUS, this.status)
            orderHashMap.put(PaymentData.METHOD, this.paymentMethod)
            orderHashMap.put(PaymentData.NAME, this.name)
            orderHashMap.put(PaymentData.TYPE, this.`type`)
            orderHashMap.put(PaymentData.EXPIRATION, this.expiration)
            orderHashMap.put(BillingAddressData.NAME, this.billingName)
            orderHashMap.put(BillingAddressData.STREET, this.billingStreet)
            orderHashMap.put(BillingAddressData.CITY, this.billingCity)
            orderHashMap.put(BillingAddressData.STATE, this.billingState)
            orderHashMap.put(BillingAddressData.CODE, this.billingCode)
            orderHashMap.put(BillingAddressData.COUNTRY, this.billingCountry)
            orderHashMap.put(ShippingAddressData.NAME, this.shippingName)
            orderHashMap.put(ShippingAddressData.STREET, this.shippingStreet)
            orderHashMap.put(ShippingAddressData.CITY, this.shippingCity)
            orderHashMap.put(ShippingAddressData.STATE, this.shippingState)
            orderHashMap.put(ShippingAddressData.CODE, this.shippingCode)
            orderHashMap.put(ShippingAddressData.COUNTRY, this.shippingCountry)
            orderHashMap.put(ShippingMethodData.NAME, this.shippingMethodName)
            orderHashMap.put(OrderHistoryData.SUBTOTAL, this.subTotal)
            orderHashMap.put(OrderHistoryData.SHIPPINGCOST, this.shippingCost)
            orderHashMap.put(OrderHistoryData.TAX, this.tax)
            orderHashMap.put(OrderHistoryData.TOTAL, this.total)
            orderHashMap.put(EntryData.getInstance().SPECIAL, this.special)
            orderHashMap.put(OrderData.CUSTOMERCOMMENT, this.userComment)
            orderHashMap.put(OrderData.CUSTOMERCANCELCOMMENT, this.userCancelComment)
            orderHashMap.put(OrderData.STORECOMMENT, this.storeComment)
            orderHashMap.put(OrderData.STORECANCELCOMMENT, this.storeCancelComment)
            whereHashMap.put(OrderData.ID, this.orderId)
            OrderHistoryEntityFactory.getInstance().update(whereHashMap, orderHashMap)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "update()")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to update order table"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "update()", e)
            return error

when declared(newUpdateOrderHelperHook2):
    newUpdateOrderHelperHook2 = proc (hashMap: HashMap, pageContext: PageContext): TagHelper = newUpdateOrderHelper(hashMap, pageContext)

