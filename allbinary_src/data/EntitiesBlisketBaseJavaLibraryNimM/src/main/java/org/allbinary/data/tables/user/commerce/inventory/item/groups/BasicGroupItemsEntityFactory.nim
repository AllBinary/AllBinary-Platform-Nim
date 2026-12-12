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
# package org.allbinary.data.tables.user.commerce.inventory.item.groups

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/data/tables/user/commerce/inventory/item/groups/BasicGroupItemsEntity as BasicGroupItemsEntityModule
export BasicGroupItemsEntityModule

type
    BasicGroupItemsEntityFactory* = ref object of JObject
        logUtil*: LogUtil

proc newBasicGroupItemsEntityFactory*(): BasicGroupItemsEntityFactory
proc initBasicGroupItemsEntityFactory*(this: BasicGroupItemsEntityFactory)
proc getInstance*(t: typedesc[BasicGroupItemsEntityFactory]): BasicGroupItemsEntityFactory {.discardable.}
method getBasicGroupItemsEntityInstance*(this: BasicGroupItemsEntityFactory): BasicGroupItemsEntity {.base, discardable.}

import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule

var BasicGroupItemsEntityFactory_instanceValue: BasicGroupItemsEntityFactory
var BasicGroupItemsEntityFactory_instanceSet = false
var BasicGroupItemsEntityFactory_instanceFailed = false
proc instance*(t: typedesc[BasicGroupItemsEntityFactory]): BasicGroupItemsEntityFactory =
    if not BasicGroupItemsEntityFactory_instanceSet:
        BasicGroupItemsEntityFactory_instanceSet = true
        try:
            BasicGroupItemsEntityFactory_instanceValue = newBasicGroupItemsEntityFactory()
        except JException:
            BasicGroupItemsEntityFactory_instanceFailed = true
            raise
    elif BasicGroupItemsEntityFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BasicGroupItemsEntityFactory")
    BasicGroupItemsEntityFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsBasicGroupItemsEntityFactory(this: BasicGroupItemsEntityFactory) =
    this.logUtil = LogUtil.getInstance()
    discard

proc getInstance*(t: typedesc[BasicGroupItemsEntityFactory]): BasicGroupItemsEntityFactory {.discardable.} =
        return BasicGroupItemsEntityFactory.instance

proc initBasicGroupItemsEntityFactory*(this: BasicGroupItemsEntityFactory) =
        this.initFieldsBasicGroupItemsEntityFactory()
        discard

proc newBasicGroupItemsEntityFactory*(): BasicGroupItemsEntityFactory =
    result = jnewNamed(BasicGroupItemsEntityFactory(), "org.allbinary.data.tables.user.commerce.inventory.item.groups.BasicGroupItemsEntityFactory")
    initBasicGroupItemsEntityFactory(result)

method getBasicGroupItemsEntityInstance*(this: BasicGroupItemsEntityFactory): BasicGroupItemsEntity {.base, discardable.} =
        try:
            return newBasicGroupItemsEntity()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR):
                this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e)
            return nil

when defined(jStaticCheck):
    proc jStaticCheckBasicGroupItemsEntityFactory() {.used.} =
        discard BasicGroupItemsEntityFactory.getInstance()
        discard BasicGroupItemsEntityFactory.instance


when defined(jClinits):
    proc jclinitBasicGroupItemsEntityFactory*() =
        discard BasicGroupItemsEntityFactory.instance


