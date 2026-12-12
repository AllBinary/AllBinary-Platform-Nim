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
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/user/commerce/money/payment/gateway/processor/PaymentProcessorInterfaceFactoryInterface as PaymentProcessorInterfaceFactoryInterfaceModule
export PaymentProcessorInterfaceFactoryInterfaceModule
import org/allbinary/business/user/commerce/money/payment/gateway/transaction/PaymentTransactionInterfaceFactoryInterface as PaymentTransactionInterfaceFactoryInterfaceModule
export PaymentTransactionInterfaceFactoryInterfaceModule
import org/allbinary/business/user/commerce/money/payment/types/BasicPaymentType as BasicPaymentTypeModule
export BasicPaymentTypeModule

type
    PaymentType* = ref object of JObject
        basicPaymentType*: BasicPaymentType
        paymentTransactionInterfaceFactoryInterface*: PaymentTransactionInterfaceFactoryInterface
        paymentProcessorInterfaceFactoryInterface*: PaymentProcessorInterfaceFactoryInterface

proc newPaymentType*(basicPaymentType: BasicPaymentType): PaymentType
proc newPaymentType*(basicPaymentType: BasicPaymentType, paymentTransactionInterfaceFactoryInterface: PaymentTransactionInterfaceFactoryInterface, paymentProcessorInterfaceFactoryInterface: PaymentProcessorInterfaceFactoryInterface): PaymentType
proc initPaymentType*(this: PaymentType, basicPaymentType: BasicPaymentType)
proc initPaymentType*(this: PaymentType, basicPaymentType: BasicPaymentType, paymentTransactionInterfaceFactoryInterface: PaymentTransactionInterfaceFactoryInterface, paymentProcessorInterfaceFactoryInterface: PaymentProcessorInterfaceFactoryInterface)
method getPaymentTransactionInterfaceFactoryInterface*(this: PaymentType): PaymentTransactionInterfaceFactoryInterface {.base, discardable.}
method getPaymentProcessorInterfaceFactoryInterface*(this: PaymentType): PaymentProcessorInterfaceFactoryInterface {.base, discardable.}
method toVector*(this: PaymentType): BasicArrayList {.base, discardable.}
method toHashMap*(this: PaymentType): HashMap {.base, discardable.}
method getBasicPaymentType*(this: PaymentType): BasicPaymentType {.base, discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/business/user/commerce/money/payment/gateway/PaymentGatewayData as PaymentGatewayDataModule
export PaymentGatewayDataModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/business/user/commerce/money/payment/types/PaymentTypeUtil as PaymentTypeUtilModule
export PaymentTypeUtilModule


# Java field initializers run after the base initializer
proc initFieldsPaymentType(this: PaymentType) =
    
    
    
    discard

proc initPaymentType*(this: PaymentType, basicPaymentType: BasicPaymentType) =
        this.initFieldsPaymentType()
        this.basicPaymentType = basicPaymentType
        this.paymentTransactionInterfaceFactoryInterface = nil
        this.paymentProcessorInterfaceFactoryInterface = nil
        PaymentTypeUtil.getInstance().add(this)

proc newPaymentType*(basicPaymentType: BasicPaymentType): PaymentType =
    result = jnewNamed(PaymentType(), "org.allbinary.business.user.commerce.money.payment.types.PaymentType")
    initPaymentType(result, basicPaymentType)

proc initPaymentType*(this: PaymentType, basicPaymentType: BasicPaymentType, paymentTransactionInterfaceFactoryInterface: PaymentTransactionInterfaceFactoryInterface, paymentProcessorInterfaceFactoryInterface: PaymentProcessorInterfaceFactoryInterface) =
        this.initFieldsPaymentType()
        this.basicPaymentType = basicPaymentType
        this.paymentTransactionInterfaceFactoryInterface = paymentTransactionInterfaceFactoryInterface
        this.paymentProcessorInterfaceFactoryInterface = paymentProcessorInterfaceFactoryInterface
        PaymentTypeUtil.getInstance().add(this)

proc newPaymentType*(basicPaymentType: BasicPaymentType, paymentTransactionInterfaceFactoryInterface: PaymentTransactionInterfaceFactoryInterface, paymentProcessorInterfaceFactoryInterface: PaymentProcessorInterfaceFactoryInterface): PaymentType =
    result = jnewNamed(PaymentType(), "org.allbinary.business.user.commerce.money.payment.types.PaymentType")
    initPaymentType(result, basicPaymentType, paymentTransactionInterfaceFactoryInterface, paymentProcessorInterfaceFactoryInterface)

method getPaymentTransactionInterfaceFactoryInterface*(this: PaymentType): PaymentTransactionInterfaceFactoryInterface {.base, discardable.} =
        if (jIsNil(this.paymentTransactionInterfaceFactoryInterface)):
            raise newJException("Exception", "PaymentTransactionInterfaceFactoryInterface is Null")
        return this.paymentTransactionInterfaceFactoryInterface

method getPaymentProcessorInterfaceFactoryInterface*(this: PaymentType): PaymentProcessorInterfaceFactoryInterface {.base, discardable.} =
        if (jIsNil(this.paymentProcessorInterfaceFactoryInterface)):
            raise newJException("Exception", "PaymentProcessorInterfaceFactoryInterface is Null")
        return this.paymentProcessorInterfaceFactoryInterface

method toVector*(this: PaymentType): BasicArrayList {.base, discardable.} =
        var vector: BasicArrayList = newBasicArrayListD()
        vector.addAllList(this.getBasicPaymentType().toVector())
        if (not jIsNil(this.paymentTransactionInterfaceFactoryInterface)):
            vector.add(jClassName(this.paymentTransactionInterfaceFactoryInterface))
        if (not jIsNil(this.paymentProcessorInterfaceFactoryInterface)):
            vector.add(jClassName(this.paymentProcessorInterfaceFactoryInterface))
        return vector

method toHashMap*(this: PaymentType): HashMap {.base, discardable.} =
        var hashMap: HashMap = StdUtil.getInstance().createHashMap()
        hashMap.putAll(this.getBasicPaymentType().toHashMap())
        if (not jIsNil(this.paymentTransactionInterfaceFactoryInterface)):
            hashMap.put(PaymentGatewayData.PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE.toString(), jClassName(this.paymentTransactionInterfaceFactoryInterface))
        if (not jIsNil(this.paymentProcessorInterfaceFactoryInterface)):
            hashMap.put(PaymentGatewayData.PAYMENTPROCESSORINTERFACEFACTORYINTERFACE.toString(), jClassName(this.paymentProcessorInterfaceFactoryInterface))
        return hashMap

method getBasicPaymentType*(this: PaymentType): BasicPaymentType {.base, discardable.} =
        return this.basicPaymentType

