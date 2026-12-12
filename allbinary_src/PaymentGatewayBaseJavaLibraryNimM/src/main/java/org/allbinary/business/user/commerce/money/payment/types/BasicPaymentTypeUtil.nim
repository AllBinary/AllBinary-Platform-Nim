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
# package org.allbinary.business.user.commerce.money.payment.types

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/user/commerce/money/payment/types/BasicPaymentType as BasicPaymentTypeModule
export BasicPaymentTypeModule

type
    BasicPaymentTypeUtil* = ref object of JObject
        paymentTypeVector*: BasicArrayList

proc newBasicPaymentTypeUtil*(): BasicPaymentTypeUtil
proc initBasicPaymentTypeUtil*(this: BasicPaymentTypeUtil)
proc getInstance*(t: typedesc[BasicPaymentTypeUtil]): BasicPaymentTypeUtil {.discardable.}
method add*(this: BasicPaymentTypeUtil, paymentType: BasicPaymentType) {.base.}
method get*(this: BasicPaymentTypeUtil, paymentTypeString: string): BasicPaymentType {.base, discardable.}
method isContain*(this: BasicPaymentTypeUtil, paymentType: BasicPaymentType): bool {.base, discardable.}
method difference*(this: BasicPaymentTypeUtil, a_PaymentTypeVector: BasicArrayList): BasicArrayList {.base, discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule

var BasicPaymentTypeUtil_instanceValue: BasicPaymentTypeUtil
var BasicPaymentTypeUtil_instanceSet = false
var BasicPaymentTypeUtil_instanceFailed = false
proc instance*(t: typedesc[BasicPaymentTypeUtil]): BasicPaymentTypeUtil =
    when defined(jClinits):
        if jStaticBlockFailed("BasicPaymentTypeUtil"):
            raise newJException("NoClassDefFoundError", "Could not initialize class BasicPaymentTypeUtil")
    if not BasicPaymentTypeUtil_instanceSet:
        BasicPaymentTypeUtil_instanceSet = true
        try:
            BasicPaymentTypeUtil_instanceValue = newBasicPaymentTypeUtil()
        except JException:
            BasicPaymentTypeUtil_instanceFailed = true
            raise
    elif BasicPaymentTypeUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BasicPaymentTypeUtil")
    BasicPaymentTypeUtil_instanceValue


# Java field initializers run after the base initializer
proc initFieldsBasicPaymentTypeUtil(this: BasicPaymentTypeUtil) =
    this.paymentTypeVector = newBasicArrayListD()
    discard

# Java initializer: call it from the static field getters or the init proc
proc staticInitializerBasicPaymentTypeUtil() =
        discard
jStaticBlock("BasicPaymentTypeUtil"):
    staticInitializerBasicPaymentTypeUtil()


proc getInstance*(t: typedesc[BasicPaymentTypeUtil]): BasicPaymentTypeUtil {.discardable.} =
        return BasicPaymentTypeUtil.instance

proc initBasicPaymentTypeUtil*(this: BasicPaymentTypeUtil) =
        this.initFieldsBasicPaymentTypeUtil()
        discard

proc newBasicPaymentTypeUtil*(): BasicPaymentTypeUtil =
    result = jnewNamed(BasicPaymentTypeUtil(), "org.allbinary.business.user.commerce.money.payment.types.BasicPaymentTypeUtil")
    initBasicPaymentTypeUtil(result)

method add*(this: BasicPaymentTypeUtil, paymentType: BasicPaymentType) {.base.} =
        this.paymentTypeVector.add(paymentType)

method get*(this: BasicPaymentTypeUtil, paymentTypeString: string): BasicPaymentType {.base, discardable.} =
        var size: int32 = this.paymentTypeVector.size()
        block:
            var i: int32 = 0
            while i < size:
                defer: i = i +% 1
                var paymentType: BasicPaymentType = BasicPaymentType(JObject(this.paymentTypeVector.get(i)))
                if paymentType.getName().compareTo(paymentTypeString) == 0:
                    return paymentType
        raise newJException("Exception", jstr("Unknown PaymentType: ") & jstr(paymentTypeString))

method isContain*(this: BasicPaymentTypeUtil, paymentType: BasicPaymentType): bool {.base, discardable.} =
        return this.paymentTypeVector.contains(paymentType)

method difference*(this: BasicPaymentTypeUtil, a_PaymentTypeVector: BasicArrayList): BasicArrayList {.base, discardable.} =
        var diff: BasicArrayList = newBasicArrayListD()
        var size: int32 = this.paymentTypeVector.size()
        block:
            var i: int32 = 0
            while i < size:
                defer: i = i +% 1
                var paymentType: BasicPaymentType = BasicPaymentType(JObject(this.paymentTypeVector.get(i)))
                if (not a_PaymentTypeVector.contains(paymentType)):
                    diff.add(paymentType)
        return diff

when defined(jStaticCheck):
    proc jStaticCheckBasicPaymentTypeUtil() {.used.} =
        discard BasicPaymentTypeUtil.getInstance()
        discard BasicPaymentTypeUtil.instance


when defined(jClinits):
    proc jclinitBasicPaymentTypeUtil*() =
        discard BasicPaymentTypeUtil.instance


