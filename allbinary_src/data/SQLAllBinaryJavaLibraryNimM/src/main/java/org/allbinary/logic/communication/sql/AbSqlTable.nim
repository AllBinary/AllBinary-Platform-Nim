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
# package org.allbinary.logic.communication.sql

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/business/init/db/DbConnectionInfo as DbConnectionInfoModule
export DbConnectionInfoModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/communication/sql/AbSqlBasic as AbSqlBasicModule
export AbSqlBasicModule

type
    AbSqlTable* = ref object of AbSqlBasic
        logUtilOfAbSqlTable*: LogUtil
        tableName*: string
        METHOD_CREATED_TABLE*: string
        METHOD_DROP_TABLE*: string
        TABLE_CREATION_SUCCESS*: string
        DROPPED_SUCCESS*: string

proc newAbSqlTable*(databaseConnectionInfoInterface: DbConnectionInfo): AbSqlTable
proc initAbSqlTable*(this: AbSqlTable, databaseConnectionInfoInterface: DbConnectionInfo)
method setTableName*(this: AbSqlTable, tableName: string) {.base.}
method getTableName*(this: AbSqlTable): string {.base, discardable.}
method createTable*(this: AbSqlTable, data: string): string {.base, discardable.}
method dropTable*(this: AbSqlTable): string {.base, discardable.}

import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsAbSqlTable(this: AbSqlTable) =
    this.logUtilOfAbSqlTable = LogUtil.getInstance()
    this.tableName = ""
    this.METHOD_CREATED_TABLE = "createTable()"
    this.METHOD_DROP_TABLE = "dropTable()"
    this.TABLE_CREATION_SUCCESS = "Table Creation Successful: "
    this.DROPPED_SUCCESS = " Dropped Successfully"
    discard

proc initAbSqlTable*(this: AbSqlTable, databaseConnectionInfoInterface: DbConnectionInfo) =
        initAbSqlBasic(this, databaseConnectionInfoInterface)
        this.initFieldsAbSqlTable()

proc newAbSqlTable*(databaseConnectionInfoInterface: DbConnectionInfo): AbSqlTable =
    result = jnewNamed(AbSqlTable(), "org.allbinary.logic.communication.sql.AbSqlTable")
    initAbSqlTable(result, databaseConnectionInfoInterface)

method setTableName*(this: AbSqlTable, tableName: string) {.base.} =
        this.tableName = tableName

method getTableName*(this: AbSqlTable): string {.base, discardable.} =
        return this.tableName

method createTable*(this: AbSqlTable, data: string): string {.base, discardable.} =
        try:
            this.executeSQLStatement(data)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfAbSqlTable.putF(jstr(jstr(jstr(this.TABLE_CREATION_SUCCESS) & jstr(this.tableName)) & jstr(" with statement: ")) & jstr(data), this, this.METHOD_CREATED_TABLE)
            return jstr(this.tableName) & jstr(this.sqlStrings.CREATE_RETURN)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR):
                this.logUtilOfAbSqlTable.put(jstr(jstr(jstr("Table Creation Failed: ") & jstr(this.tableName)) & jstr(" with statement: ")) & jstr(data), this, this.METHOD_CREATED_TABLE, e)
            return jstr(jstr("Failed to Create ") & jstr(this.tableName)) & jstr(" table.")

method dropTable*(this: AbSqlTable): string {.base, discardable.} =
        var sqlStatement: string = jstr(this.sqlStrings.DROP_TABLE) & jstr(this.tableName)
        try:
            this.executeSQLStatement(sqlStatement)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfAbSqlTable.putF(jstr(this.SUCCESS_SQL_STATEMENT) & jstr(sqlStatement), this, this.METHOD_DROP_TABLE)
            return jstr(this.tableName) & jstr(this.DROPPED_SUCCESS)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR):
                this.logUtilOfAbSqlTable.put(jstr(this.FAILED_SQL_STATEMENT) & jstr(sqlStatement), this, this.METHOD_DROP_TABLE, e)
            return jstr(jstr("Failed to Drop ") & jstr(this.tableName)) & jstr(" table.")

when declared(newAbSqlTableHook1):
    newAbSqlTableHook1 = proc (databaseConnectionInfoInterface: DbConnectionInfo): AbSqlBasic = newAbSqlTable(databaseConnectionInfoInterface)

