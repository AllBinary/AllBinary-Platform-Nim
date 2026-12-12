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
import org/allbinary/business/user/commerce/money/payment/types/CreditCardType as CreditCardTypeModule
export CreditCardTypeModule

type
    CreditCardTypeFactory* = ref object of JObject
        VISA*: CreditCardType
        MASTERCARD*: CreditCardType
        DISCOVER*: CreditCardType
        AMERICANEXPRESS*: CreditCardType

proc newCreditCardTypeFactory*(): CreditCardTypeFactory
proc getInstance*(t: typedesc[CreditCardTypeFactory]): CreditCardTypeFactory {.discardable.}


var CreditCardTypeFactory_instanceValue: CreditCardTypeFactory
var CreditCardTypeFactory_instanceSet = false
var CreditCardTypeFactory_instanceFailed = false
proc instance*(t: typedesc[CreditCardTypeFactory]): CreditCardTypeFactory =
    if not CreditCardTypeFactory_instanceSet:
        CreditCardTypeFactory_instanceSet = true
        try:
            CreditCardTypeFactory_instanceValue = newCreditCardTypeFactory()
        except JException:
            CreditCardTypeFactory_instanceFailed = true
            raise
    elif CreditCardTypeFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class CreditCardTypeFactory")
    CreditCardTypeFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsCreditCardTypeFactory(this: CreditCardTypeFactory) =
    this.VISA = newCreditCardType("Visa")
    this.MASTERCARD = newCreditCardType("MasterCard")
    this.DISCOVER = newCreditCardType("Discover")
    this.AMERICANEXPRESS = newCreditCardType("AMX")
    discard

proc initCreditCardTypeFactory*(this: CreditCardTypeFactory) =
    this.initFieldsCreditCardTypeFactory()

proc newCreditCardTypeFactory*(): CreditCardTypeFactory =
    result = jnewNamed(CreditCardTypeFactory(), "org.allbinary.business.user.commerce.money.payment.types.CreditCardTypeFactory")
    initCreditCardTypeFactory(result)

proc getInstance*(t: typedesc[CreditCardTypeFactory]): CreditCardTypeFactory {.discardable.} =
        return CreditCardTypeFactory.instance

when defined(jStaticCheck):
    proc jStaticCheckCreditCardTypeFactory() {.used.} =
        discard CreditCardTypeFactory.getInstance()
        discard CreditCardTypeFactory.instance


when defined(jClinits):
    proc jclinitCreditCardTypeFactory*() =
        discard CreditCardTypeFactory.instance


