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
# package org.allbinary.business.context.modules.storefronts

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/business/init/InitSql as InitSqlModule
export InitSqlModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/business/context/modules/storefronts/BasicStoreFrontInterface as BasicStoreFrontInterfaceModule
export BasicStoreFrontInterfaceModule

type
    BasicStoreFrontsEntity* = ref object of InitSql
        logUtil*: LogUtil
        tableNameOfBasicStoreFrontsEntity*: string

proc newBasicStoreFrontsEntity*(): BasicStoreFrontsEntity
proc initBasicStoreFrontsEntity*(this: BasicStoreFrontsEntity)
method getStoreFrontInterface*(this: BasicStoreFrontsEntity, name: string): BasicStoreFrontInterface {.base, discardable.}

import org/allbinary/business/context/modules/storefront/StoreFrontData as StoreFrontDataModule
export StoreFrontDataModule
import org/allbinary/business/init/db/UserDbInitInfo as UserDbInitInfoModule
export UserDbInitInfoModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/business/context/modules/storefronts/BasicStoreFront as BasicStoreFrontModule
export BasicStoreFrontModule


# Java field initializers run after the base initializer
proc initFieldsBasicStoreFrontsEntity(this: BasicStoreFrontsEntity) =
    this.logUtil = LogUtil.getInstance()
    this.tableNameOfBasicStoreFrontsEntity = "storefronts"
    discard

proc initBasicStoreFrontsEntity*(this: BasicStoreFrontsEntity) =
        initInitSql(this, newUserDbInitInfo())
        this.initFieldsBasicStoreFrontsEntity()
        this.setTable(this.tableNameOfBasicStoreFrontsEntity)

proc newBasicStoreFrontsEntity*(): BasicStoreFrontsEntity =
    result = jnewNamed(BasicStoreFrontsEntity(), "org.allbinary.business.context.modules.storefronts.BasicStoreFrontsEntity")
    initBasicStoreFrontsEntity(result)

method getStoreFrontInterface*(this: BasicStoreFrontsEntity, name: string): BasicStoreFrontInterface {.base, discardable.} =
        var keysAndValues: HashMap = StdUtil.getInstance().createHashMap()
        keysAndValues.put(StoreFrontData.getInstance().NAME, name)
        var storeHashMap: HashMap = procCall(InitSql(this).getRow(keysAndValues))
        if (jIsNil(storeHashMap)):
            raise newJException("Exception", jstr("No Such Store: ") & jstr(name))
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().FACTORYERROR):
            this.logUtil.putF(jstr("StoreFront: ") & jstr(storeHashMap.toString()), this, "getStore()")
        return BasicStoreFrontInterface(JObject(newBasicStoreFront(storeHashMap)))

when declared(newBasicStoreFrontsEntityHook0):
    newBasicStoreFrontsEntityHook0 = proc (): InitSql = newBasicStoreFrontsEntity()

