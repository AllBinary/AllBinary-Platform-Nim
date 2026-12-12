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
# package org.allbinary.data.tables.user.commerce.inventory.item

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/data/tables/user/commerce/inventory/item/InventoryEntity as InventoryEntityModule
export InventoryEntityModule

type
    InventoryEntityFactory* = ref object of JObject
        logUtil*: LogUtil

proc newInventoryEntityFactory*(): InventoryEntityFactory
proc initInventoryEntityFactory*(this: InventoryEntityFactory)
proc getInstance*(t: typedesc[InventoryEntityFactory]): InventoryEntityFactory {.discardable.}
method getInventoryEntityInstance*(this: InventoryEntityFactory): InventoryEntity {.base, discardable.}

import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule

var InventoryEntityFactory_instanceValue: InventoryEntityFactory
var InventoryEntityFactory_instanceSet = false
var InventoryEntityFactory_instanceFailed = false
proc instance*(t: typedesc[InventoryEntityFactory]): InventoryEntityFactory =
    if not InventoryEntityFactory_instanceSet:
        InventoryEntityFactory_instanceSet = true
        try:
            InventoryEntityFactory_instanceValue = newInventoryEntityFactory()
        except JException:
            InventoryEntityFactory_instanceFailed = true
            raise
    elif InventoryEntityFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class InventoryEntityFactory")
    InventoryEntityFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsInventoryEntityFactory(this: InventoryEntityFactory) =
    this.logUtil = LogUtil.getInstance()
    discard

proc getInstance*(t: typedesc[InventoryEntityFactory]): InventoryEntityFactory {.discardable.} =
        return InventoryEntityFactory.instance

proc initInventoryEntityFactory*(this: InventoryEntityFactory) =
        this.initFieldsInventoryEntityFactory()
        discard

proc newInventoryEntityFactory*(): InventoryEntityFactory =
    result = jnewNamed(InventoryEntityFactory(), "org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityFactory")
    initInventoryEntityFactory(result)

method getInventoryEntityInstance*(this: InventoryEntityFactory): InventoryEntity {.base, discardable.} =
        try:
            return newInventoryEntity()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR):
                this.logUtil.put(commonStrings.EXCEPTION, this, "getInventoryEntityInstance()", e)
            return nil

when defined(jStaticCheck):
    proc jStaticCheckInventoryEntityFactory() {.used.} =
        discard InventoryEntityFactory.getInstance()
        discard InventoryEntityFactory.instance


when defined(jClinits):
    proc jclinitInventoryEntityFactory*() =
        discard InventoryEntityFactory.instance


