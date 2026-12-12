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
# package org.allbinary.data.tables.user.quoterequest

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Integer as IntegerModule
export IntegerModule
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/user/quoterequest/QuoteRequest as QuoteRequestModule
export QuoteRequestModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/communication/sql/AbSqlBean as AbSqlBeanModule
export AbSqlBeanModule
import org/allbinary/data/tables/user/quoterequest/QuoteRequestEntityInterface as QuoteRequestEntityInterfaceModule
export QuoteRequestEntityInterfaceModule

type
    QuoteRequestEntity* = ref object of AbSqlBean
        logUtilOfQuoteRequestEntity*: LogUtil
        tableNameOfQuoteRequestEntity*: string

converter jAsQuoteRequestEntityInterface*(value: QuoteRequestEntity): QuoteRequestEntityInterface = cast[QuoteRequestEntityInterface](value)
converter jAsBasicDataTableInterface*(value: QuoteRequestEntity): BasicDataTableInterface = cast[BasicDataTableInterface](value)
proc newQuoteRequestEntity*(): QuoteRequestEntity
proc initQuoteRequestEntity*(this: QuoteRequestEntity)
method insert*(this: QuoteRequestEntity, values: BasicArrayList)
method get*(this: QuoteRequestEntity, userName: string, id: int32): QuoteRequest {.base, discardable.}
method getIds*(this: QuoteRequestEntity, userName: string): BasicArrayList {.base, discardable.}
method deleteWhere*(this: QuoteRequestEntity, key: string, value: string)
method createTableStatement*(this: QuoteRequestEntity): string {.base, discardable.}
method createTable*(this: QuoteRequestEntity): string {.base, discardable.}
method dropTable*(this: QuoteRequestEntity): string {.discardable.}
method update*(this: QuoteRequestEntity, userName: string, updatedValues: HashMap) {.base.}

import org/allbinary/business/entry/EntryData as EntryDataModule
export EntryDataModule
import org/allbinary/business/init/db/UserDbInitInfo as UserDbInitInfoModule
export UserDbInitInfoModule
import org/allbinary/business/quoterequest/QuoteRequestData as QuoteRequestDataModule
export QuoteRequestDataModule
import org/allbinary/business/user/UserData as UserDataModule
export UserDataModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsQuoteRequestEntity(this: QuoteRequestEntity) =
    this.logUtilOfQuoteRequestEntity = LogUtil.getInstance()
    this.tableNameOfQuoteRequestEntity = "quoterequest"
    discard

proc initQuoteRequestEntity*(this: QuoteRequestEntity) =
        initAbSqlBean(this, newUserDbInitInfo())
        this.initFieldsQuoteRequestEntity()
        this.setTableName(this.tableNameOfQuoteRequestEntity)

proc newQuoteRequestEntity*(): QuoteRequestEntity =
    result = jnewNamed(QuoteRequestEntity(), "org.allbinary.data.tables.user.quoterequest.QuoteRequestEntity")
    initQuoteRequestEntity(result)

method insert*(this: QuoteRequestEntity, values: BasicArrayList) =
        try:
            jSuperStatement(procCall(AbSqlBean(this).insert(values)))
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfQuoteRequestEntity.putF(this.commonStrings.SUCCESS, this, this.INSERT)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfQuoteRequestEntity.put(this.commonStrings.FAILURE, this, this.INSERT, e)

method get*(this: QuoteRequestEntity, userName: string, id: int32): QuoteRequest {.base, discardable.} =
        var row: HashMap = StdUtil.getInstance().createHashMap()
        row.put(UserData.USERNAME, userName)
        row.put(QuoteRequestData.getInstance().ID, jstr(id))
        var quoteRequestHashMap: HashMap = procCall(AbSqlBean(this).getRow(row))
        if (not jIsNil(quoteRequestHashMap)):
            return newQuoteRequest(quoteRequestHashMap)
        else:
            return nil

method getIds*(this: QuoteRequestEntity, userName: string): BasicArrayList {.base, discardable.} =
        return procCall(AbSqlBean(this).getColumnWhere(QuoteRequestData.getInstance().ID, UserData.USERNAME, userName))

method deleteWhere*(this: QuoteRequestEntity, key: string, value: string) =
        try:
            jSuperStatement(procCall(AbSqlBean(this).deleteWhere(key, value)))
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfQuoteRequestEntity.putF(this.commonStrings.SUCCESS, this, "deleteWhere")
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfQuoteRequestEntity.put(this.commonStrings.FAILURE, this, "deleteWhere", e)

method createTableStatement*(this: QuoteRequestEntity): string {.base, discardable.} =
        var quoteRequestData: QuoteRequestData = QuoteRequestData.getInstance()
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(this.sqlStrings.CREATE_TABLE).append(this.tableNameOfQuoteRequestEntity).append(this.sqlStrings.START)
        stringBuffer.append(quoteRequestData.ID).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        stringBuffer.append(UserData.USERNAME)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(quoteRequestData.PROJECT_INFO)
        stringBuffer.append(this.sqlTypeStrings.BLOB_NOT_NULL)
        stringBuffer.append(quoteRequestData.CUSTOMER_COMMENTS)
        stringBuffer.append(this.sqlTypeStrings.BLOB_NOT_NULL)
        stringBuffer.append(quoteRequestData.BUDGET)
        stringBuffer.append(this.sqlTypeStrings.BLOB_NOT_NULL)
        stringBuffer.append(quoteRequestData.TIMEFRAME)
        stringBuffer.append(this.sqlTypeStrings.BLOB_NOT_NULL)
        stringBuffer.append(quoteRequestData.COMMENTS)
        stringBuffer.append(this.sqlTypeStrings.BLOB_NOT_NULL)
        stringBuffer.append(EntryData.getInstance().TIMECREATED)
        stringBuffer.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        stringBuffer.append(EntryData.getInstance().LASTMODIFIED)
        stringBuffer.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        stringBuffer.append(this.sqlStrings.PRIMARY_KEY)
        stringBuffer.append(quoteRequestData.ID)
        stringBuffer.append(this.sqlStrings.END)
        return stringBuffer.toString()

method createTable*(this: QuoteRequestEntity): string {.base, discardable.} =
        return procCall(AbSqlBean(this).createTable(this.createTableStatement()))

method dropTable*(this: QuoteRequestEntity): string {.discardable.} =
        var jresult: string = jNewString(procCall(AbSqlBean(this).dropTable()))
        return jresult

method update*(this: QuoteRequestEntity, userName: string, updatedValues: HashMap) {.base.} =
        jSuperStatement(procCall(AbSqlBean(this).updateWhere(UserData.USERNAME, userName, updatedValues)))

when declared(newQuoteRequestEntityHook0):
    newQuoteRequestEntityHook0 = proc (): AbSqlBean = newQuoteRequestEntity()

