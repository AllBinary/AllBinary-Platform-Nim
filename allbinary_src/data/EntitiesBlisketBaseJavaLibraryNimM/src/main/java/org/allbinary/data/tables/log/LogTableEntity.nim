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
# package org.allbinary.data.tables.log

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/communication/sql/AbSqlBean as AbSqlBeanModule
export AbSqlBeanModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/data/tables/log/LogTableEntityInterface as LogTableEntityInterfaceModule
export LogTableEntityInterfaceModule

type
    LogTableEntity* = ref object of AbSqlBean
        tableNameOfLogTableEntity*: string

converter jAsLogTableEntityInterface*(value: LogTableEntity): LogTableEntityInterface = cast[LogTableEntityInterface](value)
converter jAsBasicDataTableInterface*(value: LogTableEntity): BasicDataTableInterface = cast[BasicDataTableInterface](value)
proc newLogTableEntity*(): LogTableEntity
proc initLogTableEntity*(this: LogTableEntity)
method createTableStatement*(this: LogTableEntity): string {.base, discardable.}
method createTable*(this: LogTableEntity): string {.base, discardable.}
method deleteWhere*(this: LogTableEntity, key: string, value: string)
method insert*(this: LogTableEntity, values: BasicArrayList)
method dropTable*(this: LogTableEntity): string {.discardable.}

import org/allbinary/business/entry/EntryData as EntryDataModule
export EntryDataModule
import org/allbinary/business/init/db/LogDbInitInfo as LogDbInitInfoModule
export LogDbInitInfoModule
import org/allbinary/logic/communication/http/request/AbeHttpRequestInfoData as AbeHttpRequestInfoDataModule
export AbeHttpRequestInfoDataModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule


# Java field initializers run after the base initializer
proc initFieldsLogTableEntity(this: LogTableEntity) =
    this.tableNameOfLogTableEntity = "log"
    discard

proc initLogTableEntity*(this: LogTableEntity) =
        initAbSqlBean(this, newLogDbInitInfo())
        this.initFieldsLogTableEntity()
        this.setTableName(this.tableNameOfLogTableEntity)

proc newLogTableEntity*(): LogTableEntity =
    result = jnewNamed(LogTableEntity(), "org.allbinary.data.tables.log.LogTableEntity")
    initLogTableEntity(result)

method createTableStatement*(this: LogTableEntity): string {.base, discardable.} =
        let abeHttpRequestInfoData: AbeHttpRequestInfoData = AbeHttpRequestInfoData.getInstance()
        var stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(this.sqlStrings.CREATE_TABLE).append(this.tableNameOfLogTableEntity).append(this.sqlStrings.START).append(this.sqlStrings.ID).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(abeHttpRequestInfoData.HTTP_USER_AGENT).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(abeHttpRequestInfoData.REMOTE_HOST).append(this.sqlTypeStrings.MAX_CHAR_COLUMN).append(abeHttpRequestInfoData.REMOTE_ADDRESS).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(abeHttpRequestInfoData.REQUEST_FILE_PATH).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(abeHttpRequestInfoData.REMOTE_PORT).append(this.sqlTypeStrings.MAX_INT_UNSIGNED_NOT_NULL).append(EntryData.getInstance().TIMECREATED).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(this.sqlStrings.PRIMARY_KEY).append(this.sqlStrings.ID).append(this.sqlStrings.END)
        return stringBuffer.toString()

method createTable*(this: LogTableEntity): string {.base, discardable.} =
        return procCall(AbSqlBean(this).createTable(this.createTableStatement()))

method deleteWhere*(this: LogTableEntity, key: string, value: string) =
        jSuperStatement(procCall(AbSqlBean(this).deleteWhere(key, value)))

method insert*(this: LogTableEntity, values: BasicArrayList) =
        jSuperStatement(procCall(AbSqlBean(this).insert(values)))

method dropTable*(this: LogTableEntity): string {.discardable.} =
        return procCall(AbSqlBean(this).dropTable())

when declared(newLogTableEntityHook0):
    newLogTableEntityHook0 = proc (): AbSqlBean = newLogTableEntity()

