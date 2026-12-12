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
# package org.allbinary.data.tables.advertisement

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/advertisement/AdvertisementInterface as AdvertisementInterfaceModule
export AdvertisementInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/communication/sql/AbSqlBean as AbSqlBeanModule
export AbSqlBeanModule
import org/allbinary/data/tables/advertisement/AdvertisementsEntityInterface as AdvertisementsEntityInterfaceModule
export AdvertisementsEntityInterfaceModule

type
    AdvertisementsEntity* = ref object of AbSqlBean
        logUtilOfAdvertisementsEntity*: LogUtil
        tableNameOfAdvertisementsEntity*: string
        U_INDEX*: string

converter jAsAdvertisementsEntityInterface*(value: AdvertisementsEntity): AdvertisementsEntityInterface = cast[AdvertisementsEntityInterface](value)
converter jAsBasicDataTableInterface*(value: AdvertisementsEntity): BasicDataTableInterface = cast[BasicDataTableInterface](value)
proc newAdvertisementsEntity*(): AdvertisementsEntity
proc initAdvertisementsEntity*(this: AdvertisementsEntity)
method delete*(this: AdvertisementsEntity, value: string) {.base.}
method get*(this: AdvertisementsEntity, storeName: string): BasicArrayList {.base, discardable.}
method get*(this: AdvertisementsEntity, storeName: string, advertismentName: string): AdvertisementInterface {.base, discardable.}
method createTableStatement*(this: AdvertisementsEntity): string {.base, discardable.}
method createTable*(this: AdvertisementsEntity): string {.base, discardable.}
method update*(this: AdvertisementsEntity, updatedValues: HashMap) {.base.}
method dropTable*(this: AdvertisementsEntity): string {.discardable.}
method insert*(this: AdvertisementsEntity, values: BasicArrayList)

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/business/DynamicObjectData as DynamicObjectDataModule
export DynamicObjectDataModule
import org/allbinary/business/advertisement/AdvertisementData as AdvertisementDataModule
export AdvertisementDataModule
import org/allbinary/business/context/modules/storefront/StoreFrontData as StoreFrontDataModule
export StoreFrontDataModule
import org/allbinary/business/entry/EntryData as EntryDataModule
export EntryDataModule
import org/allbinary/business/init/db/UserDbInitInfo as UserDbInitInfoModule
export UserDbInitInfoModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsAdvertisementsEntity(this: AdvertisementsEntity) =
    this.logUtilOfAdvertisementsEntity = LogUtil.getInstance()
    this.tableNameOfAdvertisementsEntity = "advertisements"
    this.U_INDEX = "_index"
    discard

proc initAdvertisementsEntity*(this: AdvertisementsEntity) =
        initAbSqlBean(this, newUserDbInitInfo())
        this.initFieldsAdvertisementsEntity()
        this.setTableName(this.tableNameOfAdvertisementsEntity)

proc newAdvertisementsEntity*(): AdvertisementsEntity =
    result = jnewNamed(AdvertisementsEntity(), "org.allbinary.data.tables.advertisement.AdvertisementsEntity")
    initAdvertisementsEntity(result)

method delete*(this: AdvertisementsEntity, value: string) {.base.} =
        try:
            jSuperStatement(procCall(AbSqlBean(this).deleteWhere(EntryData.getInstance().ID, value)))
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfAdvertisementsEntity.putF(this.commonStrings.SUCCESS, this, this.commonStrings.delete)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfAdvertisementsEntity.put(this.commonStrings.FAILURE, this, this.commonStrings.delete, e)

method get*(this: AdvertisementsEntity, storeName: string): BasicArrayList {.base, discardable.} =
        var keysAndValues: HashMap = StdUtil.getInstance().createHashMap()
        keysAndValues.put(StoreFrontData.getInstance().NAME, storeName)
        var hashMapVector: BasicArrayList = procCall(AbSqlBean(this).getRows(keysAndValues))
        var vector: BasicArrayList = newBasicArrayListD()
        let size: int32 = hashMapVector.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var hashMap: HashMap = HashMap(JObject(hashMapVector.get(index)))
        return vector

method get*(this: AdvertisementsEntity, storeName: string, advertismentName: string): AdvertisementInterface {.base, discardable.} =
        var keysAndValues: HashMap = StdUtil.getInstance().createHashMap()
        keysAndValues.put(StoreFrontData.getInstance().NAME, storeName)
        keysAndValues.put(AdvertisementData.getInstance().NAME, advertismentName)
        var hashMap: HashMap = procCall(AbSqlBean(this).getRow(keysAndValues))
        return nil

method createTableStatement*(this: AdvertisementsEntity): string {.base, discardable.} =
        var advertisementData: AdvertisementData = AdvertisementData.getInstance()
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(this.sqlStrings.CREATE_TABLE)
        stringBuffer.append(this.getTableName()).append(this.sqlStrings.START).append(advertisementData.NAME).append(this.U_INDEX).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(advertisementData.NAME).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(StoreFrontData.getInstance().NAME).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(advertisementData.DESCRIPTION).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(DynamicObjectData.NAME).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(EntryData.getInstance().TIMECREATED).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(EntryData.getInstance().LASTMODIFIED).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(this.sqlStrings.PRIMARY_KEY).append(advertisementData.NAME).append(this.sqlStrings.END)
        return stringBuffer.toString()

method createTable*(this: AdvertisementsEntity): string {.base, discardable.} =
        var returnStr: string = procCall(AbSqlBean(this).createTable(this.createTableStatement()))
        return returnStr

method update*(this: AdvertisementsEntity, updatedValues: HashMap) {.base.} =
        jSuperStatement(procCall(AbSqlBean(this).updateWhere(EntryData.getInstance().ID, jCastString(updatedValues.get(EntryData.getInstance().ID)), updatedValues)))

method dropTable*(this: AdvertisementsEntity): string {.discardable.} =
        return procCall(AbSqlBean(this).dropTable())

method insert*(this: AdvertisementsEntity, values: BasicArrayList) =
        jSuperStatement(procCall(AbSqlBean(this).insert(values)))

when declared(newAdvertisementsEntityHook0):
    newAdvertisementsEntityHook0 = proc (): AbSqlBean = newAdvertisementsEntity()

