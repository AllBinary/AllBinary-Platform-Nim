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
import org/allbinary/business/user/address/StreetAddress as StreetAddressModule
export StreetAddressModule
import org/allbinary/business/user/commerce/money/Money as MoneyModule
export MoneyModule
import org/allbinary/business/user/commerce/money/payment/Payment as PaymentModule
export PaymentModule

type
    OrderHistoryInterface* = ref object of JObject

proc newOrderHistoryInterface*(): OrderHistoryInterface = OrderHistoryInterface()



method setUserName*(this: OrderHistoryInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setUserName")

method setDefaultShippingAddress*(this: OrderHistoryInterface, shippingAddress: StreetAddress) {.base.} =
        raise newJException("AbstractMethodError", "setDefaultShippingAddress")

method setBillingAddress*(this: OrderHistoryInterface, billingAddress: StreetAddress) {.base.} =
        raise newJException("AbstractMethodError", "setBillingAddress")

method setPaymentInfo*(this: OrderHistoryInterface, payment: Payment) {.base.} =
        raise newJException("AbstractMethodError", "setPaymentInfo")

method setShipDate*(this: OrderHistoryInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setShipDate")

method setOrderDate*(this: OrderHistoryInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setOrderDate")

method setTransDate*(this: OrderHistoryInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setTransDate")

method setCancelDate*(this: OrderHistoryInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setCancelDate")

method setStatus*(this: OrderHistoryInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setStatus")

method setSubTotal*(this: OrderHistoryInterface, value: Money) {.base.} =
        raise newJException("AbstractMethodError", "setSubTotal")

method setShippingCost*(this: OrderHistoryInterface, value: Money) {.base.} =
        raise newJException("AbstractMethodError", "setShippingCost")

method setTaxes*(this: OrderHistoryInterface, value: Money) {.base.} =
        raise newJException("AbstractMethodError", "setTaxes")

method setTotal*(this: OrderHistoryInterface, value: Money) {.base.} =
        raise newJException("AbstractMethodError", "setTotal")

method getUserName*(this: OrderHistoryInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getUserName")

method getShippingAddress*(this: OrderHistoryInterface): StreetAddress {.base, discardable.} =
        raise newJException("AbstractMethodError", "getShippingAddress")

method getBillingAddress*(this: OrderHistoryInterface): StreetAddress {.base, discardable.} =
        raise newJException("AbstractMethodError", "getBillingAddress")

method getPaymentInfo*(this: OrderHistoryInterface): Payment {.base, discardable.} =
        raise newJException("AbstractMethodError", "getPaymentInfo")

method getShipDate*(this: OrderHistoryInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getShipDate")

method getOrderDate*(this: OrderHistoryInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getOrderDate")

method getTransDate*(this: OrderHistoryInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getTransDate")

method getCancelDate*(this: OrderHistoryInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getCancelDate")

method getStatus*(this: OrderHistoryInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getStatus")

method getSubTotal*(this: OrderHistoryInterface): Money {.base, discardable.} =
        raise newJException("AbstractMethodError", "getSubTotal")

method getShippingCost*(this: OrderHistoryInterface): Money {.base, discardable.} =
        raise newJException("AbstractMethodError", "getShippingCost")

method getTaxes*(this: OrderHistoryInterface): Money {.base, discardable.} =
        raise newJException("AbstractMethodError", "getTaxes")

method getTotal*(this: OrderHistoryInterface): Money {.base, discardable.} =
        raise newJException("AbstractMethodError", "getTotal")

method getPaymentMethod*(this: OrderHistoryInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getPaymentMethod")

