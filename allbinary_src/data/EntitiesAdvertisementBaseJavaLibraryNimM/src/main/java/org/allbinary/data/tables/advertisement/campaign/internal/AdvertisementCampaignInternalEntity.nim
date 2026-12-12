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
# package org.allbinary.data.tables.advertisement.campaign.internal

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/advertisement/campaign/AdvertisementCampaignInterface as AdvertisementCampaignInterfaceModule
export AdvertisementCampaignInterfaceModule
import org/allbinary/business/advertisement/campaign/AdvertisementCampaignsInterface as AdvertisementCampaignsInterfaceModule
export AdvertisementCampaignsInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/communication/sql/AbSqlBean as AbSqlBeanModule
export AbSqlBeanModule
import org/allbinary/data/tables/advertisement/campaign/internal/AdvertisementCampaignInternalEntityInterface as AdvertisementCampaignInternalEntityInterfaceModule
export AdvertisementCampaignInternalEntityInterfaceModule

type
    AdvertisementCampaignInternalEntity* = ref object of AbSqlBean
        logUtilOfAdvertisementCampaignInternalEntity*: LogUtil
        tableNameOfAdvertisementCampaignInternalEntity*: string

converter jAsAdvertisementCampaignInternalEntityInterface*(value: AdvertisementCampaignInternalEntity): AdvertisementCampaignInternalEntityInterface = cast[AdvertisementCampaignInternalEntityInterface](value)
converter jAsBasicDataTableInterface*(value: AdvertisementCampaignInternalEntity): BasicDataTableInterface = cast[BasicDataTableInterface](value)
proc newAdvertisementCampaignInternalEntity*(): AdvertisementCampaignInternalEntity
proc initAdvertisementCampaignInternalEntity*(this: AdvertisementCampaignInternalEntity)
method delete*(this: AdvertisementCampaignInternalEntity, value: string) {.base.}
method getCampaignsInStore*(this: AdvertisementCampaignInternalEntity, storeName: string): AdvertisementCampaignsInterface {.base, discardable.}
method get*(this: AdvertisementCampaignInternalEntity, storeName: string, name: string): AdvertisementCampaignInterface {.base, discardable.}
method update*(this: AdvertisementCampaignInternalEntity, updatedValues: HashMap) {.base.}
method createTableStatement*(this: AdvertisementCampaignInternalEntity): string {.base, discardable.}
method createTable*(this: AdvertisementCampaignInternalEntity): string {.base, discardable.}
method dropTable*(this: AdvertisementCampaignInternalEntity): string {.discardable.}
method insert*(this: AdvertisementCampaignInternalEntity, values: BasicArrayList)

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/business/advertisement/campaign/AdvertisementCampaign as AdvertisementCampaignModule
export AdvertisementCampaignModule
import org/allbinary/business/advertisement/campaign/AdvertisementCampaignData as AdvertisementCampaignDataModule
export AdvertisementCampaignDataModule
import org/allbinary/business/advertisement/campaign/AdvertisementCampaigns as AdvertisementCampaignsModule
export AdvertisementCampaignsModule
import org/allbinary/business/context/modules/storefront/StoreFrontData as StoreFrontDataModule
export StoreFrontDataModule
import org/allbinary/business/entry/EntryData as EntryDataModule
export EntryDataModule
import org/allbinary/business/init/db/UserDbInitInfo as UserDbInitInfoModule
export UserDbInitInfoModule
import org/allbinary/business/time/TimeData as TimeDataModule
export TimeDataModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsAdvertisementCampaignInternalEntity(this: AdvertisementCampaignInternalEntity) =
    this.logUtilOfAdvertisementCampaignInternalEntity = LogUtil.getInstance()
    this.tableNameOfAdvertisementCampaignInternalEntity = "adCampaignInternal"
    discard

proc initAdvertisementCampaignInternalEntity*(this: AdvertisementCampaignInternalEntity) =
        initAbSqlBean(this, newUserDbInitInfo())
        this.initFieldsAdvertisementCampaignInternalEntity()
        this.setTableName(this.tableNameOfAdvertisementCampaignInternalEntity)

