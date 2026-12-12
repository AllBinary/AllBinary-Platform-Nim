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
    PaymentGatewayMapping* = ref object of TableMappingInterface
        paymentGatewayInterface*: PaymentGatewayInterface

proc newPaymentGatewayMapping*(paymentGatewayInterface: PaymentGatewayInterface): PaymentGatewayMapping
proc initPaymentGatewayMapping*(this: PaymentGatewayMapping, paymentGatewayInterface: PaymentGatewayInterface)
method toHashMap*(this: PaymentGatewayMapping): HashMap {.discardable.}
method toVector*(this: PaymentGatewayMapping): BasicArrayList {.discardable.}
method getKey*(this: PaymentGatewayMapping): JObject {.discardable.}



# Java field initializers run after the base initializer
proc initFieldsPaymentGatewayMapping(this: PaymentGatewayMapping) =
    
    discard

proc initPaymentGatewayMapping*(this: PaymentGatewayMapping, paymentGatewayInterface: PaymentGatewayInterface) =
        this.initFieldsPaymentGatewayMapping()
        this.paymentGatewayInterface = paymentGatewayInterface

proc newPaymentGatewayMapping*(paymentGatewayInterface: PaymentGatewayInterface): PaymentGatewayMapping =
    result = jnewNamed(PaymentGatewayMapping(), "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayMapping")
    initPaymentGatewayMapping(result, paymentGatewayInterface)

method toHashMap*(this: PaymentGatewayMapping): HashMap {.discardable.} =
        return this.paymentGatewayInterface.toHashMap(false)

method toVector*(this: PaymentGatewayMapping): BasicArrayList {.discardable.} =
        return this.paymentGatewayInterface.toVector(false)

method getKey*(this: PaymentGatewayMapping): JObject {.discardable.} =
        return JObject(JObject(this.paymentGatewayInterface.getKey()))

