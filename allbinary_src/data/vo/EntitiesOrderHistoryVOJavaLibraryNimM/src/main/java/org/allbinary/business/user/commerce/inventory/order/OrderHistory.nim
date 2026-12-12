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
# package org.allbinary.business.user.commerce.inventory.order

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Long as LongModule
export LongModule
import java/util/Date as DateModule
export DateModule
import java/util/HashMap as HashMapModule
export HashMapModule
import java/util/Set as SetModule
export SetModule
import org/allbinary/business/user/address/StreetAddress as StreetAddressModule
export StreetAddressModule
import org/allbinary/business/user/commerce/inventory/basket/BasketInterface as BasketInterfaceModule
export BasketInterfaceModule
import org/allbinary/business/user/commerce/money/Money as MoneyModule
export MoneyModule
import org/allbinary/business/user/commerce/money/payment/Payment as PaymentModule
export PaymentModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/business/user/commerce/inventory/order/Order as OrderModule
export OrderModule
import org/allbinary/business/user/commerce/inventory/order/OrderHistoryInterface as OrderHistoryInterfaceModule
export OrderHistoryInterfaceModule

type
    OrderHistory* = ref object of Order
        userName*: string
        shippingAddress*: StreetAddress
        billingAddress*: StreetAddress
        payment*: Payment
        shipDate*: string
        orderDate*: string
        transDate*: string
        cancelDate*: string
        status*: string
        subTotal*: Money
        shippingCost*: Money
        taxes*: Money
        total*: Money

converter jAsOrderHistoryInterface*(value: OrderHistory): OrderHistoryInterface = cast[OrderHistoryInterface](value)
proc newOrderHistory*(basketInterface: BasketInterface): OrderHistory
proc newOrderHistory*(basketInterface: BasketInterface, orderHistory: OrderHistory): OrderHistory
proc newOrderHistory*(basketInterface: BasketInterface, orderHistoryHashMap: HashMap): OrderHistory
proc initOrderHistory*(this: OrderHistory, basketInterface: BasketInterface)
proc initOrderHistory*(this: OrderHistory, basketInterface: BasketInterface, orderHistory: OrderHistory)
proc initOrderHistory*(this: OrderHistory, basketInterface: BasketInterface, orderHistoryHashMap: HashMap)
method setUserName*(this: OrderHistory, value: string) {.base.}
method setDefaultShippingAddress*(this: OrderHistory, shippingAddress: StreetAddress) {.base.}
method setBillingAddress*(this: OrderHistory, billingAddress: StreetAddress) {.base.}
method setPaymentInfo*(this: OrderHistory, payment: Payment) {.base.}
method setShipDate*(this: OrderHistory, value: string) {.base.}
method setOrderDate*(this: OrderHistory, value: string) {.base.}
method setTransDate*(this: OrderHistory, value: string) {.base.}
method setCancelDate*(this: OrderHistory, value: string) {.base.}
method setStatus*(this: OrderHistory, value: string) {.base.}
method setSubTotal*(this: OrderHistory, value: Money) {.base.}
method setShippingCost*(this: OrderHistory, value: Money) {.base.}
method setTaxes*(this: OrderHistory, value: Money) {.base.}
method setTotal*(this: OrderHistory, value: Money) {.base.}
method getUserName*(this: OrderHistory): string {.base, discardable.}
method getShippingAddress*(this: OrderHistory): StreetAddress {.base, discardable.}
method getBillingAddress*(this: OrderHistory): StreetAddress {.base, discardable.}
method getPaymentInfo*(this: OrderHistory): Payment {.base, discardable.}
method getShipDate*(this: OrderHistory): string {.base, discardable.}
method getOrderDate*(this: OrderHistory): string {.base, discardable.}
method getTransDate*(this: OrderHistory): string {.base, discardable.}
method getCancelDate*(this: OrderHistory): string {.base, discardable.}
method getStatus*(this: OrderHistory): string {.base, discardable.}
method getSubTotal*(this: OrderHistory): Money {.base, discardable.}
method getShippingCost*(this: OrderHistory): Money {.base, discardable.}
method getTaxes*(this: OrderHistory): Money {.base, discardable.}
method getTotal*(this: OrderHistory): Money {.base, discardable.}
method toHashMap*(this: OrderHistory): HashMap {.base, discardable.}
method toXmlNode*(this: OrderHistory, document: Document): Node {.discardable.}
method getPaymentMethod*(this: OrderHistory): string {.discardable.}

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
import org/allbinary/business/user/commerce/money/MoneyException as MoneyExceptionModule
export MoneyExceptionModule
import org/allbinary/business/user/commerce/money/payment/PaymentData as PaymentDataModule
export PaymentDataModule
import org/allbinary/business/user/commerce/shipping/ShippingMethodData as ShippingMethodDataModule
export ShippingMethodDataModule
import org/allbinary/data/tree/dom/ModDomHelper as ModDomHelperModule
export ModDomHelperModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/business/user/commerce/inventory/order/OrderData as OrderDataModule
export OrderDataModule
import org/allbinary/business/user/commerce/inventory/order/OrderHistoryData as OrderHistoryDataModule
export OrderHistoryDataModule


