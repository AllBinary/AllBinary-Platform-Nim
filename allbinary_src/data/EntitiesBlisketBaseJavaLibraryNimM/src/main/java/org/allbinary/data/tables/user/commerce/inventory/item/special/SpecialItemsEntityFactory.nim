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
# package org.allbinary.data.tables.user.commerce.inventory.item.special

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/data/tables/user/commerce/inventory/item/special/SpecialItemsEntity as SpecialItemsEntityModule
export SpecialItemsEntityModule

type
    SpecialItemsEntityFactory* = ref object of JObject
        logUtil*: LogUtil

proc newSpecialItemsEntityFactory*(): SpecialItemsEntityFactory
proc initSpecialItemsEntityFactory*(this: SpecialItemsEntityFactory)
proc getInstance*(t: typedesc[SpecialItemsEntityFactory]): SpecialItemsEntityFactory {.discardable.}
method getSpecialItemsEntityInstance*(this: SpecialItemsEntityFactory): SpecialItemsEntity {.base, discardable.}

import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule

var SpecialItemsEntityFactory_instanceValue: SpecialItemsEntityFactory
var SpecialItemsEntityFactory_instanceSet = false
var SpecialItemsEntityFactory_instanceFailed = false
proc instance*(t: typedesc[SpecialItemsEntityFactory]): SpecialItemsEntityFactory =
    if not SpecialItemsEntityFactory_instanceSet:
        SpecialItemsEntityFactory_instanceSet = true
        try:
            SpecialItemsEntityFactory_instanceValue = newSpecialItemsEntityFactory()
        except JException:
            SpecialItemsEntityFactory_instanceFailed = true
            raise
    elif SpecialItemsEntityFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class SpecialItemsEntityFactory")
    SpecialItemsEntityFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsSpecialItemsEntityFactory(this: SpecialItemsEntityFactory) =
    this.logUtil = LogUtil.getInstance()
    discard

proc getInstance*(t: typedesc[SpecialItemsEntityFactory]): SpecialItemsEntityFactory {.discardable.} =
        return SpecialItemsEntityFactory.instance

proc initSpecialItemsEntityFactory*(this: SpecialItemsEntityFactory) =
        this.initFieldsSpecialItemsEntityFactory()
        discard

proc newSpecialItemsEntityFactory*(): SpecialItemsEntityFactory =
    result = jnewNamed(SpecialItemsEntityFactory(), "org.allbinary.data.tables.user.commerce.inventory.item.special.SpecialItemsEntityFactory")
    initSpecialItemsEntityFactory(result)

method getSpecialItemsEntityInstance*(this: SpecialItemsEntityFactory): SpecialItemsEntity {.base, discardable.} =
        try:
            return newSpecialItemsEntity()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR):
                this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e)
            return nil

when defined(jStaticCheck):
    proc jStaticCheckSpecialItemsEntityFactory() {.used.} =
        discard SpecialItemsEntityFactory.getInstance()
        discard SpecialItemsEntityFactory.instance


when defined(jClinits):
    proc jclinitSpecialItemsEntityFactory*() =
        discard SpecialItemsEntityFactory.instance


