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
# package org.allbinary.data.tables.user.commerce.inventory.item.customs

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/data/tables/user/commerce/inventory/item/customs/CustomItemsEntity as CustomItemsEntityModule
export CustomItemsEntityModule

type
    CustomItemsEntityFactory* = ref object of JObject
        logUtil*: LogUtil

proc newCustomItemsEntityFactory*(): CustomItemsEntityFactory
proc initCustomItemsEntityFactory*(this: CustomItemsEntityFactory)
proc getInstance*(t: typedesc[CustomItemsEntityFactory]): CustomItemsEntityFactory {.discardable.}
method getCustomItemsEntityInstance*(this: CustomItemsEntityFactory): CustomItemsEntity {.base, discardable.}

import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule

var CustomItemsEntityFactory_instanceValue: CustomItemsEntityFactory
var CustomItemsEntityFactory_instanceSet = false
var CustomItemsEntityFactory_instanceFailed = false
proc instance*(t: typedesc[CustomItemsEntityFactory]): CustomItemsEntityFactory =
    if not CustomItemsEntityFactory_instanceSet:
        CustomItemsEntityFactory_instanceSet = true
        try:
            CustomItemsEntityFactory_instanceValue = newCustomItemsEntityFactory()
        except JException:
            CustomItemsEntityFactory_instanceFailed = true
            raise
    elif CustomItemsEntityFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class CustomItemsEntityFactory")
    CustomItemsEntityFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsCustomItemsEntityFactory(this: CustomItemsEntityFactory) =
    this.logUtil = LogUtil.getInstance()
    discard

proc getInstance*(t: typedesc[CustomItemsEntityFactory]): CustomItemsEntityFactory {.discardable.} =
        return CustomItemsEntityFactory.instance

proc initCustomItemsEntityFactory*(this: CustomItemsEntityFactory) =
        this.initFieldsCustomItemsEntityFactory()
        discard

proc newCustomItemsEntityFactory*(): CustomItemsEntityFactory =
    result = jnewNamed(CustomItemsEntityFactory(), "org.allbinary.data.tables.user.commerce.inventory.item.customs.CustomItemsEntityFactory")
    initCustomItemsEntityFactory(result)

method getCustomItemsEntityInstance*(this: CustomItemsEntityFactory): CustomItemsEntity {.base, discardable.} =
        try:
            return newCustomItemsEntity()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR):
                this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e)
            return nil

when defined(jStaticCheck):
    proc jStaticCheckCustomItemsEntityFactory() {.used.} =
        discard CustomItemsEntityFactory.getInstance()
        discard CustomItemsEntityFactory.instance


when defined(jClinits):
    proc jclinitCustomItemsEntityFactory*() =
        discard CustomItemsEntityFactory.instance


