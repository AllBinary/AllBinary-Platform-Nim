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
# package org.allbinary.data.tables.user.commerce.inventory.item.options

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/data/tables/user/commerce/inventory/item/options/BasicOptionItemsEntity as BasicOptionItemsEntityModule
export BasicOptionItemsEntityModule

type
    BasicOptionItemsEntityFactory* = ref object of JObject
        logUtil*: LogUtil

proc newBasicOptionItemsEntityFactory*(): BasicOptionItemsEntityFactory
proc initBasicOptionItemsEntityFactory*(this: BasicOptionItemsEntityFactory)
proc getInstance*(t: typedesc[BasicOptionItemsEntityFactory]): BasicOptionItemsEntityFactory {.discardable.}
method getBasicOptionItemsEntityInstance*(this: BasicOptionItemsEntityFactory): BasicOptionItemsEntity {.base, discardable.}

import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule

var BasicOptionItemsEntityFactory_instanceValue: BasicOptionItemsEntityFactory
var BasicOptionItemsEntityFactory_instanceSet = false
var BasicOptionItemsEntityFactory_instanceFailed = false
proc instance*(t: typedesc[BasicOptionItemsEntityFactory]): BasicOptionItemsEntityFactory =
    if not BasicOptionItemsEntityFactory_instanceSet:
        BasicOptionItemsEntityFactory_instanceSet = true
        try:
            BasicOptionItemsEntityFactory_instanceValue = newBasicOptionItemsEntityFactory()
        except JException:
            BasicOptionItemsEntityFactory_instanceFailed = true
            raise
    elif BasicOptionItemsEntityFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BasicOptionItemsEntityFactory")
    BasicOptionItemsEntityFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsBasicOptionItemsEntityFactory(this: BasicOptionItemsEntityFactory) =
    this.logUtil = LogUtil.getInstance()
    discard

proc getInstance*(t: typedesc[BasicOptionItemsEntityFactory]): BasicOptionItemsEntityFactory {.discardable.} =
        return BasicOptionItemsEntityFactory.instance

proc initBasicOptionItemsEntityFactory*(this: BasicOptionItemsEntityFactory) =
        this.initFieldsBasicOptionItemsEntityFactory()
        discard

proc newBasicOptionItemsEntityFactory*(): BasicOptionItemsEntityFactory =
    result = jnewNamed(BasicOptionItemsEntityFactory(), "org.allbinary.data.tables.user.commerce.inventory.item.options.BasicOptionItemsEntityFactory")
    initBasicOptionItemsEntityFactory(result)

method getBasicOptionItemsEntityInstance*(this: BasicOptionItemsEntityFactory): BasicOptionItemsEntity {.base, discardable.} =
        try:
            return newBasicOptionItemsEntity()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR):
                this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e)
            return nil

when defined(jStaticCheck):
    proc jStaticCheckBasicOptionItemsEntityFactory() {.used.} =
        discard BasicOptionItemsEntityFactory.getInstance()
        discard BasicOptionItemsEntityFactory.instance


when defined(jClinits):
    proc jclinitBasicOptionItemsEntityFactory*() =
        discard BasicOptionItemsEntityFactory.instance


