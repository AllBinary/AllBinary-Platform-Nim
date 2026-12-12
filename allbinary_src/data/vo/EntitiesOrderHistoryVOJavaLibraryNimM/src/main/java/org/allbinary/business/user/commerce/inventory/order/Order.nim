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
import java/lang/Boolean as BooleanModule
export BooleanModule
import java/io/Serializable as SerializableModule
export SerializableModule
import java/util/HashMap as HashMapModule
export HashMapModule
import java/util/Set as SetModule
export SetModule
import org/allbinary/business/context/modules/storefront/StoreFrontInterface as StoreFrontInterfaceModule
export StoreFrontInterfaceModule
import org/allbinary/business/user/commerce/inventory/basket/BasketInterface as BasketInterfaceModule
export BasketInterfaceModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/business/user/commerce/inventory/order/OrderInterface as OrderInterfaceModule
export OrderInterfaceModule

type
    Order* = ref object of OrderInterface
        basket*: BasketInterface
        paymentMethod*: string
        shippingType*: string
        storeName*: string
        special*: string
        id*: string
        userComment*: string
        userCancelComment*: string
        storeComment*: string
        storeCancelComment*: string

proc newOrder*(basket: BasketInterface): Order
proc newOrder*(storeName: string, basket: BasketInterface, id: string, shippingType: string, special: string, paymentMethod: string): Order
proc initOrder*(this: Order, basket: BasketInterface)
proc initOrder*(this: Order, storeName: string, basket: BasketInterface, id: string, shippingType: string, special: string, paymentMethod: string)
method isIdValid*(this: Order): bool {.base, discardable.}
method isValid*(this: Order): bool {.base, discardable.}
method getIdValidationInfo*(this: Order): string {.base, discardable.}
method setShippingMethod*(this: Order, shippingType: string)
method setPaymentMethod*(this: Order, value: string)
method setSpecial*(this: Order, special: string)
method setId*(this: Order, value: string) {.base.}
method setStoreName*(this: Order, value: string)
method setUserComments*(this: Order, value: string)
method setUserCancelComments*(this: Order, value: string)
method setStoreComments*(this: Order, value: string)
method setStoreCancelComments*(this: Order, value: string)
method getBasket*(this: Order): BasketInterface {.discardable.}
method getShippingMethod*(this: Order): string {.discardable.}
method getPaymentMethod*(this: Order): string {.discardable.}
method getSpecial*(this: Order): string {.discardable.}
method getId*(this: Order): string {.discardable.}
method getStoreName*(this: Order): string {.discardable.}
method getUserComments*(this: Order): string {.discardable.}
method getUserCancelComments*(this: Order): string {.discardable.}
method getStoreComments*(this: Order): string {.discardable.}
method getStoreCancelComments*(this: Order): string {.discardable.}
method reviewOrder*(this: Order, paymentMethod: string): string {.base, discardable.}
method viewOrder*(this: Order, paymentMethod: string): string {.base, discardable.}
method emailOrder*(this: Order, userName: string, paymentMethod: string, storeFrontInterface: StoreFrontInterface): string {.base, discardable.}
method toHashMapOrder*(this: Order): HashMap {.base, discardable.}
method toXmlNode*(this: Order, document: Document): Node {.base, discardable.}

import org/allbinary/business/context/modules/storefront/StoreFrontData as StoreFrontDataModule
export StoreFrontDataModule
import org/allbinary/business/entry/EntryData as EntryDataModule
export EntryDataModule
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
import org/allbinary/logic/string/StringValidationUtil as StringValidationUtilModule
export StringValidationUtilModule
import org/allbinary/business/user/commerce/inventory/order/OrderHistoryData as OrderHistoryDataModule
export OrderHistoryDataModule
import org/allbinary/business/user/commerce/inventory/order/OrderData as OrderDataModule
export OrderDataModule


# Java field initializers run after the base initializer
proc initFieldsOrder(this: Order) =
    
    
    
    
    
    
    this.userComment = ""
    this.userCancelComment = ""
    this.storeComment = ""
    this.storeCancelComment = ""
    discard

proc initOrder*(this: Order, basket: BasketInterface) =
        this.initFieldsOrder()
        this.basket = basket
        this.id = nil
        this.shippingType = StringUtil.getInstance().EMPTY_STRING

proc newOrder*(basket: BasketInterface): Order =
    result = jnewNamed(Order(), "org.allbinary.business.user.commerce.inventory.order.Order")
    initOrder(result, basket)

proc initOrder*(this: Order, storeName: string, basket: BasketInterface, id: string, shippingType: string, special: string, paymentMethod: string) =
        this.initFieldsOrder()
        this.storeName = storeName
        this.basket = basket
        this.id = id
        this.shippingType = shippingType
        this.special = special
        this.paymentMethod = paymentMethod

