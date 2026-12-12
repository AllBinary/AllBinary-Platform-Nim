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
import org/allbinary/business/user/commerce/money/payment/types/TenderType as TenderTypeModule
export TenderTypeModule

type
    TenderTypeFactory* = ref object of JObject
        CREDITCARD*: TenderType
        CHECK*: TenderType
        ACH*: TenderType

proc newTenderTypeFactory*(): TenderTypeFactory
proc getInstance*(t: typedesc[TenderTypeFactory]): TenderTypeFactory {.discardable.}


var TenderTypeFactory_instanceValue: TenderTypeFactory
var TenderTypeFactory_instanceSet = false
var TenderTypeFactory_instanceFailed = false
proc instance*(t: typedesc[TenderTypeFactory]): TenderTypeFactory =
    if not TenderTypeFactory_instanceSet:
        TenderTypeFactory_instanceSet = true
        try:
            TenderTypeFactory_instanceValue = newTenderTypeFactory()
        except JException:
            TenderTypeFactory_instanceFailed = true
            raise
    elif TenderTypeFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class TenderTypeFactory")
    TenderTypeFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsTenderTypeFactory(this: TenderTypeFactory) =
    this.CREDITCARD = newTenderType("Credit Card")
    this.CHECK = newTenderType("Check")
    this.ACH = newTenderType("Ach")
    discard

proc initTenderTypeFactory*(this: TenderTypeFactory) =
    this.initFieldsTenderTypeFactory()

proc newTenderTypeFactory*(): TenderTypeFactory =
    result = jnewNamed(TenderTypeFactory(), "org.allbinary.business.user.commerce.money.payment.types.TenderTypeFactory")
    initTenderTypeFactory(result)

proc getInstance*(t: typedesc[TenderTypeFactory]): TenderTypeFactory {.discardable.} =
        return TenderTypeFactory.instance

when defined(jStaticCheck):
    proc jStaticCheckTenderTypeFactory() {.used.} =
        discard TenderTypeFactory.getInstance()
        discard TenderTypeFactory.instance


when defined(jClinits):
    proc jclinitTenderTypeFactory*() =
        discard TenderTypeFactory.instance


