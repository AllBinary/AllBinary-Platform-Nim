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
import org/allbinary/data/tables/user/commerce/inventory/item/options/BasicOptionItemsEntityInterface as BasicOptionItemsEntityInterfaceModule
export BasicOptionItemsEntityInterfaceModule

type
    BasicOptionItemsEntity* = ref object of AbSqlBean
        logUtilOfBasicOptionItemsEntity*: LogUtil
        basicItemData*: BasicItemData
        tableNameOfBasicOptionItemsEntity*: string

converter jAsBasicOptionItemsEntityInterface*(value: BasicOptionItemsEntity): BasicOptionItemsEntityInterface = cast[BasicOptionItemsEntityInterface](value)
converter jAsBasicDataTableInterface*(value: BasicOptionItemsEntity): BasicDataTableInterface = cast[BasicDataTableInterface](value)
proc newBasicOptionItemsEntity*(): BasicOptionItemsEntity
proc initBasicOptionItemsEntity*(this: BasicOptionItemsEntity)
method insert*(this: BasicOptionItemsEntity, values: BasicArrayList)
method delete*(this: BasicOptionItemsEntity, value: string) {.base.}
method createTableStatement*(this: BasicOptionItemsEntity): string {.base, discardable.}
method createTable*(this: BasicOptionItemsEntity): string {.base, discardable.}
method update*(this: BasicOptionItemsEntity, updatedValues: HashMap) {.base.}
method dropTable*(this: BasicOptionItemsEntity): string {.discardable.}

import org/allbinary/business/entry/EntryData as EntryDataModule
export EntryDataModule
import org/allbinary/business/init/db/InventoryDbInitInfo as InventoryDbInitInfoModule
export InventoryDbInitInfoModule
import org/allbinary/business/user/commerce/inventory/item/option/BasicOptionItemData as BasicOptionItemDataModule
export BasicOptionItemDataModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsBasicOptionItemsEntity(this: BasicOptionItemsEntity) =
    this.logUtilOfBasicOptionItemsEntity = LogUtil.getInstance()
    this.basicItemData = BasicItemData.getInstance()
    this.tableNameOfBasicOptionItemsEntity = "basicoptionitems"
    discard

proc initBasicOptionItemsEntity*(this: BasicOptionItemsEntity) =
        initAbSqlBean(this, newInventoryDbInitInfo())
        this.initFieldsBasicOptionItemsEntity()
        this.setTableName(this.tableNameOfBasicOptionItemsEntity)

proc newBasicOptionItemsEntity*(): BasicOptionItemsEntity =
    result = jnewNamed(BasicOptionItemsEntity(), "org.allbinary.data.tables.user.commerce.inventory.item.options.BasicOptionItemsEntity")
    initBasicOptionItemsEntity(result)

method insert*(this: BasicOptionItemsEntity, values: BasicArrayList) =
        try:
            jSuperStatement(procCall(AbSqlBean(this).insert(values)))
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfBasicOptionItemsEntity.putF(this.commonStrings.SUCCESS, this, this.INSERT)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfBasicOptionItemsEntity.put(this.commonStrings.FAILURE, this, this.INSERT, e)

method delete*(this: BasicOptionItemsEntity, value: string) {.base.} =
        try:
            jSuperStatement(procCall(AbSqlBean(this).deleteWhere(this.basicItemData.ID, value)))
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfBasicOptionItemsEntity.putF(this.commonStrings.SUCCESS, this, this.commonStrings.delete)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfBasicOptionItemsEntity.put(this.commonStrings.FAILURE, this, this.commonStrings.delete, e)

method createTableStatement*(this: BasicOptionItemsEntity): string {.base, discardable.} =
        var stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(this.sqlStrings.CREATE_TABLE).append(this.tableNameOfBasicOptionItemsEntity).append(this.sqlStrings.START).append(this.basicItemData.ID).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        stringBuffer.append(BasicOptionItemData.OPTION_ONE_TITLE).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(BasicOptionItemData.DEFAULT_OPTION_ITEM).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(BasicOptionItemData.DEFAULT_OPTION_VALUE).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(BasicOptionItemData.OPTION_ONE_ONE_ITEM).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(BasicOptionItemData.OPTION_ONE_ONE_VALUE).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(BasicOptionItemData.OPTION_ONE_TWO_ITEM).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(BasicOptionItemData.OPTION_ONE_TWO_VALUE).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(BasicOptionItemData.OPTION_ONE_THREE_ITEM).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(BasicOptionItemData.OPTION_ONE_THREE_VALUE).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(BasicOptionItemData.OPTION_ONE_FOUR_ITEM).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(BasicOptionItemData.OPTION_ONE_FOUR_VALUE).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(BasicOptionItemData.OPTION_ONE_FIVE_ITEM).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(BasicOptionItemData.OPTION_ONE_FIVE_VALUE).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(BasicOptionItemData.OPTION_ONE_SIX_ITEM).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(BasicOptionItemData.OPTION_ONE_SIX_VALUE).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(BasicOptionItemData.OPTION_ONE_SEVEN_ITEM).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(BasicOptionItemData.OPTION_ONE_SEVEN_VALUE).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(BasicOptionItemData.OPTION_ONE_EIGHT_ITEM).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(BasicOptionItemData.OPTION_ONE_EIGHT_VALUE).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(BasicOptionItemData.OPTION_ONE_NINE_ITEM).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(BasicOptionItemData.OPTION_ONE_NINE_VALUE).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(EntryData.getInstance().TIMECREATED).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(EntryData.getInstance().LASTMODIFIED).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(this.sqlStrings.PRIMARY_KEY).append(this.basicItemData.ID).append(this.sqlStrings.END)
        return stringBuffer.toString()

method createTable*(this: BasicOptionItemsEntity): string {.base, discardable.} =
        return procCall(AbSqlBean(this).createTable(this.createTableStatement()))

method update*(this: BasicOptionItemsEntity, updatedValues: HashMap) {.base.} =
        jSuperStatement(procCall(AbSqlBean(this).updateWhere(this.basicItemData.ID, jCastString(updatedValues.get(this.basicItemData.ID)), updatedValues)))

method dropTable*(this: BasicOptionItemsEntity): string {.discardable.} =
        return procCall(AbSqlBean(this).dropTable())

when declared(newBasicOptionItemsEntityHook0):
    newBasicOptionItemsEntityHook0 = proc (): AbSqlBean = newBasicOptionItemsEntity()

