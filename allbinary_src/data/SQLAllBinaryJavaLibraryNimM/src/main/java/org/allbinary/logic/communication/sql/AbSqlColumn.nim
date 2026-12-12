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
import java/lang/Integer as IntegerModule
export IntegerModule
import java/sql/ResultSet as ResultSetModule
export ResultSetModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/init/db/DbConnectionInfo as DbConnectionInfoModule
export DbConnectionInfoModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/communication/sql/AbSqlTable as AbSqlTableModule
export AbSqlTableModule

type
    AbSqlColumn* = ref object of AbSqlTable
        logUtilOfAbSqlColumn*: LogUtil
        LARGEST_INT_VALUE_IN_COLUMN*: string
        METHOD_GET_LARGETS_INTEGER_IN_COLUMN*: string
        METHOD_GET_COLUMN*: string
        METHOD_GET_COLUMN_WHERE*: string
        INVALID_RESULT*: string

proc newAbSqlColumn*(databaseConnectionInfoInterface: DbConnectionInfo): AbSqlColumn
proc initAbSqlColumn*(this: AbSqlColumn, databaseConnectionInfoInterface: DbConnectionInfo)
method getLargestIntegerInColumnWhere*(this: AbSqlColumn, columnName: string, key: string, value: string): string {.base, discardable.}
method getColumn*(this: AbSqlColumn, columnName: string): BasicArrayList {.base, discardable.}
method getColumnWhere*(this: AbSqlColumn, columnName: string, key: string, value: string): BasicArrayList {.base, discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsAbSqlColumn(this: AbSqlColumn) =
    this.logUtilOfAbSqlColumn = LogUtil.getInstance()
    this.LARGEST_INT_VALUE_IN_COLUMN = "\nLargest Int Value in column: "
    this.METHOD_GET_LARGETS_INTEGER_IN_COLUMN = "getLargestIntegerInColumn"
    this.METHOD_GET_COLUMN = "getColumn"
    this.METHOD_GET_COLUMN_WHERE = "getColumnWhere"
    this.INVALID_RESULT = "-1"
    discard

proc initAbSqlColumn*(this: AbSqlColumn, databaseConnectionInfoInterface: DbConnectionInfo) =
        initAbSqlTable(this, databaseConnectionInfoInterface)
        this.initFieldsAbSqlColumn()

proc newAbSqlColumn*(databaseConnectionInfoInterface: DbConnectionInfo): AbSqlColumn =
    result = jnewNamed(AbSqlColumn(), "org.allbinary.logic.communication.sql.AbSqlColumn")
    initAbSqlColumn(result, databaseConnectionInfoInterface)

method getLargestIntegerInColumnWhere*(this: AbSqlColumn, columnName: string, key: string, value: string): string {.base, discardable.} =
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(this.sqlStrings.SELECT)
        stringBuffer.append(columnName)
        stringBuffer.append(this.sqlStrings.FROM)
        stringBuffer.append(this.getTableName())
        stringBuffer.append(this.sqlStrings.WHERE)
        stringBuffer.append(key)
        stringBuffer.append(this.sqlStrings.EQUAL_QUOTE)
        stringBuffer.append(value)
        stringBuffer.append(this.sqlStrings.CLOSE_QUOTE)
        let sqlStatement: string = stringBuffer.toString()
        try:
            var largest: int32 = 0
            let rset: ResultSet = this.executeSQLStatement(sqlStatement)
            while rset.next():
                var intValue: int32 = rset.getInt(columnName)
                if intValue > largest:
                    largest = intValue
            var largestAsString: string = largest.toString()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                stringBuffer.delete(0, stringBuffer.length())
                stringBuffer.append(this.sqlStrings.SQL_STATEMENT_LABEL)
                stringBuffer.append(sqlStatement)
                stringBuffer.append(this.LARGEST_INT_VALUE_IN_COLUMN)
                stringBuffer.append(largestAsString)
                this.logUtilOfAbSqlColumn.putF(stringBuffer.toString(), this, this.METHOD_GET_LARGETS_INTEGER_IN_COLUMN)
            return largestAsString
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR):
                this.logUtilOfAbSqlColumn.put(jstr(this.FAILED_SQL_STATEMENT) & jstr(sqlStatement), this, this.METHOD_GET_LARGETS_INTEGER_IN_COLUMN, e)
            return this.INVALID_RESULT

method getColumn*(this: AbSqlColumn, columnName: string): BasicArrayList {.base, discardable.} =
        let column: BasicArrayList = newBasicArrayListD()
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(this.sqlStrings.SELECT)
        stringBuffer.append(columnName)
        stringBuffer.append(this.sqlStrings.FROM)
        stringBuffer.append(this.getTableName())
        let sqlStatement: string = stringBuffer.toString()
        try:
            let rset: ResultSet = this.executeSQLStatement(sqlStatement)
            while rset.next():
                var field: string = rset.getObject(columnName).toString()
                column.add(field)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                stringBuffer.delete(0, stringBuffer.length())
                stringBuffer.append(this.sqlStrings.SQL_STATEMENT_LABEL)
                stringBuffer.append(sqlStatement)
                stringBuffer.append(this.sqlStrings.COLUMN_VALUE)
                stringBuffer.append(column.toString())
                this.logUtilOfAbSqlColumn.putF(stringBuffer.toString(), this, this.METHOD_GET_COLUMN)
            return column
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR):
                this.logUtilOfAbSqlColumn.put(jstr(this.FAILED_SQL_STATEMENT) & jstr(sqlStatement), this, this.METHOD_GET_COLUMN, e)
            return column

method getColumnWhere*(this: AbSqlColumn, columnName: string, key: string, value: string): BasicArrayList {.base, discardable.} =
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(this.sqlStrings.SELECT)
        stringBuffer.append(columnName)
        stringBuffer.append(this.sqlStrings.FROM)
        stringBuffer.append(this.getTableName())
        stringBuffer.append(this.sqlStrings.WHERE)
        stringBuffer.append(key)
        stringBuffer.append(this.sqlStrings.EQUAL_QUOTE)
        stringBuffer.append(value)
        stringBuffer.append(this.sqlStrings.CLOSE_QUOTE)
        let sqlStatement: string = stringBuffer.toString()
        var column: BasicArrayList = newBasicArrayListD()
        var rset: ResultSet = nil
        var field: string = ""
        try:
            rset = this.executeSQLStatement(sqlStatement)
            while rset.next():
                field = rset.getObject(columnName).toString()
                column.add(field)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                stringBuffer.delete(0, stringBuffer.length())
                stringBuffer.append(this.sqlStrings.SQL_STATEMENT_LABEL)
                stringBuffer.append(sqlStatement)
                stringBuffer.append(this.sqlStrings.COLUMN_VALUE)
                stringBuffer.append(column.toString())
                this.logUtilOfAbSqlColumn.putF(stringBuffer.toString(), this, this.METHOD_GET_COLUMN_WHERE)
            return column
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR):
                this.logUtilOfAbSqlColumn.put(jstr(this.FAILED_SQL_STATEMENT) & jstr(sqlStatement), this, this.METHOD_GET_COLUMN_WHERE, e)
            return column

when declared(newAbSqlColumnHook1):
    newAbSqlColumnHook1 = proc (databaseConnectionInfoInterface: DbConnectionInfo): AbSqlTable = newAbSqlColumn(databaseConnectionInfoInterface)