proc newOrder*(storeName: string, basket: BasketInterface, id: string, shippingType: string, special: string, paymentMethod: string): Order =
    result = jnewNamed(Order(), "org.allbinary.business.user.commerce.inventory.order.Order")
    initOrder(result, storeName, basket, id, shippingType, special, paymentMethod)

method isIdValid*(this: Order): bool {.base, discardable.} =
        if (jIsNil(this.getId())) or jCompareTo(this.getId(), StringUtil.getInstance().EMPTY_STRING) == 0 or jLength(this.getId()) > OrderHistoryData.MAXIDLEN or (not StringValidationUtil.getInstance().isNumber(this.getId())):
            return false
        return true

method isValid*(this: Order): bool {.base, discardable.} =
        return true

method getIdValidationInfo*(this: Order): string {.base, discardable.} =
        let EMPTY_STRING: string = StringUtil.getInstance().EMPTY_STRING
        if (jIsNil(this.getId())) or jCompareTo(this.getId(), EMPTY_STRING) == 0 or jLength(this.getId()) > OrderHistoryData.MAXIDLEN or (not StringValidationUtil.getInstance().isNumber(this.getId())):
            return jstr(jstr("Please enter a valid order Id < ") & jstr(OrderHistoryData.MAXIDLEN)) & jstr(" digits in length.<br>")
        return EMPTY_STRING

method setShippingMethod*(this: Order, shippingType: string) =
        this.shippingType = shippingType

method setPaymentMethod*(this: Order, value: string) =
        this.paymentMethod = value

method setSpecial*(this: Order, special: string) =
        this.special = special

method setId*(this: Order, value: string) {.base.} =
        this.id = value

method setStoreName*(this: Order, value: string) =
        this.storeName = value

method setUserComments*(this: Order, value: string) =
        this.userComment = value

method setUserCancelComments*(this: Order, value: string) =
        this.userCancelComment = value

method setStoreComments*(this: Order, value: string) =
        this.storeComment = value

method setStoreCancelComments*(this: Order, value: string) =
        this.storeCancelComment = value

method getBasket*(this: Order): BasketInterface {.discardable.} =
        return this.basket

method getShippingMethod*(this: Order): string {.discardable.} =
        return this.shippingType

method getPaymentMethod*(this: Order): string {.discardable.} =
        return this.paymentMethod

method getSpecial*(this: Order): string {.discardable.} =
        return this.special

method getId*(this: Order): string {.discardable.} =
        return this.id

method getStoreName*(this: Order): string {.discardable.} =
        return this.storeName

method getUserComments*(this: Order): string {.discardable.} =
        return this.userComment

method getUserCancelComments*(this: Order): string {.discardable.} =
        return this.userCancelComment

method getStoreComments*(this: Order): string {.discardable.} =
        return this.storeComment

method getStoreCancelComments*(this: Order): string {.discardable.} =
        return this.storeCancelComment

method reviewOrder*(this: Order, paymentMethod: string): string {.base, discardable.} =
        return "Create your own Order.reviewOrder"

method viewOrder*(this: Order, paymentMethod: string): string {.base, discardable.} =
        return "Create your own Order.viewOrder"

method emailOrder*(this: Order, userName: string, paymentMethod: string, storeFrontInterface: StoreFrontInterface): string {.base, discardable.} =
        return "Create your own Order.emailOrder"

method toHashMapOrder*(this: Order): HashMap {.base, discardable.} =
        var hashMap: HashMap = StdUtil.getInstance().createHashMap()
        hashMap.put(PaymentData.METHOD, this.paymentMethod)
        hashMap.put(ShippingMethodData.NAME, this.shippingType)
        hashMap.put(StoreFrontData.getInstance().NAME, this.storeName)
        hashMap.put(EntryData.getInstance().SPECIAL, this.special)
        hashMap.put(OrderData.ID, this.id)
        hashMap.put(OrderData.CUSTOMERCOMMENT, this.userComment)
        hashMap.put(OrderData.CUSTOMERCANCELCOMMENT, this.userCancelComment)
        hashMap.put(OrderData.STORECOMMENT, this.storeComment)
        hashMap.put(OrderData.STORECANCELCOMMENT, this.storeCancelComment)
        return hashMap

method toXmlNode*(this: Order, document: Document): Node {.base, discardable.} =
        var hashMap: HashMap = this.toHashMapOrder()
        var keySet: Set = hashMap.keySet()
        var keyArray: JArray[JObject] = keySet.toArray()
        var size: int32 = keyArray.length
        var node: Node = document.createElement(OrderData.ORDER)
        block:
            var i: int32 = 0
            while i < size:
                defer: i = i +% 1
                var name: string = jCastString(keyArray[i])
                var value: string = jCastString(hashMap.get(name))
                value = StringUtil.getInstance().getNonNull(value)
                node.appendChild(ModDomHelper.createNameValueNodes(document, name, value))
        return node

