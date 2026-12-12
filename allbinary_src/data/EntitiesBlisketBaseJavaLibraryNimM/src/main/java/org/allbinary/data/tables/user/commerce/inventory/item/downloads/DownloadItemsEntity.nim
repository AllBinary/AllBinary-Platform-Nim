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
# package org.allbinary.data.tables.user.commerce.inventory.item.downloads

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
import org/allbinary/data/tables/user/commerce/inventory/item/downloads/DownloadItemsEntityInterface as DownloadItemsEntityInterfaceModule
export DownloadItemsEntityInterfaceModule

type
    DownloadItemsEntity* = ref object of AbSqlBean
        logUtilOfDownloadItemsEntity*: LogUtil
        basicItemData*: BasicItemData
        tableNameOfDownloadItemsEntity*: string

converter jAsDownloadItemsEntityInterface*(value: DownloadItemsEntity): DownloadItemsEntityInterface = cast[DownloadItemsEntityInterface](value)
converter jAsBasicDataTableInterface*(value: DownloadItemsEntity): BasicDataTableInterface = cast[BasicDataTableInterface](value)
proc newDownloadItemsEntity*(): DownloadItemsEntity
proc initDownloadItemsEntity*(this: DownloadItemsEntity)
method insert*(this: DownloadItemsEntity, values: BasicArrayList)
method delete*(this: DownloadItemsEntity, value: string) {.base.}
method update*(this: DownloadItemsEntity, updatedValues: HashMap) {.base.}
method getForItem*(this: DownloadItemsEntity, id: string): BasicArrayList {.base, discardable.}
method getForItem*(this: DownloadItemsEntity, id: string, downloadItemId: string): BasicArrayList {.base, discardable.}
method createTableStatement*(this: DownloadItemsEntity): string {.base, discardable.}
method createTable*(this: DownloadItemsEntity): string {.base, discardable.}
method dropTable*(this: DownloadItemsEntity): string {.discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/business/entry/EntryData as EntryDataModule
export EntryDataModule
import org/allbinary/business/init/db/InventoryDbInitInfo as InventoryDbInitInfoModule
export InventoryDbInitInfoModule
import org/allbinary/business/user/commerce/inventory/item/download/DownloadItemData as DownloadItemDataModule
export DownloadItemDataModule
import org/allbinary/business/user/commerce/inventory/item/download/DownloadableItem as DownloadableItemModule
export DownloadableItemModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsDownloadItemsEntity(this: DownloadItemsEntity) =
    this.logUtilOfDownloadItemsEntity = LogUtil.getInstance()
    this.basicItemData = BasicItemData.getInstance()
    this.tableNameOfDownloadItemsEntity = "downloaditems"
    discard

proc initDownloadItemsEntity*(this: DownloadItemsEntity) =
        initAbSqlBean(this, newInventoryDbInitInfo())
        this.initFieldsDownloadItemsEntity()
        this.setTableName(this.tableNameOfDownloadItemsEntity)

proc newDownloadItemsEntity*(): DownloadItemsEntity =
    result = jnewNamed(DownloadItemsEntity(), "org.allbinary.data.tables.user.commerce.inventory.item.downloads.DownloadItemsEntity")
    initDownloadItemsEntity(result)

method insert*(this: DownloadItemsEntity, values: BasicArrayList) =
        try:
            jSuperStatement(procCall(AbSqlBean(this).insert(values)))
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfDownloadItemsEntity.putF(this.commonStrings.SUCCESS, this, this.INSERT)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfDownloadItemsEntity.put(this.commonStrings.FAILURE, this, this.INSERT, e)

method delete*(this: DownloadItemsEntity, value: string) {.base.} =
        try:
            jSuperStatement(procCall(AbSqlBean(this).deleteWhere(DownloadItemData.ID, value)))
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfDownloadItemsEntity.putF(this.commonStrings.SUCCESS, this, this.commonStrings.delete)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfDownloadItemsEntity.put(this.commonStrings.FAILURE, this, this.commonStrings.delete, e)

method update*(this: DownloadItemsEntity, updatedValues: HashMap) {.base.} =
        jSuperStatement(procCall(AbSqlBean(this).updateWhere(DownloadItemData.ID, jCastString(updatedValues.get(DownloadItemData.ID)), updatedValues)))

method getForItem*(this: DownloadItemsEntity, id: string): BasicArrayList {.base, discardable.} =
        var returnVector: BasicArrayList = newBasicArrayListD()
        var keysAndValues: HashMap = StdUtil.getInstance().createHashMap()
        keysAndValues.put(this.basicItemData.ID, id)
        var vector: BasicArrayList = procCall(AbSqlBean(this).getRows(keysAndValues))
        let size: int32 = vector.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var hashMap: HashMap = HashMap(JObject(vector.get(index)))
                returnVector.add(newDownloadableItem(hashMap))
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
            this.logUtilOfDownloadItemsEntity.putF(jstr("Found: ") & jstr(size), this, "getForItem")
        return returnVector

method getForItem*(this: DownloadItemsEntity, id: string, downloadItemId: string): BasicArrayList {.base, discardable.} =
        var returnVector: BasicArrayList = newBasicArrayListD()
        var keysAndValues: HashMap = StdUtil.getInstance().createHashMap()
        keysAndValues.put(this.basicItemData.ID, id)
        keysAndValues.put(DownloadItemData.ID, downloadItemId)
        var vector: BasicArrayList = procCall(AbSqlBean(this).getRows(keysAndValues))
        let size: int32 = vector.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var hashMap: HashMap = HashMap(JObject(vector.get(index)))
                returnVector.add(newDownloadableItem(hashMap))
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
            this.logUtilOfDownloadItemsEntity.putF(jstr("Found: ") & jstr(size), this, "getForItem")
        return returnVector

method createTableStatement*(this: DownloadItemsEntity): string {.base, discardable.} =
        var stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(this.sqlStrings.CREATE_TABLE).append(this.tableNameOfDownloadItemsEntity).append(this.sqlStrings.START).append(DownloadItemData.ID).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(this.basicItemData.ID).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(EntryData.getInstance().ENABLE).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(DownloadItemData.SPECIAL_NAME).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(DownloadItemData.VERSION).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(DownloadItemData.CHANGES).append(this.sqlTypeStrings.BLOB_NOT_NULL).append(DownloadItemData.SYSTEM).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(DownloadItemData.PLATFORM).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(DownloadItemData.LICENSE_FILE).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(DownloadItemData.FILE).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(DownloadItemData.SIZE).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(DownloadItemData.VALID_TIME).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(DownloadItemData.RETRIES).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(EntryData.getInstance().TIMECREATED).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(EntryData.getInstance().LASTMODIFIED).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(this.sqlStrings.PRIMARY_KEY).append(DownloadItemData.ID).append(this.sqlStrings.END)
        return stringBuffer.toString()

method createTable*(this: DownloadItemsEntity): string {.base, discardable.} =
        return procCall(AbSqlBean(this).createTable(this.createTableStatement()))

method dropTable*(this: DownloadItemsEntity): string {.discardable.} =
        return procCall(AbSqlBean(this).dropTable())

when declared(newDownloadItemsEntityHook0):
    newDownloadItemsEntityHook0 = proc (): AbSqlBean = newDownloadItemsEntity()

