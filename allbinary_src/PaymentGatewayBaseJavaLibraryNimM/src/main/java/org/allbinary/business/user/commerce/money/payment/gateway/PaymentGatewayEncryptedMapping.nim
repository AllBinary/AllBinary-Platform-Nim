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
# package org.allbinary.business.user.commerce.money.payment.gateway

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/data/tables/TableMappingInterface as TableMappingInterfaceModule
export TableMappingInterfaceModule
import org/allbinary/business/user/commerce/money/payment/gateway/PaymentGatewayInterface as PaymentGatewayInterfaceModule
export PaymentGatewayInterfaceModule

type
    PaymentGatewayEncryptedMapping* = ref object of TableMappingInterface
        paymentGatewayInterface*: PaymentGatewayInterface

proc newPaymentGatewayEncryptedMapping*(paymentGatewayInterface: PaymentGatewayInterface): PaymentGatewayEncryptedMapping
proc initPaymentGatewayEncryptedMapping*(this: PaymentGatewayEncryptedMapping, paymentGatewayInterface: PaymentGatewayInterface)
method toHashMap*(this: PaymentGatewayEncryptedMapping): HashMap {.discardable.}
method toVector*(this: PaymentGatewayEncryptedMapping): BasicArrayList {.discardable.}
method getKey*(this: PaymentGatewayEncryptedMapping): JObject {.discardable.}



# Java field initializers run after the base initializer
proc initFieldsPaymentGatewayEncryptedMapping(this: PaymentGatewayEncryptedMapping) =
    
    discard

proc initPaymentGatewayEncryptedMapping*(this: PaymentGatewayEncryptedMapping, paymentGatewayInterface: PaymentGatewayInterface) =
        this.initFieldsPaymentGatewayEncryptedMapping()
        this.paymentGatewayInterface = paymentGatewayInterface

proc newPaymentGatewayEncryptedMapping*(paymentGatewayInterface: PaymentGatewayInterface): PaymentGatewayEncryptedMapping =
    result = jnewNamed(PaymentGatewayEncryptedMapping(), "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayEncryptedMapping")
    initPaymentGatewayEncryptedMapping(result, paymentGatewayInterface)

method toHashMap*(this: PaymentGatewayEncryptedMapping): HashMap {.discardable.} =
        return this.paymentGatewayInterface.toHashMap(true)

method toVector*(this: PaymentGatewayEncryptedMapping): BasicArrayList {.discardable.} =
        return this.paymentGatewayInterface.toVector(true)

method getKey*(this: PaymentGatewayEncryptedMapping): JObject {.discardable.} =
        return JObject(JObject(this.paymentGatewayInterface.getKey()))