proc newAdvertisementCampaignInternalEntity*(): AdvertisementCampaignInternalEntity =
    result = jnewNamed(AdvertisementCampaignInternalEntity(), "org.allbinary.data.tables.advertisement.campaign.internal.AdvertisementCampaignInternalEntity")
    initAdvertisementCampaignInternalEntity(result)

method delete*(this: AdvertisementCampaignInternalEntity, value: string) {.base.} =
        try:
            jSuperStatement(procCall(AbSqlBean(this).deleteWhere(StoreFrontData.getInstance().NAME, value)))
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfAdvertisementCampaignInternalEntity.putF(this.commonStrings.SUCCESS, this, this.commonStrings.delete)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfAdvertisementCampaignInternalEntity.put(this.commonStrings.FAILURE, this, this.commonStrings.delete, e)

method getCampaignsInStore*(this: AdvertisementCampaignInternalEntity, storeName: string): AdvertisementCampaignsInterface {.base, discardable.} =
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
                    vector.add(AdvertisementCampaignInterface(JObject(newAdvertisementCampaign(hashMap))))
        return AdvertisementCampaignsInterface(JObject(newAdvertisementCampaigns(vector)))

method get*(this: AdvertisementCampaignInternalEntity, storeName: string, name: string): AdvertisementCampaignInterface {.base, discardable.} =
        var keysAndValues: HashMap = StdUtil.getInstance().createHashMap()
        keysAndValues.put(StoreFrontData.getInstance().NAME, storeName)
        keysAndValues.put(AdvertisementCampaignData.getInstance().NAME, name)
        var hashMap: HashMap = procCall(AbSqlBean(this).getRow(keysAndValues))
        if (not jIsNil(hashMap)):
            return AdvertisementCampaignInterface(JObject(newAdvertisementCampaign(hashMap)))
        else:
            return nil

method update*(this: AdvertisementCampaignInternalEntity, updatedValues: HashMap) {.base.} =
        jSuperStatement(procCall(AbSqlBean(this).updateWhere(EntryData.getInstance().getInstance().ID, jCastString(updatedValues.get(EntryData.getInstance().getInstance().ID)), updatedValues)))

method createTableStatement*(this: AdvertisementCampaignInternalEntity): string {.base, discardable.} =
        var entryData: EntryData = EntryData.getInstance().getInstance()
        var advertisementCampaignData: AdvertisementCampaignData = AdvertisementCampaignData.getInstance()
        var stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(this.sqlStrings.CREATE_TABLE)
        stringBuffer.append(this.getTableName())
        stringBuffer.append(this.sqlStrings.START)
        stringBuffer.append(entryData.ID).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(StoreFrontData.getInstance().NAME).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(advertisementCampaignData.NAME).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(advertisementCampaignData.DESCRIPTION).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(advertisementCampaignData.CONFIG).append(this.sqlTypeStrings.BLOB_NOT_NULL).append(TimeData.getInstance().START).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(TimeData.getInstance().END).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(entryData.TIMECREATED).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(entryData.LASTMODIFIED).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(this.sqlStrings.PRIMARY_KEY).append(entryData.ID).append(this.sqlStrings.END)
        return stringBuffer.toString()

method createTable*(this: AdvertisementCampaignInternalEntity): string {.base, discardable.} =
        var returnStr: string = procCall(AbSqlBean(this).createTable(this.createTableStatement()))
        return returnStr

method dropTable*(this: AdvertisementCampaignInternalEntity): string {.discardable.} =
        return procCall(AbSqlBean(this).dropTable())

method insert*(this: AdvertisementCampaignInternalEntity, values: BasicArrayList) =
        jSuperStatement(procCall(AbSqlBean(this).insert(values)))

when declared(newAdvertisementCampaignInternalEntityHook0):
    newAdvertisementCampaignInternalEntityHook0 = proc (): AbSqlBean = newAdvertisementCampaignInternalEntity()

