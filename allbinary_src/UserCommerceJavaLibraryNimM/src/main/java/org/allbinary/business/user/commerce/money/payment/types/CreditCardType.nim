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

type
    CreditCardType* = ref object of JObject
        name*: string

proc newCreditCardType*(cardType: string): CreditCardType
proc initCreditCardType*(this: CreditCardType, cardType: string)
method toString*(this: CreditCardType): string {.discardable.}

var CreditCardType_MAXLENValue: int32
var CreditCardType_MAXLENSet = false
var CreditCardType_MAXLENFailed = false
proc MAXLEN*(t: typedesc[CreditCardType]): int32 =
    if not CreditCardType_MAXLENSet:
        CreditCardType_MAXLENSet = true
        try:
            CreditCardType_MAXLENValue = 19
        except JException:
            CreditCardType_MAXLENFailed = true
            raise
    elif CreditCardType_MAXLENFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class CreditCardType")
    CreditCardType_MAXLENValue



# Java field initializers run after the base initializer
proc initFieldsCreditCardType(this: CreditCardType) =
    
    discard

proc initCreditCardType*(this: CreditCardType, cardType: string) =
        this.initFieldsCreditCardType()
        this.name = cardType

proc newCreditCardType*(cardType: string): CreditCardType =
    result = jnewNamed(CreditCardType(), "org.allbinary.business.user.commerce.money.payment.types.CreditCardType")
    initCreditCardType(result, cardType)

method toString*(this: CreditCardType): string {.discardable.} =
        return this.name