# Java field initializers run after the base initializer
proc initFieldsOrderHistory(this: OrderHistory) =
    
    
    
    
    
    
    
    
    
    
    
    
    
    discard

proc initOrderHistory*(this: OrderHistory, basketInterface: BasketInterface) =
        initOrder(this, basketInterface)
        this.initFieldsOrderHistory()

proc newOrderHistory*(basketInterface: BasketInterface): OrderHistory =
    result = jnewNamed(OrderHistory(), "org.allbinary.business.user.commerce.inventory.order.OrderHistory")
    initOrderHistory(result, basketInterface)

proc initOrderHistory*(this: OrderHistory, basketInterface: BasketInterface, orderHistory: OrderHistory) =
        initOrder(this, orderHistory.getStoreName(), basketInterface, orderHistory.getId(), orderHistory.getShippingMethod(), orderHistory.getSpecial(), orderHistory.getPaymentMethod())
        this.initFieldsOrderHistory()
        this.userName = orderHistory.getUserName()
        this.shippingAddress = orderHistory.getShippingAddress()
        this.billingAddress = orderHistory.getBillingAddress()
        this.payment = orderHistory.getPaymentInfo()
        this.shipDate = orderHistory.getShipDate()
        this.orderDate = orderHistory.getOrderDate()
        this.transDate = orderHistory.getTransDate()
        this.cancelDate = orderHistory.getCancelDate()
        this.status = orderHistory.getStatus()
        this.subTotal = orderHistory.getSubTotal()
        this.shippingCost = orderHistory.getShippingCost()
        this.taxes = orderHistory.getTaxes()
        this.total = orderHistory.getTotal()
        jSuperStatement(procCall(Order(this).setUserComments(jCastString(orderHistory.getUserComments()))))
        jSuperStatement(procCall(Order(this).setUserCancelComments(jCastString(orderHistory.getUserCancelComments()))))
        jSuperStatement(procCall(Order(this).setStoreComments(jCastString(orderHistory.getStoreComments()))))
        jSuperStatement(procCall(Order(this).setStoreCancelComments(jCastString(orderHistory.getStoreCancelComments()))))

proc newOrderHistory*(basketInterface: BasketInterface, orderHistory: OrderHistory): OrderHistory =
    result = jnewNamed(OrderHistory(), "org.allbinary.business.user.commerce.inventory.order.OrderHistory")
    initOrderHistory(result, basketInterface, orderHistory)

