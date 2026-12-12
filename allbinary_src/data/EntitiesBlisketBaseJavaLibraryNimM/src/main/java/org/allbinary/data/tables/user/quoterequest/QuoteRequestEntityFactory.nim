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
# package org.allbinary.data.tables.user.quoterequest

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/data/tables/user/quoterequest/QuoteRequestEntity as QuoteRequestEntityModule
export QuoteRequestEntityModule

type
    QuoteRequestEntityFactory* = ref object of JObject
        logUtil*: LogUtil

proc newQuoteRequestEntityFactory*(): QuoteRequestEntityFactory
proc initQuoteRequestEntityFactory*(this: QuoteRequestEntityFactory)
proc getInstance*(t: typedesc[QuoteRequestEntityFactory]): QuoteRequestEntityFactory {.discardable.}
method getQuoteRequestEntityInstance*(this: QuoteRequestEntityFactory): QuoteRequestEntity {.base, discardable.}

import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule

var QuoteRequestEntityFactory_instanceValue: QuoteRequestEntityFactory
var QuoteRequestEntityFactory_instanceSet = false
var QuoteRequestEntityFactory_instanceFailed = false
proc instance*(t: typedesc[QuoteRequestEntityFactory]): QuoteRequestEntityFactory =
    if not QuoteRequestEntityFactory_instanceSet:
        QuoteRequestEntityFactory_instanceSet = true
        try:
            QuoteRequestEntityFactory_instanceValue = newQuoteRequestEntityFactory()
        except JException:
            QuoteRequestEntityFactory_instanceFailed = true
            raise
    elif QuoteRequestEntityFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class QuoteRequestEntityFactory")
    QuoteRequestEntityFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsQuoteRequestEntityFactory(this: QuoteRequestEntityFactory) =
    this.logUtil = LogUtil.getInstance()
    discard

proc getInstance*(t: typedesc[QuoteRequestEntityFactory]): QuoteRequestEntityFactory {.discardable.} =
        return QuoteRequestEntityFactory.instance

proc initQuoteRequestEntityFactory*(this: QuoteRequestEntityFactory) =
        this.initFieldsQuoteRequestEntityFactory()
        discard

proc newQuoteRequestEntityFactory*(): QuoteRequestEntityFactory =
    result = jnewNamed(QuoteRequestEntityFactory(), "org.allbinary.data.tables.user.quoterequest.QuoteRequestEntityFactory")
    initQuoteRequestEntityFactory(result)

method getQuoteRequestEntityInstance*(this: QuoteRequestEntityFactory): QuoteRequestEntity {.base, discardable.} =
        try:
            return newQuoteRequestEntity()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR):
                this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e)
            return nil

when defined(jStaticCheck):
    proc jStaticCheckQuoteRequestEntityFactory() {.used.} =
        discard QuoteRequestEntityFactory.getInstance()
        discard QuoteRequestEntityFactory.instance


when defined(jClinits):
    proc jclinitQuoteRequestEntityFactory*() =
        discard QuoteRequestEntityFactory.instance


