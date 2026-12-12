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
# package org.allbinary.data.tables.staticpages

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/data/tables/staticpages/StaticPagesEntity as StaticPagesEntityModule
export StaticPagesEntityModule

type
    StaticPagesEntityFactory* = ref object of JObject
        logUtil*: LogUtil

proc newStaticPagesEntityFactory*(): StaticPagesEntityFactory
proc initStaticPagesEntityFactory*(this: StaticPagesEntityFactory)
proc getInstance*(t: typedesc[StaticPagesEntityFactory]): StaticPagesEntityFactory {.discardable.}
method getStaticPagesEntityInstance*(this: StaticPagesEntityFactory): StaticPagesEntity {.base, discardable.}

import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule

var StaticPagesEntityFactory_instanceValue: StaticPagesEntityFactory
var StaticPagesEntityFactory_instanceSet = false
var StaticPagesEntityFactory_instanceFailed = false
proc instance*(t: typedesc[StaticPagesEntityFactory]): StaticPagesEntityFactory =
    if not StaticPagesEntityFactory_instanceSet:
        StaticPagesEntityFactory_instanceSet = true
        try:
            StaticPagesEntityFactory_instanceValue = newStaticPagesEntityFactory()
        except JException:
            StaticPagesEntityFactory_instanceFailed = true
            raise
    elif StaticPagesEntityFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class StaticPagesEntityFactory")
    StaticPagesEntityFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsStaticPagesEntityFactory(this: StaticPagesEntityFactory) =
    this.logUtil = LogUtil.getInstance()
    discard

proc getInstance*(t: typedesc[StaticPagesEntityFactory]): StaticPagesEntityFactory {.discardable.} =
        return StaticPagesEntityFactory.instance

proc initStaticPagesEntityFactory*(this: StaticPagesEntityFactory) =
        this.initFieldsStaticPagesEntityFactory()
        discard

proc newStaticPagesEntityFactory*(): StaticPagesEntityFactory =
    result = jnewNamed(StaticPagesEntityFactory(), "org.allbinary.data.tables.staticpages.StaticPagesEntityFactory")
    initStaticPagesEntityFactory(result)

method getStaticPagesEntityInstance*(this: StaticPagesEntityFactory): StaticPagesEntity {.base, discardable.} =
        try:
            return newStaticPagesEntity()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR):
                this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e)
            return nil

when defined(jStaticCheck):
    proc jStaticCheckStaticPagesEntityFactory() {.used.} =
        discard StaticPagesEntityFactory.getInstance()
        discard StaticPagesEntityFactory.instance


when defined(jClinits):
    proc jclinitStaticPagesEntityFactory*() =
        discard StaticPagesEntityFactory.instance