proc initOrderHistory*(this: OrderHistory, basketInterface: BasketInterface, orderHistoryHashMap: HashMap) =
        initOrder(this, jCastString(orderHistoryHashMap.get(StoreFrontData.getInstance().NAME)), basketInterface, jCastString(orderHistoryHashMap.get(OrderData.ID)), jCastString(orderHistoryHashMap.get(ShippingMethodData.NAME)), jCastString(orderHistoryHashMap.get(EntryData.getInstance().SPECIAL)), jCastString(orderHistoryHashMap.get(PaymentData.METHOD)))
        this.initFieldsOrderHistory()
        this.shippingAddress = newStreetAddress(jCastString(orderHistoryHashMap.get(ShippingAddressData.NAME)), jCastString(orderHistoryHashMap.get(ShippingAddressData.STREET)), jCastString(orderHistoryHashMap.get(ShippingAddressData.CITY)), jCastString(orderHistoryHashMap.get(ShippingAddressData.STATE)), jCastString(orderHistoryHashMap.get(ShippingAddressData.CODE)), jCastString(orderHistoryHashMap.get(ShippingAddressData.COUNTRY)))
        this.billingAddress = newStreetAddress(jCastString(orderHistoryHashMap.get(BillingAddressData.NAME)), jCastString(orderHistoryHashMap.get(BillingAddressData.STREET)), jCastString(orderHistoryHashMap.get(BillingAddressData.CITY)), jCastString(orderHistoryHashMap.get(BillingAddressData.STATE)), jCastString(orderHistoryHashMap.get(BillingAddressData.CODE)), jCastString(orderHistoryHashMap.get(BillingAddressData.COUNTRY)))
        this.payment = newPayment(orderHistoryHashMap)
        this.userName = jCastString(orderHistoryHashMap.get(UserData.USERNAME))
        this.orderDate = jCastString(orderHistoryHashMap.get(OrderHistoryData.ORDERDATE))
        this.shipDate = jCastString(orderHistoryHashMap.get(OrderHistoryData.SHIPPEDDATE))
        this.transDate = jCastString(orderHistoryHashMap.get(OrderHistoryData.TRANSDATE))
        this.cancelDate = jCastString(orderHistoryHashMap.get(OrderHistoryData.CANCELDATE))
        this.status = jCastString(orderHistoryHashMap.get(OrderHistoryData.STATUS))
        this.subTotal = newMoney(jCastString(orderHistoryHashMap.get(OrderHistoryData.SUBTOTAL)))
        this.total = newMoney(jCastString(orderHistoryHashMap.get(OrderHistoryData.TOTAL)))
        this.shippingCost = newMoney(jCastString(orderHistoryHashMap.get(OrderHistoryData.SHIPPINGCOST)))
        this.taxes = newMoney(jCastString(orderHistoryHashMap.get(OrderHistoryData.TAX)))
        jSuperStatement(procCall(Order(this).setUserComments(jCastString(orderHistoryHashMap.get(OrderData.CUSTOMERCOMMENT)))))
        jSuperStatement(procCall(Order(this).setUserCancelComments(jCastString(orderHistoryHashMap.get(OrderData.CUSTOMERCANCELCOMMENT)))))
        jSuperStatement(procCall(Order(this).setStoreComments(jCastString(orderHistoryHashMap.get(OrderData.STORECOMMENT)))))
        jSuperStatement(procCall(Order(this).setStoreCancelComments(jCastString(orderHistoryHashMap.get(OrderData.STORECANCELCOMMENT)))))

proc newOrderHistory*(basketInterface: BasketInterface, orderHistoryHashMap: HashMap): OrderHistory =
    result = jnewNamed(OrderHistory(), "org.allbinary.business.user.commerce.inventory.order.OrderHistory")
    initOrderHistory(result, basketInterface, orderHistoryHashMap)

method setUserName*(this: OrderHistory, value: string) {.base.} =
        this.userName = value

method setDefaultShippingAddress*(this: OrderHistory, shippingAddress: StreetAddress) {.base.} =
        this.shippingAddress = shippingAddress

method setBillingAddress*(this: OrderHistory, billingAddress: StreetAddress) {.base.} =
        this.billingAddress = billingAddress

method setPaymentInfo*(this: OrderHistory, payment: Payment) {.base.} =
        this.payment = payment

method setShipDate*(this: OrderHistory, value: string) {.base.} =
        this.shipDate = value

method setOrderDate*(this: OrderHistory, value: string) {.base.} =
        this.orderDate = value

method setTransDate*(this: OrderHistory, value: string) {.base.} =
        this.transDate = value

method setCancelDate*(this: OrderHistory, value: string) {.base.} =
        this.cancelDate = value

method setStatus*(this: OrderHistory, value: string) {.base.} =
        this.status = value

method setSubTotal*(this: OrderHistory, value: Money) {.base.} =
        this.subTotal = value

method setShippingCost*(this: OrderHistory, value: Money) {.base.} =
        this.shippingCost = value

method setTaxes*(this: OrderHistory, value: Money) {.base.} =
        this.taxes = value

method setTotal*(this: OrderHistory, value: Money) {.base.} =
        this.total = value

method getUserName*(this: OrderHistory): string {.base, discardable.} =
        return this.userName

method getShippingAddress*(this: OrderHistory): StreetAddress {.base, discardable.} =
        return this.shippingAddress

method getBillingAddress*(this: OrderHistory): StreetAddress {.base, discardable.} =
        return this.billingAddress

method getPaymentInfo*(this: OrderHistory): Payment {.base, discardable.} =
        return this.payment

