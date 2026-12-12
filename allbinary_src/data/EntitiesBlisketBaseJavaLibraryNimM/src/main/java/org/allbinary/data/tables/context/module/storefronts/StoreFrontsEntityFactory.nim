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
# package org.allbinary.data.tables.context.module.storefronts

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/data/tables/context/module/storefronts/StoreFrontsEntity as StoreFrontsEntityModule
export StoreFrontsEntityModule

type
    StoreFrontsEntityFactory* = ref object of JObject
        logUtil*: LogUtil

proc newStoreFrontsEntityFactory*(): StoreFrontsEntityFactory
proc initStoreFrontsEntityFactory*(this: StoreFrontsEntityFactory)
proc getInstance*(t: typedesc[StoreFrontsEntityFactory]): StoreFrontsEntityFactory {.discardable.}
method getStoreFrontsEntityInstance*(this: StoreFrontsEntityFactory): StoreFrontsEntity {.base, discardable.}

import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule

var StoreFrontsEntityFactory_instanceValue: StoreFrontsEntityFactory
var StoreFrontsEntityFactory_instanceSet = false
var StoreFrontsEntityFactory_instanceFailed = false
proc instance*(t: typedesc[StoreFrontsEntityFactory]): StoreFrontsEntityFactory =
    if not StoreFrontsEntityFactory_instanceSet:
        StoreFrontsEntityFactory_instanceSet = true
        try:
            StoreFrontsEntityFactory_instanceValue = newStoreFrontsEntityFactory()
        except JException:
            StoreFrontsEntityFactory_instanceFailed = true
            raise
    elif StoreFrontsEntityFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class StoreFrontsEntityFactory")
    StoreFrontsEntityFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsStoreFrontsEntityFactory(this: StoreFrontsEntityFactory) =
    this.logUtil = LogUtil.getInstance()
    discard

proc getInstance*(t: typedesc[StoreFrontsEntityFactory]): StoreFrontsEntityFactory {.discardable.} =
        return StoreFrontsEntityFactory.instance

proc initStoreFrontsEntityFactory*(this: StoreFrontsEntityFactory) =
        this.initFieldsStoreFrontsEntityFactory()
        discard

proc newStoreFrontsEntityFactory*(): StoreFrontsEntityFactory =
    result = jnewNamed(StoreFrontsEntityFactory(), "org.allbinary.data.tables.context.module.storefronts.StoreFrontsEntityFactory")
    initStoreFrontsEntityFactory(result)

method getStoreFrontsEntityInstance*(this: StoreFrontsEntityFactory): StoreFrontsEntity {.base, discardable.} =
        try:
            return newStoreFrontsEntity()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR):
                this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e)
            return nil

when defined(jStaticCheck):
    proc jStaticCheckStoreFrontsEntityFactory() {.used.} =
        discard StoreFrontsEntityFactory.getInstance()
        discard StoreFrontsEntityFactory.instance


when defined(jClinits):
    proc jclinitStoreFrontsEntityFactory*() =
        discard StoreFrontsEntityFactory.instance


