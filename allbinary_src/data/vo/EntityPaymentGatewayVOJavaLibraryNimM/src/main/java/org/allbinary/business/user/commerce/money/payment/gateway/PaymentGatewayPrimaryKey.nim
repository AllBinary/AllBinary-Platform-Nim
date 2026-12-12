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
import java/io/Serializable as SerializableModule
export SerializableModule

type
    PaymentGatewayPrimaryKey* = ref object of Serializable
        storeName*: string
        name*: string

proc newPaymentGatewayPrimaryKey*(storeName: string, gatewayName: string): PaymentGatewayPrimaryKey
proc initPaymentGatewayPrimaryKey*(this: PaymentGatewayPrimaryKey, storeName: string, gatewayName: string)
method getStoreName*(this: PaymentGatewayPrimaryKey): string {.discardable.}
method setStoreName*(this: PaymentGatewayPrimaryKey, storeName: string)
method getName*(this: PaymentGatewayPrimaryKey): string {.discardable.}
method setName*(this: PaymentGatewayPrimaryKey, name: string)
method toString*(this: PaymentGatewayPrimaryKey): string {.discardable.}

import org/allbinary/business/context/modules/storefront/StoreFront as StoreFrontModule
export StoreFrontModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/allbinary/business/user/commerce/money/payment/gateway/PaymentGateway as PaymentGatewayModule
export PaymentGatewayModule


# Java field initializers run after the base initializer
proc initFieldsPaymentGatewayPrimaryKey(this: PaymentGatewayPrimaryKey) =
    this.storeName = ""
    this.name = ""
    discard

proc initPaymentGatewayPrimaryKey*(this: PaymentGatewayPrimaryKey, storeName: string, gatewayName: string) =
        this.initFieldsPaymentGatewayPrimaryKey()
        this.setStoreName(storeName)
        this.setName(gatewayName)

proc newPaymentGatewayPrimaryKey*(storeName: string, gatewayName: string): PaymentGatewayPrimaryKey =
    result = jnewNamed(PaymentGatewayPrimaryKey(), "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayPrimaryKey")
    initPaymentGatewayPrimaryKey(result, storeName, gatewayName)

method getStoreName*(this: PaymentGatewayPrimaryKey): string {.discardable.} =
        return this.storeName

method setStoreName*(this: PaymentGatewayPrimaryKey, storeName: string) =
        this.storeName = storeName

method getName*(this: PaymentGatewayPrimaryKey): string {.discardable.} =
        return this.name

method setName*(this: PaymentGatewayPrimaryKey, name: string) =
        this.name = name

method toString*(this: PaymentGatewayPrimaryKey): string {.discardable.} =
        var stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append("PaymentGatewayPrimaryKey".getName())
        stringBuffer.append("StoreFront".getName())
        stringBuffer.append(" =")
        stringBuffer.append(this.getStoreName())
        stringBuffer.append(CommonSeps.getInstance().SPACE)
        stringBuffer.append("PaymentGateway".getName())
        stringBuffer.append("=")
        stringBuffer.append(this.getName())
        return stringBuffer.toString()

