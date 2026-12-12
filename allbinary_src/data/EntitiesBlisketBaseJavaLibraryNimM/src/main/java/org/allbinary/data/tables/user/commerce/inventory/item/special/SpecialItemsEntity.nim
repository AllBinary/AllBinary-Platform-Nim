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
import org/allbinary/data/tables/user/commerce/inventory/item/special/SpecialItemsEntityInterface as SpecialItemsEntityInterfaceModule
export SpecialItemsEntityInterfaceModule

type
    SpecialItemsEntity* = ref object of AbSqlBean
        logUtilOfSpecialItemsEntity*: LogUtil
        basicItemData*: BasicItemData
        tableNameOfSpecialItemsEntity*: string

converter jAsSpecialItemsEntityInterface*(value: SpecialItemsEntity): SpecialItemsEntityInterface = cast[SpecialItemsEntityInterface](value)
converter jAsBasicDataTableInterface*(value: SpecialItemsEntity): BasicDataTableInterface = cast[BasicDataTableInterface](value)
proc newSpecialItemsEntity*(): SpecialItemsEntity
proc initSpecialItemsEntity*(this: SpecialItemsEntity)
method insert*(this: SpecialItemsEntity, values: BasicArrayList)
method delete*(this: SpecialItemsEntity, value: string) {.base.}
method createTableStatement*(this: SpecialItemsEntity): string {.base, discardable.}
method createTable*(this: SpecialItemsEntity): string {.base, discardable.}
method update*(this: SpecialItemsEntity, updatedValues: HashMap) {.base.}
method dropTable*(this: SpecialItemsEntity): string {.discardable.}

import org/allbinary/business/entry/EntryData as EntryDataModule
export EntryDataModule
import org/allbinary/business/init/db/InventoryDbInitInfo as InventoryDbInitInfoModule
export InventoryDbInitInfoModule
import org/allbinary/business/user/commerce/inventory/item/special/SpecialItemData as SpecialItemDataModule
export SpecialItemDataModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsSpecialItemsEntity(this: SpecialItemsEntity) =
    this.logUtilOfSpecialItemsEntity = LogUtil.getInstance()
    this.basicItemData = BasicItemData.getInstance()
    this.tableNameOfSpecialItemsEntity = "specialitems"
    discard

proc initSpecialItemsEntity*(this: SpecialItemsEntity) =
        initAbSqlBean(this, newInventoryDbInitInfo())
        this.initFieldsSpecialItemsEntity()
        this.setTableName(this.tableNameOfSpecialItemsEntity)

proc newSpecialItemsEntity*(): SpecialItemsEntity =
    result = jnewNamed(SpecialItemsEntity(), "org.allbinary.data.tables.user.commerce.inventory.item.special.SpecialItemsEntity")
    initSpecialItemsEntity(result)

method insert*(this: SpecialItemsEntity, values: BasicArrayList) =
        try:
            jSuperStatement(procCall(AbSqlBean(this).insert(values)))
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfSpecialItemsEntity.putF(this.commonStrings.SUCCESS, this, this.INSERT)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfSpecialItemsEntity.put(this.commonStrings.FAILURE, this, this.INSERT, e)

method delete*(this: SpecialItemsEntity, value: string) {.base.} =
        try:
            jSuperStatement(procCall(AbSqlBean(this).deleteWhere(this.basicItemData.ID, value)))
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfSpecialItemsEntity.putF(this.commonStrings.SUCCESS, this, this.commonStrings.delete)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfSpecialItemsEntity.put(this.commonStrings.FAILURE, this, this.commonStrings.delete, e)

method createTableStatement*(this: SpecialItemsEntity): string {.base, discardable.} =
        var stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(this.sqlStrings.CREATE_TABLE).append(this.tableNameOfSpecialItemsEntity).append(this.sqlStrings.START).append(this.basicItemData.ID).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(this.basicItemData.NUMBER).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(EntryData.getInstance().ENABLE).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(SpecialItemData.START_TIME).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(SpecialItemData.END_TIME).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(this.basicItemData.PRICE).append(" DECIMAL (11,2) NOT NULL,").append(EntryData.getInstance().TIMECREATED).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(EntryData.getInstance().LASTMODIFIED).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(this.sqlStrings.PRIMARY_KEY).append(this.basicItemData.ID).append(this.sqlStrings.END)
        return stringBuffer.toString()

method createTable*(this: SpecialItemsEntity): string {.base, discardable.} =
        return procCall(AbSqlBean(this).createTable(this.createTableStatement()))

method update*(this: SpecialItemsEntity, updatedValues: HashMap) {.base.} =
        jSuperStatement(procCall(AbSqlBean(this).updateWhere(this.basicItemData.ID, jCastString(updatedValues.get(this.basicItemData.ID)), updatedValues)))

method dropTable*(this: SpecialItemsEntity): string {.discardable.} =
        return procCall(AbSqlBean(this).dropTable())

when declared(newSpecialItemsEntityHook0):
    newSpecialItemsEntityHook0 = proc (): AbSqlBean = newSpecialItemsEntity()

