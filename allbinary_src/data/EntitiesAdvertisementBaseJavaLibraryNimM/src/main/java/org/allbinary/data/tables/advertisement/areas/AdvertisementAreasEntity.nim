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
# package org.allbinary.data.tables.advertisement.areas

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/advertisement/area/AdvertisementAreaInterface as AdvertisementAreaInterfaceModule
export AdvertisementAreaInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/communication/sql/AbSqlBean as AbSqlBeanModule
export AbSqlBeanModule
import org/allbinary/data/tables/advertisement/areas/AdvertisementAreasEntityInterface as AdvertisementAreasEntityInterfaceModule
export AdvertisementAreasEntityInterfaceModule

type
    AdvertisementAreasEntity* = ref object of AbSqlBean
        logUtilOfAdvertisementAreasEntity*: LogUtil
        tableNameOfAdvertisementAreasEntity*: string

converter jAsAdvertisementAreasEntityInterface*(value: AdvertisementAreasEntity): AdvertisementAreasEntityInterface = cast[AdvertisementAreasEntityInterface](value)
converter jAsBasicDataTableInterface*(value: AdvertisementAreasEntity): BasicDataTableInterface = cast[BasicDataTableInterface](value)
proc newAdvertisementAreasEntity*(): AdvertisementAreasEntity
proc initAdvertisementAreasEntity*(this: AdvertisementAreasEntity)
method delete*(this: AdvertisementAreasEntity, value: string) {.base.}
method get*(this: AdvertisementAreasEntity, storeName: string): BasicArrayList {.base, discardable.}
method get*(this: AdvertisementAreasEntity, storeName: string, advertisementAreaName: string): AdvertisementAreaInterface {.base, discardable.}
method createTableStatement*(this: AdvertisementAreasEntity): string {.base, discardable.}
method createTable*(this: AdvertisementAreasEntity): string {.base, discardable.}
method update*(this: AdvertisementAreasEntity, updatedValues: HashMap) {.base.}
method dropTable*(this: AdvertisementAreasEntity): string {.discardable.}
method insert*(this: AdvertisementAreasEntity, values: BasicArrayList)

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/business/advertisement/area/AdvertisementArea as AdvertisementAreaModule
export AdvertisementAreaModule
import org/allbinary/business/advertisement/area/AdvertisementAreaData as AdvertisementAreaDataModule
export AdvertisementAreaDataModule
import org/allbinary/business/advertisement/campaign/AdvertisementCampaignData as AdvertisementCampaignDataModule
export AdvertisementCampaignDataModule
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
proc initFieldsAdvertisementAreasEntity(this: AdvertisementAreasEntity) =
    this.logUtilOfAdvertisementAreasEntity = LogUtil.getInstance()
    this.tableNameOfAdvertisementAreasEntity = "advertisements"
    discard

proc initAdvertisementAreasEntity*(this: AdvertisementAreasEntity) =
        initAbSqlBean(this, newUserDbInitInfo())
        this.initFieldsAdvertisementAreasEntity()
        this.setTableName(this.tableNameOfAdvertisementAreasEntity)

proc newAdvertisementAreasEntity*(): AdvertisementAreasEntity =
    result = jnewNamed(AdvertisementAreasEntity(), "org.allbinary.data.tables.advertisement.areas.AdvertisementAreasEntity")
    initAdvertisementAreasEntity(result)

method delete*(this: AdvertisementAreasEntity, value: string) {.base.} =
        try:
            jSuperStatement(procCall(AbSqlBean(this).deleteWhere(EntryData.getInstance().ID, value)))
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfAdvertisementAreasEntity.putF(this.commonStrings.SUCCESS, this, this.commonStrings.delete)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfAdvertisementAreasEntity.put(this.commonStrings.FAILURE, this, this.commonStrings.delete, e)

method get*(this: AdvertisementAreasEntity, storeName: string): BasicArrayList {.base, discardable.} =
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
                if (not jIsNil(hashMap)):
                    vector.add(AdvertisementAreaInterface(JObject(newAdvertisementArea(hashMap))))
        return vector

method get*(this: AdvertisementAreasEntity, storeName: string, advertisementAreaName: string): AdvertisementAreaInterface {.base, discardable.} =
        var keysAndValues: HashMap = StdUtil.getInstance().createHashMap()
        keysAndValues.put(StoreFrontData.getInstance().NAME, storeName)
        keysAndValues.put(AdvertisementAreaData.getInstance().NAME, advertisementAreaName)
        var hashMap: HashMap = procCall(AbSqlBean(this).getRow(keysAndValues))
        if (not jIsNil(hashMap)):
            return AdvertisementAreaInterface(JObject(newAdvertisementArea(hashMap)))
        else:
            return nil

method createTableStatement*(this: AdvertisementAreasEntity): string {.base, discardable.} =
        var advertisementAreaData: AdvertisementAreaData = AdvertisementAreaData.getInstance()
        var stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(this.sqlStrings.CREATE_TABLE)
        stringBuffer.append(this.getTableName())
        stringBuffer.append(this.sqlStrings.START)
        stringBuffer.append(advertisementAreaData.NAME).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(StoreFrontData.getInstance().NAME).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(advertisementAreaData.DESCRIPTION).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(advertisementAreaData.CONSTRAINTS).append(this.sqlTypeStrings.BLOB_NOT_NULL).append(AdvertisementCampaignData.getInstance().NAME).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(EntryData.getInstance().TIMECREATED).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(EntryData.getInstance().LASTMODIFIED).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(this.sqlStrings.PRIMARY_KEY).append(advertisementAreaData.NAME).append(this.sqlStrings.END)
        return stringBuffer.toString()

method createTable*(this: AdvertisementAreasEntity): string {.base, discardable.} =
        var returnStr: string = procCall(AbSqlBean(this).createTable(this.createTableStatement()))
        return returnStr

method update*(this: AdvertisementAreasEntity, updatedValues: HashMap) {.base.} =
        jSuperStatement(procCall(AbSqlBean(this).updateWhere(AdvertisementAreaData.getInstance().NAME, jCastString(updatedValues.get(AdvertisementAreaData.getInstance().NAME)), updatedValues)))

method dropTable*(this: AdvertisementAreasEntity): string {.discardable.} =
        return procCall(AbSqlBean(this).dropTable())

method insert*(this: AdvertisementAreasEntity, values: BasicArrayList) =
        jSuperStatement(procCall(AbSqlBean(this).insert(values)))

when declared(newAdvertisementAreasEntityHook0):
    newAdvertisementAreasEntityHook0 = proc (): AbSqlBean = newAdvertisementAreasEntity()

