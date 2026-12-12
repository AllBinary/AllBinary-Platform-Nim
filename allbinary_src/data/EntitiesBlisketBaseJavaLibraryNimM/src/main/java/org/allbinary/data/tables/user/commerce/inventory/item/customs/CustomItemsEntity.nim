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
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/user/commerce/inventory/item/BasicItemData as BasicItemDataModule
export BasicItemDataModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/communication/sql/AbSqlBean as AbSqlBeanModule
export AbSqlBeanModule
import org/allbinary/data/tables/user/commerce/inventory/item/customs/CustomItemsEntityInterface as CustomItemsEntityInterfaceModule
export CustomItemsEntityInterfaceModule

type
    CustomItemsEntity* = ref object of AbSqlBean
        logUtilOfCustomItemsEntity*: LogUtil
        basicItemData*: BasicItemData
        tableNameOfCustomItemsEntity*: string

converter jAsCustomItemsEntityInterface*(value: CustomItemsEntity): CustomItemsEntityInterface = cast[CustomItemsEntityInterface](value)
converter jAsBasicDataTableInterface*(value: CustomItemsEntity): BasicDataTableInterface = cast[BasicDataTableInterface](value)
proc newCustomItemsEntity*(): CustomItemsEntity
proc initCustomItemsEntity*(this: CustomItemsEntity)
method insert*(this: CustomItemsEntity, values: BasicArrayList)
method delete*(this: CustomItemsEntity, value: string) {.base.}
method createTableStatement*(this: CustomItemsEntity): string {.base, discardable.}
method createTable*(this: CustomItemsEntity): string {.base, discardable.}
method update*(this: CustomItemsEntity, updatedValues: HashMap) {.base.}
method dropTable*(this: CustomItemsEntity): string {.discardable.}

import org/allbinary/business/DynamicObjectData as DynamicObjectDataModule
export DynamicObjectDataModule
import org/allbinary/business/entry/EntryData as EntryDataModule
export EntryDataModule
import org/allbinary/business/init/db/InventoryDbInitInfo as InventoryDbInitInfoModule
export InventoryDbInitInfoModule
import org/allbinary/business/user/commerce/inventory/item/custom/CustomItemData as CustomItemDataModule
export CustomItemDataModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsCustomItemsEntity(this: CustomItemsEntity) =
    this.logUtilOfCustomItemsEntity = LogUtil.getInstance()
    this.basicItemData = BasicItemData.getInstance()
    this.tableNameOfCustomItemsEntity = "customitems"
    discard

proc initCustomItemsEntity*(this: CustomItemsEntity) =
        initAbSqlBean(this, newInventoryDbInitInfo())
        this.initFieldsCustomItemsEntity()
        this.setTableName(this.tableNameOfCustomItemsEntity)

proc newCustomItemsEntity*(): CustomItemsEntity =
    result = jnewNamed(CustomItemsEntity(), "org.allbinary.data.tables.user.commerce.inventory.item.customs.CustomItemsEntity")
    initCustomItemsEntity(result)

method insert*(this: CustomItemsEntity, values: BasicArrayList) =
        try:
            jSuperStatement(procCall(AbSqlBean(this).insert(values)))
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfCustomItemsEntity.putF(this.commonStrings.SUCCESS, this, this.INSERT)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfCustomItemsEntity.put(this.commonStrings.FAILURE, this, this.INSERT, e)

method delete*(this: CustomItemsEntity, value: string) {.base.} =
        try:
            jSuperStatement(procCall(AbSqlBean(this).deleteWhere(this.basicItemData.ID, value)))
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfCustomItemsEntity.putF(this.commonStrings.SUCCESS, this, this.commonStrings.delete)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfCustomItemsEntity.put(this.commonStrings.FAILURE, this, this.commonStrings.delete, e)

method createTableStatement*(this: CustomItemsEntity): string {.base, discardable.} =
        var stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(this.sqlStrings.CREATE_TABLE).append(this.tableNameOfCustomItemsEntity).append(this.sqlStrings.START).append(this.basicItemData.ID).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(DynamicObjectData.NAME).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(CustomItemData.PACKAGE).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(EntryData.getInstance().TIMECREATED).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(EntryData.getInstance().LASTMODIFIED).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(this.sqlStrings.PRIMARY_KEY).append(this.basicItemData.ID).append(this.sqlStrings.END)
        return stringBuffer.toString()

method createTable*(this: CustomItemsEntity): string {.base, discardable.} =
        return procCall(AbSqlBean(this).createTable(this.createTableStatement()))

method update*(this: CustomItemsEntity, updatedValues: HashMap) {.base.} =
        jSuperStatement(procCall(AbSqlBean(this).updateWhere(this.basicItemData.ID, jCastString(updatedValues.get(this.basicItemData.ID)), updatedValues)))

method dropTable*(this: CustomItemsEntity): string {.discardable.} =
        return procCall(AbSqlBean(this).dropTable())

when declared(newCustomItemsEntityHook0):
    newCustomItemsEntityHook0 = proc (): AbSqlBean = newCustomItemsEntity()

