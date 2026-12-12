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
# package org.allbinary.data.tables.advertisement.sales

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/communication/sql/AbSqlBean as AbSqlBeanModule
export AbSqlBeanModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/data/tables/advertisement/sales/AffiliateSalesEntityInterface as AffiliateSalesEntityInterfaceModule
export AffiliateSalesEntityInterfaceModule

type
    AffiliateSalesEntity* = ref object of AbSqlBean
        logUtilOfAffiliateSalesEntity*: LogUtil
        tableNameOfAffiliateSalesEntity*: string

converter jAsAffiliateSalesEntityInterface*(value: AffiliateSalesEntity): AffiliateSalesEntityInterface = cast[AffiliateSalesEntityInterface](value)
converter jAsBasicDataTableInterface*(value: AffiliateSalesEntity): BasicDataTableInterface = cast[BasicDataTableInterface](value)
proc newAffiliateSalesEntity*(): AffiliateSalesEntity
proc initAffiliateSalesEntity*(this: AffiliateSalesEntity)
method delete*(this: AffiliateSalesEntity, value: string) {.base.}
method createTableStatement*(this: AffiliateSalesEntity): string {.base, discardable.}
method createTable*(this: AffiliateSalesEntity): string {.base, discardable.}
method update*(this: AffiliateSalesEntity, updatedValues: HashMap) {.base.}
method dropTable*(this: AffiliateSalesEntity): string {.discardable.}
method insert*(this: AffiliateSalesEntity, values: BasicArrayList)

import org/allbinary/business/DynamicObjectData as DynamicObjectDataModule
export DynamicObjectDataModule
import org/allbinary/business/context/modules/storefront/StoreFrontData as StoreFrontDataModule
export StoreFrontDataModule
import org/allbinary/business/entry/EntryData as EntryDataModule
export EntryDataModule
import org/allbinary/business/init/db/UserDbInitInfo as UserDbInitInfoModule
export UserDbInitInfoModule
import org/allbinary/business/user/group/GroupData as GroupDataModule
export GroupDataModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsAffiliateSalesEntity(this: AffiliateSalesEntity) =
    this.logUtilOfAffiliateSalesEntity = LogUtil.getInstance()
    this.tableNameOfAffiliateSalesEntity = "affiliate"
    discard

proc initAffiliateSalesEntity*(this: AffiliateSalesEntity) =
        initAbSqlBean(this, newUserDbInitInfo())
        this.initFieldsAffiliateSalesEntity()
        this.setTableName(this.tableNameOfAffiliateSalesEntity)

proc newAffiliateSalesEntity*(): AffiliateSalesEntity =
    result = jnewNamed(AffiliateSalesEntity(), "org.allbinary.data.tables.advertisement.sales.AffiliateSalesEntity")
    initAffiliateSalesEntity(result)

method delete*(this: AffiliateSalesEntity, value: string) {.base.} =
        try:
            jSuperStatement(procCall(AbSqlBean(this).deleteWhere(StoreFrontData.getInstance().NAME, value)))
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfAffiliateSalesEntity.putF(this.commonStrings.SUCCESS, this, this.commonStrings.delete)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfAffiliateSalesEntity.put(this.commonStrings.FAILURE, this, this.commonStrings.delete, e)

method createTableStatement*(this: AffiliateSalesEntity): string {.base, discardable.} =
        var entryData: EntryData = EntryData.getInstance()
        var stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(this.sqlStrings.CREATE_TABLE)
        stringBuffer.append(this.getTableName())
        stringBuffer.append(this.sqlStrings.START)
        stringBuffer.append(entryData.ID).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(StoreFrontData.getInstance().NAME).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(GroupData.NAME).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(DynamicObjectData.NAME).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(entryData.TIMECREATED).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(entryData.LASTMODIFIED).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(this.sqlStrings.PRIMARY_KEY).append(entryData.ID).append(this.sqlStrings.END)
        return stringBuffer.toString()

method createTable*(this: AffiliateSalesEntity): string {.base, discardable.} =
        var returnStr: string = procCall(AbSqlBean(this).createTable(this.createTableStatement()))
        return returnStr

method update*(this: AffiliateSalesEntity, updatedValues: HashMap) {.base.} =
        jSuperStatement(procCall(AbSqlBean(this).updateWhere(EntryData.getInstance().ID, jCastString(updatedValues.get(EntryData.getInstance().ID)), updatedValues)))

method dropTable*(this: AffiliateSalesEntity): string {.discardable.} =
        return procCall(AbSqlBean(this).dropTable())

method insert*(this: AffiliateSalesEntity, values: BasicArrayList) =
        jSuperStatement(procCall(AbSqlBean(this).insert(values)))

when declared(newAffiliateSalesEntityHook0):
    newAffiliateSalesEntityHook0 = proc (): AbSqlBean = newAffiliateSalesEntity()

