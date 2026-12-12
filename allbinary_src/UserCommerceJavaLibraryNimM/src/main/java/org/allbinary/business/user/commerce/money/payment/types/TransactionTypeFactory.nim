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
import org/allbinary/business/user/commerce/money/payment/types/TransactionType as TransactionTypeModule
export TransactionTypeModule

type
    TransactionTypeFactory* = ref object of JObject
        SALE*: TransactionType
        CREDIT*: TransactionType
        AUTHORIZATION*: TransactionType
        DELAYEDCAPTURE*: TransactionType
        VOID*: TransactionType
        INQUIRY*: TransactionType

proc newTransactionTypeFactory*(): TransactionTypeFactory
proc getInstance*(t: typedesc[TransactionTypeFactory]): TransactionTypeFactory {.discardable.}


var TransactionTypeFactory_instanceValue: TransactionTypeFactory
var TransactionTypeFactory_instanceSet = false
var TransactionTypeFactory_instanceFailed = false
proc instance*(t: typedesc[TransactionTypeFactory]): TransactionTypeFactory =
    if not TransactionTypeFactory_instanceSet:
        TransactionTypeFactory_instanceSet = true
        try:
            TransactionTypeFactory_instanceValue = newTransactionTypeFactory()
        except JException:
            TransactionTypeFactory_instanceFailed = true
            raise
    elif TransactionTypeFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class TransactionTypeFactory")
    TransactionTypeFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsTransactionTypeFactory(this: TransactionTypeFactory) =
    this.SALE = newTransactionType("Sale")
    this.CREDIT = newTransactionType("Credit")
    this.AUTHORIZATION = newTransactionType("Authorization")
    this.DELAYEDCAPTURE = newTransactionType("Delayed Capture")
    this.VOID = newTransactionType("Void")
    this.INQUIRY = newTransactionType("Inquiry")
    discard

proc initTransactionTypeFactory*(this: TransactionTypeFactory) =
    this.initFieldsTransactionTypeFactory()

proc newTransactionTypeFactory*(): TransactionTypeFactory =
    result = jnewNamed(TransactionTypeFactory(), "org.allbinary.business.user.commerce.money.payment.types.TransactionTypeFactory")
    initTransactionTypeFactory(result)

proc getInstance*(t: typedesc[TransactionTypeFactory]): TransactionTypeFactory {.discardable.} =
        return TransactionTypeFactory.instance

when defined(jStaticCheck):
    proc jStaticCheckTransactionTypeFactory() {.used.} =
        discard TransactionTypeFactory.getInstance()
        discard TransactionTypeFactory.instance


when defined(jClinits):
    proc jclinitTransactionTypeFactory*() =
        discard TransactionTypeFactory.instance


