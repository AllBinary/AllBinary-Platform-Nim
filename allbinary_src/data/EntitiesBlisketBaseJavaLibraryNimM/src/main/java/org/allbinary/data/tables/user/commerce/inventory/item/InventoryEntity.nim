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
# package org.allbinary.data.tables.user.commerce.inventory.item

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/context/modules/storefront/StoreFrontInterface as StoreFrontInterfaceModule
export StoreFrontInterfaceModule
import org/allbinary/business/user/commerce/inventory/item/BasicItemData as BasicItemDataModule
export BasicItemDataModule
import org/allbinary/business/user/commerce/inventory/item/ItemInterface as ItemInterfaceModule
export ItemInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/communication/sql/AbSqlBean as AbSqlBeanModule
export AbSqlBeanModule
import org/allbinary/data/tables/user/commerce/inventory/item/InventoryEntityInterface as InventoryEntityInterfaceModule
export InventoryEntityInterfaceModule

type
    InventoryEntity* = ref object of AbSqlBean
        logUtilOfInventoryEntity*: LogUtil
        basicItemData*: BasicItemData
        tableNameOfInventoryEntity*: string

converter jAsInventoryEntityInterface*(value: InventoryEntity): InventoryEntityInterface = cast[InventoryEntityInterface](value)
converter jAsBasicDataTableInterface*(value: InventoryEntity): BasicDataTableInterface = cast[BasicDataTableInterface](value)
proc newInventoryEntity*(): InventoryEntity
proc initInventoryEntity*(this: InventoryEntity)
method insert*(this: InventoryEntity, values: BasicArrayList)
method delete*(this: InventoryEntity, value: string) {.base.}
method getItems*(this: InventoryEntity, storeFrontInterface: StoreFrontInterface): BasicArrayList {.base, discardable.}
method getItem*(this: InventoryEntity, id: string): ItemInterface {.base, discardable.}
method getWeight*(this: InventoryEntity, id: string): string {.base, discardable.}
method createTableStatement*(this: InventoryEntity): string {.base, discardable.}
method createTable*(this: InventoryEntity): string {.base, discardable.}
method update*(this: InventoryEntity, updatedValues: HashMap) {.base.}
method dropTable*(this: InventoryEntity): string {.discardable.}
method deleteWhere*(this: InventoryEntity, key: string, value: string)

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/business/entry/EntryData as EntryDataModule
export EntryDataModule
import org/allbinary/business/init/db/InventoryDbInitInfo as InventoryDbInitInfoModule
export InventoryDbInitInfoModule
import org/allbinary/business/user/commerce/inventory/item/BasicItem as BasicItemModule
export BasicItemModule
import org/allbinary/business/user/commerce/money/MoneyException as MoneyExceptionModule
export MoneyExceptionModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringValidationUtil as StringValidationUtilModule
export StringValidationUtilModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsInventoryEntity(this: InventoryEntity) =
    this.logUtilOfInventoryEntity = LogUtil.getInstance()
    this.basicItemData = BasicItemData.getInstance()
    this.tableNameOfInventoryEntity = "basicinventory"
    discard

proc initInventoryEntity*(this: InventoryEntity) =
        initAbSqlBean(this, newInventoryDbInitInfo())
        this.initFieldsInventoryEntity()
        this.setTableName(this.tableNameOfInventoryEntity)

proc newInventoryEntity*(): InventoryEntity =
    result = jnewNamed(InventoryEntity(), "org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntity")
    initInventoryEntity(result)

method insert*(this: InventoryEntity, values: BasicArrayList) =
        try:
            jSuperStatement(procCall(AbSqlBean(this).insert(values)))
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfInventoryEntity.putF(this.commonStrings.SUCCESS, this, this.INSERT)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfInventoryEntity.put(this.commonStrings.FAILURE, this, this.INSERT, e)

method delete*(this: InventoryEntity, value: string) {.base.} =
        try:
            jSuperStatement(procCall(AbSqlBean(this).deleteWhere(this.basicItemData.ID, value)))
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfInventoryEntity.putF(this.commonStrings.SUCCESS, this, this.commonStrings.delete)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfInventoryEntity.put(this.commonStrings.FAILURE, this, this.commonStrings.delete, e)

method getItems*(this: InventoryEntity, storeFrontInterface: StoreFrontInterface): BasicArrayList {.base, discardable.} =
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
            this.logUtilOfInventoryEntity.putF(jstr("Getting Items For: ") & jstr(storeFrontInterface.getName()), this, "getItems")
        var itemVector: BasicArrayList = newBasicArrayListD()
        var keysAndValues: HashMap = StdUtil.getInstance().createHashMap()
        var itemHashMapVector: BasicArrayList = procCall(AbSqlBean(this).getRows(keysAndValues))
        var size: int32 = itemHashMapVector.size()
        block:
            var i: int32 = 0
            while i < size:
                defer: i = i +% 1
                var itemHashMap: HashMap = HashMap(JObject(itemHashMapVector.get(i)))
                if (not jIsNil(itemHashMap)):
                    var category: string = jCastString(itemHashMap.get(this.basicItemData.CATEGORY))
                    if (not StringValidationUtil.getInstance().isEmpty(category)) and jStartsWith(category, storeFrontInterface.getCategoryPath()):
                        itemVector.add(newBasicItem(itemHashMap))
        return itemVector

