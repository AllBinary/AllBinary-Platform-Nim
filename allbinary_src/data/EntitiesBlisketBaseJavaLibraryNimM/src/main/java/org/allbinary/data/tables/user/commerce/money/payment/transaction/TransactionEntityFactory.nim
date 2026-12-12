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
# package org.allbinary.data.tables.user.commerce.money.payment.transaction

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/data/tables/user/commerce/money/payment/transaction/TransactionEntity as TransactionEntityModule
export TransactionEntityModule

type
    TransactionEntityFactory* = ref object of JObject
        logUtil*: LogUtil

proc newTransactionEntityFactory*(): TransactionEntityFactory
proc initTransactionEntityFactory*(this: TransactionEntityFactory)
proc getInstance*(t: typedesc[TransactionEntityFactory]): TransactionEntityFactory {.discardable.}
method getTransactionEntityInstance*(this: TransactionEntityFactory): TransactionEntity {.base, discardable.}

import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule

var TransactionEntityFactory_instanceValue: TransactionEntityFactory
var TransactionEntityFactory_instanceSet = false
var TransactionEntityFactory_instanceFailed = false
proc instance*(t: typedesc[TransactionEntityFactory]): TransactionEntityFactory =
    if not TransactionEntityFactory_instanceSet:
        TransactionEntityFactory_instanceSet = true
        try:
            TransactionEntityFactory_instanceValue = newTransactionEntityFactory()
        except JException:
            TransactionEntityFactory_instanceFailed = true
            raise
    elif TransactionEntityFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class TransactionEntityFactory")
    TransactionEntityFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsTransactionEntityFactory(this: TransactionEntityFactory) =
    this.logUtil = LogUtil.getInstance()
    discard

proc getInstance*(t: typedesc[TransactionEntityFactory]): TransactionEntityFactory {.discardable.} =
        return TransactionEntityFactory.instance

proc initTransactionEntityFactory*(this: TransactionEntityFactory) =
        this.initFieldsTransactionEntityFactory()
        discard

proc newTransactionEntityFactory*(): TransactionEntityFactory =
    result = jnewNamed(TransactionEntityFactory(), "org.allbinary.data.tables.user.commerce.money.payment.transaction.TransactionEntityFactory")
    initTransactionEntityFactory(result)

method getTransactionEntityInstance*(this: TransactionEntityFactory): TransactionEntity {.base, discardable.} =
        try:
            return newTransactionEntity()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR):
                this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e)
            return nil

when defined(jStaticCheck):
    proc jStaticCheckTransactionEntityFactory() {.used.} =
        discard TransactionEntityFactory.getInstance()
        discard TransactionEntityFactory.instance


when defined(jClinits):
    proc jclinitTransactionEntityFactory*() =
        discard TransactionEntityFactory.instance


