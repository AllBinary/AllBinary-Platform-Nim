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
import org/allbinary/data/tables/user/commerce/money/payment/transaction/TransactionResultEntity as TransactionResultEntityModule
export TransactionResultEntityModule

type
    TransactionResultEntityFactory* = ref object of JObject
        logUtil*: LogUtil

proc newTransactionResultEntityFactory*(): TransactionResultEntityFactory
proc initTransactionResultEntityFactory*(this: TransactionResultEntityFactory)
proc getInstance*(t: typedesc[TransactionResultEntityFactory]): TransactionResultEntityFactory {.discardable.}
method getTransactionResultEntityInstance*(this: TransactionResultEntityFactory): TransactionResultEntity {.base, discardable.}

import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule

var TransactionResultEntityFactory_instanceValue: TransactionResultEntityFactory
var TransactionResultEntityFactory_instanceSet = false
var TransactionResultEntityFactory_instanceFailed = false
proc instance*(t: typedesc[TransactionResultEntityFactory]): TransactionResultEntityFactory =
    if not TransactionResultEntityFactory_instanceSet:
        TransactionResultEntityFactory_instanceSet = true
        try:
            TransactionResultEntityFactory_instanceValue = newTransactionResultEntityFactory()
        except JException:
            TransactionResultEntityFactory_instanceFailed = true
            raise
    elif TransactionResultEntityFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class TransactionResultEntityFactory")
    TransactionResultEntityFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsTransactionResultEntityFactory(this: TransactionResultEntityFactory) =
    this.logUtil = LogUtil.getInstance()
    discard

proc getInstance*(t: typedesc[TransactionResultEntityFactory]): TransactionResultEntityFactory {.discardable.} =
        return TransactionResultEntityFactory.instance

proc initTransactionResultEntityFactory*(this: TransactionResultEntityFactory) =
        this.initFieldsTransactionResultEntityFactory()
        discard

proc newTransactionResultEntityFactory*(): TransactionResultEntityFactory =
    result = jnewNamed(TransactionResultEntityFactory(), "org.allbinary.data.tables.user.commerce.money.payment.transaction.TransactionResultEntityFactory")
    initTransactionResultEntityFactory(result)

method getTransactionResultEntityInstance*(this: TransactionResultEntityFactory): TransactionResultEntity {.base, discardable.} =
        try:
            return newTransactionResultEntity()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR):
                this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e)
            return nil

when defined(jStaticCheck):
    proc jStaticCheckTransactionResultEntityFactory() {.used.} =
        discard TransactionResultEntityFactory.getInstance()
        discard TransactionResultEntityFactory.instance


when defined(jClinits):
    proc jclinitTransactionResultEntityFactory*() =
        discard TransactionResultEntityFactory.instance