method getItem*(this: InventoryEntity, id: string): ItemInterface {.base, discardable.} =
        var keysAndValues: HashMap = StdUtil.getInstance().createHashMap()
        keysAndValues.put(this.basicItemData.ID, id)
        var itemHashMap: HashMap = procCall(AbSqlBean(this).getRow(keysAndValues))
        if (not jIsNil(itemHashMap)):
            return newBasicItem(itemHashMap)
        else:
            return nil

method getWeight*(this: InventoryEntity, id: string): string {.base, discardable.} =
        return procCall(AbSqlBean(this).getField(this.basicItemData.ID, id, this.basicItemData.WEIGHT))

method createTableStatement*(this: InventoryEntity): string {.base, discardable.} =
        var stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(this.sqlStrings.CREATE_TABLE)
        stringBuffer.append(this.tableNameOfInventoryEntity)
        stringBuffer.append(this.sqlStrings.START)
        stringBuffer.append(this.basicItemData.ID)
        stringBuffer.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        stringBuffer.append(this.basicItemData.NUMBER)
        stringBuffer.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        stringBuffer.append(this.basicItemData.INBASKETS)
        stringBuffer.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        stringBuffer.append(this.basicItemData.WEIGHT)
        stringBuffer.append(" VARCHAR(20) NOT NULL,")
        stringBuffer.append(EntryData.getInstance().ENABLE)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(this.basicItemData.NEWORUSED)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(this.basicItemData.SUMMARY)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(this.basicItemData.DISTRIBUTOR)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(this.basicItemData.IDUSEDBYDISTRIBUTOR)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(this.basicItemData.PRODUCEDBY)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(this.basicItemData.PRODUCTIONDATE)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(this.basicItemData.STARTPRODUCTIONDATE)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(this.basicItemData.DESCRIPTION)
        stringBuffer.append(this.sqlTypeStrings.BLOB_NOT_NULL)
        stringBuffer.append(this.basicItemData.KEYWORDS)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(this.basicItemData.CATEGORY)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(this.basicItemData.TYPE)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(this.basicItemData.SMALLIMAGE)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(this.basicItemData.MEDIUMIMAGE)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(this.basicItemData.LARGEIMAGE)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(EntryData.getInstance().LASTMODIFIED)
        stringBuffer.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        stringBuffer.append(EntryData.getInstance().TIMECREATED)
        stringBuffer.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        stringBuffer.append(this.basicItemData.PRICE)
        stringBuffer.append(" VARCHAR(20) NOT NULL,")
        stringBuffer.append(this.basicItemData.COMMENT)
        stringBuffer.append(this.sqlTypeStrings.BLOB_NOT_NULL)
        stringBuffer.append(this.basicItemData.CUSTOMS)
        stringBuffer.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        stringBuffer.append(this.basicItemData.DOWNLOADS)
        stringBuffer.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        stringBuffer.append(this.basicItemData.GROUPS)
        stringBuffer.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        stringBuffer.append(this.basicItemData.OPTIONS)
        stringBuffer.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        stringBuffer.append(this.basicItemData.PERMISSIONS)
        stringBuffer.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        stringBuffer.append(this.basicItemData.SPECIALS)
        stringBuffer.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        stringBuffer.append(this.sqlStrings.PRIMARY_KEY)
        stringBuffer.append(this.basicItemData.ID)
        stringBuffer.append(this.sqlStrings.END)
        return stringBuffer.toString()

method createTable*(this: InventoryEntity): string {.base, discardable.} =
        return procCall(AbSqlBean(this).createTable(this.createTableStatement()))

method update*(this: InventoryEntity, updatedValues: HashMap) {.base.} =
        jSuperStatement(procCall(AbSqlBean(this).updateWhere(this.basicItemData.ID, jCastString(updatedValues.get(this.basicItemData.ID)), updatedValues)))

method dropTable*(this: InventoryEntity): string {.discardable.} =
        return procCall(AbSqlBean(this).dropTable())

method deleteWhere*(this: InventoryEntity, key: string, value: string) =
        jSuperStatement(procCall(AbSqlBean(this).deleteWhere(key, value)))

when declared(newInventoryEntityHook0):
    newInventoryEntityHook0 = proc (): AbSqlBean = newInventoryEntity()

