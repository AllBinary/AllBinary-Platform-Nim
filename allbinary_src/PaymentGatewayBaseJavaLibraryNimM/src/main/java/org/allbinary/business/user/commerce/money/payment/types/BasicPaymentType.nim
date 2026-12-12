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
import org/allbinary/business/user/commerce/money/payment/gateway/PaymentGatewayInterfaceFactoryInterface as PaymentGatewayInterfaceFactoryInterfaceModule
export PaymentGatewayInterfaceFactoryInterfaceModule
import org/allbinary/business/user/commerce/money/payment/gateway/modules/gateway/PaymentGatewayDomNodeFactoryInterface as PaymentGatewayDomNodeFactoryInterfaceModule
export PaymentGatewayDomNodeFactoryInterfaceModule

type
    BasicPaymentType* = ref object of JObject
        name*: string
        value*: string
        paymentGatewayInterfaceFactoryInterface*: PaymentGatewayInterfaceFactoryInterface
        paymentGatewayDomNodeFactoryInterface*: PaymentGatewayDomNodeFactoryInterface

proc newBasicPaymentType*(paymentMethod: string): BasicPaymentType
proc newBasicPaymentType*(paymentMethod: string, paymentGatewayInterfaceFactoryInterface: PaymentGatewayInterfaceFactoryInterface, paymentGatewayDomNodeFactoryInterface: PaymentGatewayDomNodeFactoryInterface): BasicPaymentType
proc initBasicPaymentType*(this: BasicPaymentType, paymentMethod: string)
proc initBasicPaymentType*(this: BasicPaymentType, paymentMethod: string, paymentGatewayInterfaceFactoryInterface: PaymentGatewayInterfaceFactoryInterface, paymentGatewayDomNodeFactoryInterface: PaymentGatewayDomNodeFactoryInterface)
method init*(this: BasicPaymentType, paymentMethod: string) {.base.}
method getName*(this: BasicPaymentType): string {.base, discardable.}
method getValue*(this: BasicPaymentType): string {.base, discardable.}
method getPaymentGatewayInterfaceFactoryInterface*(this: BasicPaymentType): PaymentGatewayInterfaceFactoryInterface {.base, discardable.}
method getPaymentGatewayDomNodeFactoryInterface*(this: BasicPaymentType): PaymentGatewayDomNodeFactoryInterface {.base, discardable.}
method getKey*(this: BasicPaymentType): JObject {.base, discardable.}
method toVector*(this: BasicPaymentType): BasicArrayList {.base, discardable.}
method toHashMap*(this: BasicPaymentType): HashMap {.base, discardable.}
method toString*(this: BasicPaymentType): string {.discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/business/user/commerce/money/payment/gateway/PaymentGatewayData as PaymentGatewayDataModule
export PaymentGatewayDataModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/io/path/AbPathData as AbPathDataModule
export AbPathDataModule
import org/allbinary/logic/string/regex/replace/Replace as ReplaceModule
export ReplaceModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/allbinary/business/user/commerce/money/payment/types/BasicPaymentTypeUtil as BasicPaymentTypeUtilModule
export BasicPaymentTypeUtilModule


# Java field initializers run after the base initializer
proc initFieldsBasicPaymentType(this: BasicPaymentType) =
    this.name = ""
    this.value = ""
    
    
    discard

proc initBasicPaymentType*(this: BasicPaymentType, paymentMethod: string) =
        this.initFieldsBasicPaymentType()
        this.init(paymentMethod)

proc newBasicPaymentType*(paymentMethod: string): BasicPaymentType =
    result = jnewNamed(BasicPaymentType(), "org.allbinary.business.user.commerce.money.payment.types.BasicPaymentType")
    initBasicPaymentType(result, paymentMethod)

proc initBasicPaymentType*(this: BasicPaymentType, paymentMethod: string, paymentGatewayInterfaceFactoryInterface: PaymentGatewayInterfaceFactoryInterface, paymentGatewayDomNodeFactoryInterface: PaymentGatewayDomNodeFactoryInterface) =
        this.initFieldsBasicPaymentType()
        this.init(paymentMethod)
        this.paymentGatewayInterfaceFactoryInterface = paymentGatewayInterfaceFactoryInterface
        this.paymentGatewayDomNodeFactoryInterface = paymentGatewayDomNodeFactoryInterface

proc newBasicPaymentType*(paymentMethod: string, paymentGatewayInterfaceFactoryInterface: PaymentGatewayInterfaceFactoryInterface, paymentGatewayDomNodeFactoryInterface: PaymentGatewayDomNodeFactoryInterface): BasicPaymentType =
    result = jnewNamed(BasicPaymentType(), "org.allbinary.business.user.commerce.money.payment.types.BasicPaymentType")
    initBasicPaymentType(result, paymentMethod, paymentGatewayInterfaceFactoryInterface, paymentGatewayDomNodeFactoryInterface)

method init*(this: BasicPaymentType, paymentMethod: string) {.base.} =
        var hashMap: HashMap = StdUtil.getInstance().createHashMap()
        let UNDERSCORE: string = "_"
        hashMap.put(CommonSeps.getInstance().SPACE, UNDERSCORE)
        hashMap.put(AbPathData.getInstance().EXTENSION_SEP, UNDERSCORE)
        hashMap.put("-", UNDERSCORE)
        var replace: Replace = newReplace(hashMap)
        this.name = replace.all(paymentMethod)
        this.value = paymentMethod
        BasicPaymentTypeUtil.getInstance().add(this)

method getName*(this: BasicPaymentType): string {.base, discardable.} =
        return this.name

method getValue*(this: BasicPaymentType): string {.base, discardable.} =
        return this.value

method getPaymentGatewayInterfaceFactoryInterface*(this: BasicPaymentType): PaymentGatewayInterfaceFactoryInterface {.base, discardable.} =
        if (jIsNil(this.paymentGatewayInterfaceFactoryInterface)):
            raise newJException("Exception", "PaymentGatewayInterfaceFactoryInterface is Null")
        return this.paymentGatewayInterfaceFactoryInterface

method getPaymentGatewayDomNodeFactoryInterface*(this: BasicPaymentType): PaymentGatewayDomNodeFactoryInterface {.base, discardable.} =
        if (jIsNil(this.paymentGatewayDomNodeFactoryInterface)):
            raise newJException("Exception", "PaymentGatewayDomNodeFactoryInterface is Null")
        return this.paymentGatewayDomNodeFactoryInterface

method getKey*(this: BasicPaymentType): JObject {.base, discardable.} =
        return this.getName()

method toVector*(this: BasicPaymentType): BasicArrayList {.base, discardable.} =
        var vector: BasicArrayList = newBasicArrayListD()
        vector.add(this.name)
        vector.add(this.value)
        return vector

method toHashMap*(this: BasicPaymentType): HashMap {.base, discardable.} =
        var hashMap: HashMap = StdUtil.getInstance().createHashMap()
        hashMap.put(PaymentGatewayData.NAME.toString(), this.name)
        hashMap.put(PaymentGatewayData.VALUE.toString(), this.value)
        return hashMap

method toString*(this: BasicPaymentType): string {.discardable.} =
        return this.name

