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
# package org.allbinary.data.tables.user.commerce.inventory.item.permissions

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/data/tables/user/commerce/inventory/item/permissions/PermissionItemsEntity as PermissionItemsEntityModule
export PermissionItemsEntityModule

type
    PermissionItemsEntityFactory* = ref object of JObject
        logUtil*: LogUtil

proc newPermissionItemsEntityFactory*(): PermissionItemsEntityFactory
proc initPermissionItemsEntityFactory*(this: PermissionItemsEntityFactory)
proc getInstance*(t: typedesc[PermissionItemsEntityFactory]): PermissionItemsEntityFactory {.discardable.}
proc getPermissionItemsEntityInstance*(t: typedesc[PermissionItemsEntityFactory]): PermissionItemsEntity {.discardable.}

import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule

var PermissionItemsEntityFactory_instanceValue: PermissionItemsEntityFactory
var PermissionItemsEntityFactory_instanceSet = false
var PermissionItemsEntityFactory_instanceFailed = false
proc instance*(t: typedesc[PermissionItemsEntityFactory]): PermissionItemsEntityFactory =
    if not PermissionItemsEntityFactory_instanceSet:
        PermissionItemsEntityFactory_instanceSet = true
        try:
            PermissionItemsEntityFactory_instanceValue = newPermissionItemsEntityFactory()
        except JException:
            PermissionItemsEntityFactory_instanceFailed = true
            raise
    elif PermissionItemsEntityFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PermissionItemsEntityFactory")
    PermissionItemsEntityFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsPermissionItemsEntityFactory(this: PermissionItemsEntityFactory) =
    this.logUtil = LogUtil.getInstance()
    discard

proc getInstance*(t: typedesc[PermissionItemsEntityFactory]): PermissionItemsEntityFactory {.discardable.} =
        return PermissionItemsEntityFactory.instance

proc initPermissionItemsEntityFactory*(this: PermissionItemsEntityFactory) =
        this.initFieldsPermissionItemsEntityFactory()
        discard

proc newPermissionItemsEntityFactory*(): PermissionItemsEntityFactory =
    result = jnewNamed(PermissionItemsEntityFactory(), "org.allbinary.data.tables.user.commerce.inventory.item.permissions.PermissionItemsEntityFactory")
    initPermissionItemsEntityFactory(result)

proc getPermissionItemsEntityInstance*(t: typedesc[PermissionItemsEntityFactory]): PermissionItemsEntity {.discardable.} =
        let logUtil: LogUtil = LogUtil.getInstance()
        try:
            return newPermissionItemsEntity()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR):
                logUtil.put(commonStrings.EXCEPTION, "PermissionItemsEntityFactory", commonStrings.GET_INSTANCE, e)
            return nil

when defined(jStaticCheck):
    proc jStaticCheckPermissionItemsEntityFactory() {.used.} =
        discard PermissionItemsEntityFactory.getInstance()
        discard PermissionItemsEntityFactory.getPermissionItemsEntityInstance()
        discard PermissionItemsEntityFactory.instance


when defined(jClinits):
    proc jclinitPermissionItemsEntityFactory*() =
        discard PermissionItemsEntityFactory.instance


