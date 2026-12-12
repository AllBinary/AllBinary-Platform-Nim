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
import org/allbinary/data/tables/user/commerce/inventory/item/permissions/PermissionItemsEntityInterface as PermissionItemsEntityInterfaceModule
export PermissionItemsEntityInterfaceModule

type
    PermissionItemsEntity* = ref object of AbSqlBean
        logUtilOfPermissionItemsEntity*: LogUtil
        basicItemData*: BasicItemData
        tableNameOfPermissionItemsEntity*: string

converter jAsPermissionItemsEntityInterface*(value: PermissionItemsEntity): PermissionItemsEntityInterface = cast[PermissionItemsEntityInterface](value)
converter jAsBasicDataTableInterface*(value: PermissionItemsEntity): BasicDataTableInterface = cast[BasicDataTableInterface](value)
proc newPermissionItemsEntity*(): PermissionItemsEntity
proc initPermissionItemsEntity*(this: PermissionItemsEntity)
method insert*(this: PermissionItemsEntity, values: BasicArrayList)
method delete*(this: PermissionItemsEntity, value: string) {.base.}
method createTableStatement*(this: PermissionItemsEntity): string {.base, discardable.}
method createTable*(this: PermissionItemsEntity): string {.base, discardable.}
method update*(this: PermissionItemsEntity, updatedValues: HashMap) {.base.}
method dropTable*(this: PermissionItemsEntity): string {.discardable.}

import org/allbinary/business/entry/EntryData as EntryDataModule
export EntryDataModule
import org/allbinary/business/init/db/InventoryDbInitInfo as InventoryDbInitInfoModule
export InventoryDbInitInfoModule
import org/allbinary/business/user/commerce/inventory/item/permission/PermissionItemData as PermissionItemDataModule
export PermissionItemDataModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsPermissionItemsEntity(this: PermissionItemsEntity) =
    this.logUtilOfPermissionItemsEntity = LogUtil.getInstance()
    this.basicItemData = BasicItemData.getInstance()
    this.tableNameOfPermissionItemsEntity = "permissionitems"
    discard

proc initPermissionItemsEntity*(this: PermissionItemsEntity) =
        initAbSqlBean(this, newInventoryDbInitInfo())
        this.initFieldsPermissionItemsEntity()
        this.setTableName(this.tableNameOfPermissionItemsEntity)

proc newPermissionItemsEntity*(): PermissionItemsEntity =
    result = jnewNamed(PermissionItemsEntity(), "org.allbinary.data.tables.user.commerce.inventory.item.permissions.PermissionItemsEntity")
    initPermissionItemsEntity(result)

method insert*(this: PermissionItemsEntity, values: BasicArrayList) =
        try:
            jSuperStatement(procCall(AbSqlBean(this).insert(values)))
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfPermissionItemsEntity.putF(this.commonStrings.SUCCESS, this, this.INSERT)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfPermissionItemsEntity.put(this.commonStrings.FAILURE, this, this.INSERT, e)

method delete*(this: PermissionItemsEntity, value: string) {.base.} =
        try:
            jSuperStatement(procCall(AbSqlBean(this).deleteWhere(this.basicItemData.ID, value)))
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfPermissionItemsEntity.putF(this.commonStrings.SUCCESS, this, this.commonStrings.delete)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfPermissionItemsEntity.put(this.commonStrings.FAILURE, this, this.commonStrings.delete, e)

method createTableStatement*(this: PermissionItemsEntity): string {.base, discardable.} =
        var stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(this.sqlStrings.CREATE_TABLE).append(this.tableNameOfPermissionItemsEntity).append(this.sqlStrings.START).append(this.basicItemData.ID).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(this.basicItemData.NUMBER).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(EntryData.getInstance().ENABLE).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(PermissionItemData.WHO).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(PermissionItemData.WHAT).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(PermissionItemData.TYPE).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(PermissionItemData.REMOTE_ADDR).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(PermissionItemData.START_TIME).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(PermissionItemData.END_TIME).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(this.basicItemData.PRICE).append(" DECIMAL (11,2) NOT NULL,").append(EntryData.getInstance().TIMECREATED).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(EntryData.getInstance().LASTMODIFIED).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(this.sqlStrings.PRIMARY_KEY).append(this.basicItemData.ID).append(this.sqlStrings.END)
        return stringBuffer.toString()

method createTable*(this: PermissionItemsEntity): string {.base, discardable.} =
        return procCall(AbSqlBean(this).createTable(this.createTableStatement()))

method update*(this: PermissionItemsEntity, updatedValues: HashMap) {.base.} =
        jSuperStatement(procCall(AbSqlBean(this).updateWhere(this.basicItemData.ID, jCastString(updatedValues.get(this.basicItemData.ID)), updatedValues)))

method dropTable*(this: PermissionItemsEntity): string {.discardable.} =
        return procCall(AbSqlBean(this).dropTable())

when declared(newPermissionItemsEntityHook0):
    newPermissionItemsEntityHook0 = proc (): AbSqlBean = newPermissionItemsEntity()

