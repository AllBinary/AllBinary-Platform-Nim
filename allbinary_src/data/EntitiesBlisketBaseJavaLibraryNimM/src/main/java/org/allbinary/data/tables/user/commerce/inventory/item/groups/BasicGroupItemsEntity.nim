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
import org/allbinary/data/tables/user/commerce/inventory/item/groups/BasicGroupItemsEntityInterface as BasicGroupItemsEntityInterfaceModule
export BasicGroupItemsEntityInterfaceModule

type
    BasicGroupItemsEntity* = ref object of AbSqlBean
        logUtilOfBasicGroupItemsEntity*: LogUtil
        basicItemData*: BasicItemData
        tableNameOfBasicGroupItemsEntity*: string

converter jAsBasicGroupItemsEntityInterface*(value: BasicGroupItemsEntity): BasicGroupItemsEntityInterface = cast[BasicGroupItemsEntityInterface](value)
converter jAsBasicDataTableInterface*(value: BasicGroupItemsEntity): BasicDataTableInterface = cast[BasicDataTableInterface](value)
proc newBasicGroupItemsEntity*(): BasicGroupItemsEntity
proc initBasicGroupItemsEntity*(this: BasicGroupItemsEntity)
method insert*(this: BasicGroupItemsEntity, values: BasicArrayList)
method delete*(this: BasicGroupItemsEntity, value: string) {.base.}
method createTableStatement*(this: BasicGroupItemsEntity): string {.base, discardable.}
method createTable*(this: BasicGroupItemsEntity): string {.base, discardable.}
method update*(this: BasicGroupItemsEntity, updatedValues: HashMap) {.base.}
method dropTable*(this: BasicGroupItemsEntity): string {.discardable.}

import org/allbinary/business/entry/EntryData as EntryDataModule
export EntryDataModule
import org/allbinary/business/init/db/InventoryDbInitInfo as InventoryDbInitInfoModule
export InventoryDbInitInfoModule
import org/allbinary/business/user/commerce/inventory/item/group/BasicGroupItemData as BasicGroupItemDataModule
export BasicGroupItemDataModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsBasicGroupItemsEntity(this: BasicGroupItemsEntity) =
    this.logUtilOfBasicGroupItemsEntity = LogUtil.getInstance()
    this.basicItemData = BasicItemData.getInstance()
    this.tableNameOfBasicGroupItemsEntity = "basicgroupeditems"
    discard

proc initBasicGroupItemsEntity*(this: BasicGroupItemsEntity) =
        initAbSqlBean(this, newInventoryDbInitInfo())
        this.initFieldsBasicGroupItemsEntity()
        this.setTableName(this.tableNameOfBasicGroupItemsEntity)

proc newBasicGroupItemsEntity*(): BasicGroupItemsEntity =
    result = jnewNamed(BasicGroupItemsEntity(), "org.allbinary.data.tables.user.commerce.inventory.item.groups.BasicGroupItemsEntity")
    initBasicGroupItemsEntity(result)

method insert*(this: BasicGroupItemsEntity, values: BasicArrayList) =
        try:
            jSuperStatement(procCall(AbSqlBean(this).insert(values)))
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfBasicGroupItemsEntity.putF(this.commonStrings.SUCCESS, this, this.INSERT)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfBasicGroupItemsEntity.put(this.commonStrings.FAILURE, this, this.INSERT, e)

method delete*(this: BasicGroupItemsEntity, value: string) {.base.} =
        try:
            jSuperStatement(procCall(AbSqlBean(this).deleteWhere(this.basicItemData.ID, value)))
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfBasicGroupItemsEntity.putF(this.commonStrings.SUCCESS, this, this.commonStrings.delete)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfBasicGroupItemsEntity.put(this.commonStrings.FAILURE, this, this.commonStrings.delete, e)

method createTableStatement*(this: BasicGroupItemsEntity): string {.base, discardable.} =
        var stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(this.sqlStrings.CREATE_TABLE).append(this.tableNameOfBasicGroupItemsEntity).append(this.sqlStrings.START).append(this.basicItemData.ID).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(BasicGroupItemData.ITEM_ONE).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(BasicGroupItemData.ITEM_TWO).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(BasicGroupItemData.ITEM_THREE).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(BasicGroupItemData.ITEM_FOUR).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(BasicGroupItemData.ITEM_FIVE).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(BasicGroupItemData.ITEM_SIX).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(BasicGroupItemData.ITEM_SEVEN).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(BasicGroupItemData.ITEM_EIGHT).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(BasicGroupItemData.ITEM_NINE).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(BasicGroupItemData.ITEM_TEN).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(EntryData.getInstance().TIMECREATED).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(EntryData.getInstance().LASTMODIFIED).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(this.sqlStrings.PRIMARY_KEY).append(this.basicItemData.ID).append(this.sqlStrings.END)
        return stringBuffer.toString()

method createTable*(this: BasicGroupItemsEntity): string {.base, discardable.} =
        return procCall(AbSqlBean(this).createTable(this.createTableStatement()))

method update*(this: BasicGroupItemsEntity, updatedValues: HashMap) {.base.} =
        jSuperStatement(procCall(AbSqlBean(this).updateWhere(this.basicItemData.ID, jCastString(updatedValues.get(this.basicItemData.ID)), updatedValues)))

method dropTable*(this: BasicGroupItemsEntity): string {.discardable.} =
        return procCall(AbSqlBean(this).dropTable())

when declared(newBasicGroupItemsEntityHook0):
    newBasicGroupItemsEntityHook0 = proc (): AbSqlBean = newBasicGroupItemsEntity()