method getShipDate*(this: OrderHistory): string {.base, discardable.} =
        return this.shipDate

method getOrderDate*(this: OrderHistory): string {.base, discardable.} =
        return this.orderDate

method getTransDate*(this: OrderHistory): string {.base, discardable.} =
        return this.transDate

method getCancelDate*(this: OrderHistory): string {.base, discardable.} =
        return this.cancelDate

method getStatus*(this: OrderHistory): string {.base, discardable.} =
        return this.status

method getSubTotal*(this: OrderHistory): Money {.base, discardable.} =
        return this.subTotal

method getShippingCost*(this: OrderHistory): Money {.base, discardable.} =
        return this.shippingCost

method getTaxes*(this: OrderHistory): Money {.base, discardable.} =
        return this.taxes

method getTotal*(this: OrderHistory): Money {.base, discardable.} =
        return this.total

method toHashMap*(this: OrderHistory): HashMap {.base, discardable.} =
        var hashMap: HashMap = StdUtil.getInstance().createHashMap()
        hashMap.put(UserData.USERNAME, this.userName)
        hashMap.put(OrderHistoryData.ORDERDATE, this.orderDate)
        hashMap.put(OrderHistoryData.SHIPPEDDATE, this.shipDate)
        hashMap.put(OrderHistoryData.TRANSDATE, this.transDate)
        hashMap.put(OrderHistoryData.CANCELDATE, this.cancelDate)
        hashMap.put(OrderHistoryData.ORDERDATEFORMATTED, newDate(this.orderDate.longValue()).toString())
        hashMap.put(OrderHistoryData.SHIPPEDDATEFORMATTED, newDate(this.shipDate.longValue()).toString())
        hashMap.put(OrderHistoryData.TRANSDATEFORMATTED, newDate(this.transDate.longValue()).toString())
        hashMap.put(OrderHistoryData.CANCELDATEFORMATTED, newDate(this.cancelDate.longValue()).toString())
        hashMap.put(OrderHistoryData.STATUS, this.status)
        hashMap.put(OrderHistoryData.SUBTOTAL, this.subTotal.toString())
        hashMap.put(OrderHistoryData.TOTAL, this.total.toString())
        hashMap.put(OrderHistoryData.SHIPPINGCOST, this.shippingCost.toString())
        hashMap.put(OrderHistoryData.TAX, this.taxes.toString())
        return hashMap

method toXmlNode*(this: OrderHistory, document: Document): Node {.discardable.} =
        var hashMap: HashMap = this.toHashMap()
        var keySet: Set = hashMap.keySet()
        var keyArray: JArray[JObject] = keySet.toArray()
        var size: int32 = keyArray.length
        var node: Node = document.createElement(OrderHistoryData.ORDERHISTORY)
        node.appendChild(procCall(Order(this).toXmlNode(document)))
        var billingAddressNode: Node = document.createElement(BillingAddressData.BILLINGADDRESS)
        billingAddressNode.appendChild(this.billingAddress.toXmlNode(document))
        var shippingAddressNode: Node = document.createElement(ShippingAddressData.SHIPPINGADDRESS)
        shippingAddressNode.appendChild(this.shippingAddress.toXmlNode(document))
        node.appendChild(billingAddressNode)
        node.appendChild(shippingAddressNode)
        node.appendChild(this.payment.toXmlNode(document))
        block:
            var i: int32 = 0
            while i < size:
                defer: i = i +% 1
                var name: string = jCastString(keyArray[i])
                var value: string = jCastString(hashMap.get(name))
                value = StringUtil.getInstance().getNonNull(value)
                node.appendChild(ModDomHelper.createNameValueNodes(document, name, value))
        return node

method getPaymentMethod*(this: OrderHistory): string {.discardable.} =
        return procCall(Order(this).getPaymentMethod())

when declared(newOrderHistoryHook1):
    newOrderHistoryHook1 = proc (basketInterface: BasketInterface): Order = newOrderHistory(basketInterface)

when declared(newOrderHistoryHook2):
    newOrderHistoryHook2 = proc (basketInterface: BasketInterface, orderHistory: OrderHistory): Order = newOrderHistory(basketInterface, orderHistory)

when declared(newOrderHistoryHook2):
    newOrderHistoryHook2 = proc (basketInterface: BasketInterface, orderHistoryHashMap: HashMap): Order = newOrderHistory(basketInterface, orderHistoryHashMap)

