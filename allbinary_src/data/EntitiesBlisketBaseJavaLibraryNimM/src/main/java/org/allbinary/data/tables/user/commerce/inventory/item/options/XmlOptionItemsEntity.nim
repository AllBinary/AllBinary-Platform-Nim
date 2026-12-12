#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2011 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
  ` 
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
import org/allbinary/data/tables/user/commerce/inventory/item/options/XmlOptionItemsEntityInterface as XmlOptionItemsEntityInterfaceModule
export XmlOptionItemsEntityInterfaceModule

type
    XmlOptionItemsEntity* = ref object of AbSqlBean
        logUtilOfXmlOptionItemsEntity*: LogUtil
        basicItemData*: BasicItemData
        tableNameOfXmlOptionItemsEntity*: string

converter jAsXmlOptionItemsEntityInterface*(value: XmlOptionItemsEntity): XmlOptionItemsEntityInterface = cast[XmlOptionItemsEntityInterface](value)
converter jAsBasicDataTableInterface*(value: XmlOptionItemsEntity): BasicDataTableInterface = cast[BasicDataTableInterface](value)
proc newXmlOptionItemsEntity*(): XmlOptionItemsEntity
proc initXmlOptionItemsEntity*(this: XmlOptionItemsEntity)
method insert*(this: XmlOptionItemsEntity, values: BasicArrayList)
method delete*(this: XmlOptionItemsEntity, value: string) {.base.}
method createTableStatement*(this: XmlOptionItemsEntity): string {.base, discardable.}
method createTable*(this: XmlOptionItemsEntity): string {.base, discardable.}
method update*(this: XmlOptionItemsEntity, updatedValues: HashMap) {.base.}
method dropTable*(this: XmlOptionItemsEntity): string {.discardable.}

import org/allbinary/business/entry/EntryData as EntryDataModule
export EntryDataModule
import org/allbinary/business/init/db/InventoryDbInitInfo as InventoryDbInitInfoModule
export InventoryDbInitInfoModule
import org/allbinary/business/user/commerce/inventory/item/option/XmlOptionItemData as XmlOptionItemDataModule
export XmlOptionItemDataModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsXmlOptionItemsEntity(this: XmlOptionItemsEntity) =
    this.logUtilOfXmlOptionItemsEntity = LogUtil.getInstance()
    this.basicItemData = BasicItemData.getInstance()
    this.tableNameOfXmlOptionItemsEntity = "xmloptionitems"
    discard

proc initXmlOptionItemsEntity*(this: XmlOptionItemsEntity) =
        initAbSqlBean(this, newInventoryDbInitInfo())
        this.initFieldsXmlOptionItemsEntity()
        this.setTableName(this.tableNameOfXmlOptionItemsEntity)

proc newXmlOptionItemsEntity*(): XmlOptionItemsEntity =
    result = jnewNamed(XmlOptionItemsEntity(), "org.allbinary.data.tables.user.commerce.inventory.item.options.XmlOptionItemsEntity")
    initXmlOptionItemsEntity(result)

method insert*(this: XmlOptionItemsEntity, values: BasicArrayList) =
        try:
            jSuperStatement(procCall(AbSqlBean(this).insert(values)))
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfXmlOptionItemsEntity.putF(this.commonStrings.SUCCESS, this, this.INSERT)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfXmlOptionItemsEntity.put(this.commonStrings.FAILURE, this, this.INSERT, e)

method delete*(this: XmlOptionItemsEntity, value: string) {.base.} =
        try:
            jSuperStatement(procCall(AbSqlBean(this).deleteWhere(this.basicItemData.ID, value)))
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfXmlOptionItemsEntity.putF(this.commonStrings.SUCCESS, this, this.commonStrings.delete)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfXmlOptionItemsEntity.put(this.commonStrings.FAILURE, this, this.commonStrings.delete, e)

method createTableStatement*(this: XmlOptionItemsEntity): string {.base, discardable.} =
        var stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(this.sqlStrings.CREATE_TABLE).append(this.tableNameOfXmlOptionItemsEntity).append(this.sqlStrings.START).append(this.basicItemData.ID).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        stringBuffer.append(XmlOptionItemData.XML_FILE_STATUS).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(XmlOptionItemData.OPTION_XML_FILE).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(EntryData.getInstance().TIMECREATED).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(EntryData.getInstance().LASTMODIFIED).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(this.sqlStrings.PRIMARY_KEY).append(this.basicItemData.ID).append(this.sqlStrings.END)
        return stringBuffer.toString()

method createTable*(this: XmlOptionItemsEntity): string {.base, discardable.} =
        return procCall(AbSqlBean(this).createTable(this.createTableStatement()))

method update*(this: XmlOptionItemsEntity, updatedValues: HashMap) {.base.} =
        jSuperStatement(procCall(AbSqlBean(this).updateWhere(this.basicItemData.ID, jCastString(updatedValues.get(this.basicItemData.ID)), updatedValues)))

method dropTable*(this: XmlOptionItemsEntity): string {.discardable.} =
        return procCall(AbSqlBean(this).dropTable())

when declared(newXmlOptionItemsEntityHook0):
    newXmlOptionItemsEntityHook0 = proc (): AbSqlBean = newXmlOptionItemsEntity()

