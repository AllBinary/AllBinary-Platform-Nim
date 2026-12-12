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
import java/sql/ResultSet as ResultSetModule
export ResultSetModule
import java/sql/ResultSetMetaData as ResultSetMetaDataModule
export ResultSetMetaDataModule
import java/util/HashMap as HashMapModule
export HashMapModule
import java/util/Set as SetModule
export SetModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/init/db/DbConnectionInfo as DbConnectionInfoModule
export DbConnectionInfoModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/communication/sql/AbSqlColumn as AbSqlColumnModule
export AbSqlColumnModule

type
    AbSqlRow* = ref object of AbSqlColumn
        logUtilOfAbSqlRow*: LogUtil
        EQUAL_QUOTE*: string
        ESCAPE_QUOTES*: string
        GET_ROW*: string
        METHOD_GET_ROW*: string
        METHOD_GET_ROWS*: string
        METHOD_GET_ALL_ROWS*: string
        METHOD_UPDATE_WHERE*: string
        METHOD_GET_ROWS_WHERE_BETWEEN*: string
        METHOD_DELETE_WHERE*: string
        ROW_VALUE_LABEL*: string
        ROW_VALUES_LABEL*: string
        NO_RESULTS_IN_RESULT_SET*: string
        COLUMN_NAME_LABEL*: string
        INSERT_END*: string

proc newAbSqlRow*(databaseConnectionInfoInterface: DbConnectionInfo): AbSqlRow
proc initAbSqlRow*(this: AbSqlRow, databaseConnectionInfoInterface: DbConnectionInfo)
method getValue*(this: AbSqlRow, value: string): string {.base, discardable.}
method updateWhere*(this: AbSqlRow, key: string, value: string, updatedKeyValuePairs: HashMap) {.base.}
method updateWhere*(this: AbSqlRow, whereKeyValuePairs: HashMap, updatedKeyValuePairs: HashMap) {.base.}
method deleteWhere*(this: AbSqlRow, key: string, value: string) {.base.}
method deleteWhere*(this: AbSqlRow, keysAndValues: HashMap) {.base.}
method insert*(this: AbSqlRow, values: BasicArrayList) {.base.}
method getRow*(this: AbSqlRow, keysAndValues: HashMap): HashMap {.base, discardable.}
method getRows*(this: AbSqlRow, keysAndValues: HashMap): BasicArrayList {.base, discardable.}
method getRows*(this: AbSqlRow, keysAndValues: HashMap, more: string): BasicArrayList {.base, discardable.}
method getAllRows*(this: AbSqlRow): BasicArrayList {.base, discardable.}
method getRowsWhereBetween*(this: AbSqlRow, whereKeyValuePairs: HashMap, betweenColumn: string, smallest: string, largest: string): BasicArrayList {.base, discardable.}
method getRowsWhereBetween*(this: AbSqlRow, betweenColumn: string, smallest: string, largest: string): BasicArrayList {.base, discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/logic/string/StringValidationUtil as StringValidationUtilModule
export StringValidationUtilModule
import org/allbinary/logic/string/regex/replace/Replace as ReplaceModule
export ReplaceModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsAbSqlRow(this: AbSqlRow) =
    this.logUtilOfAbSqlRow = LogUtil.getInstance()
    this.EQUAL_QUOTE = "=\""
    this.ESCAPE_QUOTES = "\\\""
    this.GET_ROW = "Row Value: "
    this.METHOD_GET_ROW = "getRow()"
    this.METHOD_GET_ROWS = "getRows()"
    this.METHOD_GET_ALL_ROWS = "getAllRows()"
    this.METHOD_UPDATE_WHERE = "updateWhere()"
    this.METHOD_GET_ROWS_WHERE_BETWEEN = "getRowsWhereBetween()"
    this.METHOD_DELETE_WHERE = "deleteWhere()"
    this.ROW_VALUE_LABEL = "Row Value: "
    this.ROW_VALUES_LABEL = "Row Values: "
    this.NO_RESULTS_IN_RESULT_SET = "No Results in ResultSet"
    this.COLUMN_NAME_LABEL = "columnName: "
    this.INSERT_END = "')"
    discard

proc initAbSqlRow*(this: AbSqlRow, databaseConnectionInfoInterface: DbConnectionInfo) =
        initAbSqlColumn(this, databaseConnectionInfoInterface)
        this.initFieldsAbSqlRow()

proc newAbSqlRow*(databaseConnectionInfoInterface: DbConnectionInfo): AbSqlRow =
    result = jnewNamed(AbSqlRow(), "org.allbinary.logic.communication.sql.AbSqlRow")
    initAbSqlRow(result, databaseConnectionInfoInterface)

method getValue*(this: AbSqlRow, value: string): string {.base, discardable.} =
        if StringValidationUtil.getInstance().isEmpty(value):
            return this.stringUtil.EMPTY_STRING
        else:
            return value

method updateWhere*(this: AbSqlRow, key: string, value: string, updatedKeyValuePairs: HashMap) {.base.} =
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(this.sqlStrings.UPDATE)
        stringBuffer.append(this.getTableName())
        stringBuffer.append(this.sqlStrings.SET)
        try:
            let keyArray: JArray[JObject] = updatedKeyValuePairs.keySet().toArray()
            let size: int32 = keyArray.length
            block:
                var i: int32 = 0
                while i < size:
                    defer: i = i +% 1
                    let columnName: string = keyArray[i].toString()
                    stringBuffer.append(this.commonSeps.SPACE)
                    stringBuffer.append(columnName)
                    stringBuffer.append(this.EQUAL_QUOTE)
                    var columnValue: string = jCastString(updatedKeyValuePairs.get(columnName))
                    if (jIsNil(columnValue)):
                        columnValue = this.stringUtil.EMPTY_STRING
                        discard
                    else:
                        columnValue = newReplace(this.sqlStrings.CLOSE_QUOTE, this.ESCAPE_QUOTES).all(columnValue)
                    stringBuffer.append(this.getValue(columnValue))
                    stringBuffer.append(this.sqlStrings.CLOSE_QUOTE)
                    if i < size -% 1:
                        stringBuffer.append(this.commonSeps.COMMA)
            stringBuffer.append(this.sqlStrings.WHERE)
            stringBuffer.append(key)
            stringBuffer.append(this.sqlStrings.EQUAL_QUOTE)
            stringBuffer.append(this.getValue(value))
            stringBuffer.append(this.sqlStrings.CLOSE_QUOTE)
            let sqlStatement: string = stringBuffer.toString()
            this.executeSQLStatement(sqlStatement)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfAbSqlRow.putF(jstr(this.SUCCESS_SQL_STATEMENT) & jstr(sqlStatement), this, this.METHOD_UPDATE_WHERE)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR):
                this.logUtilOfAbSqlRow.put(jstr(this.FAILED_SQL_STATEMENT) & jstr(stringBuffer), this, this.METHOD_UPDATE_WHERE, e)

method updateWhere*(this: AbSqlRow, whereKeyValuePairs: HashMap, updatedKeyValuePairs: HashMap) {.base.} =
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(this.sqlStrings.UPDATE)
        stringBuffer.append(this.getTableName())
        stringBuffer.append(this.sqlStrings.SET)
        try:
            let keyArray: JArray[JObject] = updatedKeyValuePairs.keySet().toArray()
            let size: int32 = keyArray.length
            block:
                var i: int32 = 0
                while i < size:
                    defer: i = i +% 1
                    let columnName: string = keyArray[i].toString()
                    stringBuffer.append(this.commonSeps.SPACE)
                    stringBuffer.append(columnName)
                    stringBuffer.append(this.EQUAL_QUOTE)
                    if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                        this.logUtilOfAbSqlRow.putF(jstr(this.COLUMN_NAME_LABEL) & jstr(columnName), this, this.METHOD_UPDATE_WHERE)
                    var columnValue: string = jCastString(updatedKeyValuePairs.get(columnName))
                    if (jIsNil(columnValue)):
                        columnValue = this.stringUtil.EMPTY_STRING
                        discard
                    else:
                        columnValue = newReplace(this.sqlStrings.CLOSE_QUOTE, this.ESCAPE_QUOTES).all(columnValue)
                    stringBuffer.append(this.getValue(columnValue))
                    stringBuffer.append(this.sqlStrings.CLOSE_QUOTE)
                    if i < size -% 1:
                        stringBuffer.append(this.commonSeps.COMMA)
            stringBuffer.append(this.sqlStrings.WHERE)
            let set: Set = whereKeyValuePairs.keySet()
            let keyArray2: JArray[JObject] = set.toArray()
            let size2: int32 = keyArray2.length
            block:
                var i: int32 = 0
                while i < size2:
                    defer: i = i +% 1
                    let key: string = jCastString(keyArray2[i])
                    let value: string = jCastString(whereKeyValuePairs.get(key))
                    block:
                        stringBuffer.append(key)
                        stringBuffer.append(this.sqlStrings.EQUAL_QUOTE)
                        stringBuffer.append(this.getValue(value))
                        stringBuffer.append(this.sqlStrings.CLOSE_QUOTE)
                        if i < size2 -% 1:
                            stringBuffer.append(this.sqlStrings.AND)
            let sqlStatement: string = stringBuffer.toString()
            this.executeSQLStatement(sqlStatement)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfAbSqlRow.putF(jstr(this.SUCCESS_SQL_STATEMENT) & jstr(sqlStatement), this, this.METHOD_UPDATE_WHERE)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR):
                this.logUtilOfAbSqlRow.put(jstr(this.FAILED_SQL_STATEMENT) & jstr(stringBuffer), this, this.METHOD_UPDATE_WHERE, e)
            raise e

method deleteWhere*(this: AbSqlRow, key: string, value: string) {.base.} =
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(this.sqlStrings.DELETE)
        stringBuffer.append(this.sqlStrings.FROM)
        stringBuffer.append(this.getTableName())
        stringBuffer.append(this.sqlStrings.WHERE)
        stringBuffer.append(key)
        stringBuffer.append(this.sqlStrings.EQUAL_QUOTE)
        stringBuffer.append(value)
        stringBuffer.append(this.sqlStrings.CLOSE_QUOTE)
        try:
            let sqlStatement: string = stringBuffer.toString()
            this.executeSQLStatement(sqlStatement)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfAbSqlRow.putF(jstr(this.SUCCESS_SQL_STATEMENT) & jstr(sqlStatement), this, this.METHOD_DELETE_WHERE)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR):
                this.logUtilOfAbSqlRow.put(jstr(this.FAILED_SQL_STATEMENT) & jstr(stringBuffer.toString()), this, this.METHOD_DELETE_WHERE, e)

method deleteWhere*(this: AbSqlRow, keysAndValues: HashMap) {.base.} =
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(this.sqlStrings.DELETE)
        stringBuffer.append(this.sqlStrings.FROM)
        stringBuffer.append(this.getTableName())
        stringBuffer.append(this.sqlStrings.WHERE)
        try:
            let set: Set = keysAndValues.keySet()
            let keyArray: JArray[JObject] = set.toArray()
            let size: int32 = keyArray.length
            block:
                var i: int32 = 0
                while i < size:
                    defer: i = i +% 1
                    var key: string = jCastString(keyArray[i])
                    var value: string = jNewString(jCastString(keysAndValues.get(key)))
                    stringBuffer.append(key)
                    stringBuffer.append(this.sqlStrings.EQUAL_QUOTE)
                    stringBuffer.append(this.getValue(value))
                    stringBuffer.append(this.sqlStrings.CLOSE_QUOTE)
                    if i < size -% 1:
                        stringBuffer.append(this.sqlStrings.AND)
            let sqlStatement: string = stringBuffer.toString()
            this.executeSQLStatement(sqlStatement)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfAbSqlRow.putF(jstr(this.SUCCESS_SQL_STATEMENT) & jstr(sqlStatement), this, this.METHOD_DELETE_WHERE)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR):
                this.logUtilOfAbSqlRow.put(jstr(this.FAILED_SQL_STATEMENT) & jstr(stringBuffer.toString()), this, this.METHOD_DELETE_WHERE, e)

method insert*(this: AbSqlRow, values: BasicArrayList) {.base.} =
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(this.sqlStrings.INSERT_INTO)
        stringBuffer.append(this.getTableName())
        stringBuffer.append(this.sqlStrings.VALUES)
        try:
            block:
                var i: int32 = 0
                while i < values.size() -% 1:
                    defer: i = i +% 1
                    var value: string = this.getValue(jCastString(values.get(i)))
                    value = newReplace(this.sqlStrings.ESCAPE, this.sqlStrings.DOUBLE_ESCAPE).all(value)
                    stringBuffer.append(value)
                    stringBuffer.append(this.sqlStrings.SINGLE_QUOTE_COMMA_SEP)
            var value: string = this.getValue(jCastString(values.get(values.size() -% 1)))
            value = newReplace(this.sqlStrings.ESCAPE, this.sqlStrings.DOUBLE_ESCAPE).all(value)
            stringBuffer.append(value)
            stringBuffer.append(this.INSERT_END)
            var sqlStatement: string = stringBuffer.toString()
            this.executeSQLStatement(sqlStatement)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfAbSqlRow.putF(jstr(this.SUCCESS_SQL_STATEMENT) & jstr(sqlStatement), this, this.INSERT)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR):
                this.logUtilOfAbSqlRow.put(jstr(this.FAILED_SQL_STATEMENT) & jstr(stringBuffer.toString()), this, this.INSERT, e)

method getRow*(this: AbSqlRow, keysAndValues: HashMap): HashMap {.base, discardable.} =
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(this.sqlStrings.SELECT_ALL_FROM)
        stringBuffer.append(this.getTableName())
        stringBuffer.append(this.sqlStrings.WHERE)
        try:
            var jresult: HashMap = nil
            let set: Set = keysAndValues.keySet()
            let keyArray: JArray[JObject] = set.toArray()
            let size: int32 = keyArray.length
            block:
                var index: int32 = 0
                while index < size:
                    defer: index = index +% 1
                    let key: string = jCastString(keyArray[index])
                    let value: string = jNewString(jCastString(keysAndValues.get(key)))
                    stringBuffer.append(key)
                    stringBuffer.append(this.sqlStrings.EQUAL_QUOTE)
                    stringBuffer.append(this.getValue(value))
                    stringBuffer.append(this.sqlStrings.CLOSE_QUOTE)
                    if index < size -% 1:
                        stringBuffer.append(this.sqlStrings.AND)
            let sqlStatement: string = stringBuffer.toString()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfAbSqlRow.putF(jstr(this.sqlStrings.SQL_STATEMENT_LABEL) & jstr(sqlStatement), this, this.METHOD_GET_ROW)
            let rset: ResultSet = this.executeSQLStatement(sqlStatement)
            let resultSetMetaData: ResultSetMetaData = rset.getMetaData()
            while rset.next():
                jresult = this.stdUtil.createHashMap()
                var columnCount: int32 = resultSetMetaData.getColumnCount()
                block:
                    var index: int32 = 1
                    while index <= columnCount:
                        defer: index = index +% 1
                        var columnName: string = resultSetMetaData.getColumnName(index)
                        var field: string = rset.getString(columnName)
                        jresult.put(columnName, field)
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                    this.logUtilOfAbSqlRow.putF(jstr(this.ROW_VALUE_LABEL) & jstr(jresult.toString()), this, this.METHOD_GET_ROW)
                return jresult
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR):
                this.logUtilOfAbSqlRow.putF(this.NO_RESULTS_IN_RESULT_SET, this, this.METHOD_GET_ROW)
            return nil
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR):
                this.logUtilOfAbSqlRow.put(jstr(this.FAILED_SQL_STATEMENT) & jstr(stringBuffer), this, this.METHOD_GET_ROW, e)
            return nil

method getRows*(this: AbSqlRow, keysAndValues: HashMap): BasicArrayList {.base, discardable.} =
        return this.getRows(keysAndValues, StringUtil.getInstance().EMPTY_STRING)

method getRows*(this: AbSqlRow, keysAndValues: HashMap, more: string): BasicArrayList {.base, discardable.} =
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(this.sqlStrings.SELECT_ALL_FROM)
        stringBuffer.append(this.getTableName())
        stringBuffer.append(this.sqlStrings.WHERE)
        try:
            let rows: BasicArrayList = newBasicArrayListD()
            let set: Set = keysAndValues.keySet()
            let keyArray: JArray[JObject] = set.toArray()
            let size: int32 = keyArray.length
            block:
                var index: int32 = 0
                while index < size:
                    defer: index = index +% 1
                    let key: string = jCastString(keyArray[index])
                    let value: string = jNewString(jCastString(keysAndValues.get(key)))
                    stringBuffer.append(key)
                    stringBuffer.append(this.sqlStrings.EQUAL_QUOTE)
                    stringBuffer.append(this.getValue(value))
                    stringBuffer.append(this.sqlStrings.CLOSE_QUOTE)
                    if index < size -% 1:
                        stringBuffer.append(this.sqlStrings.AND)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfAbSqlRow.putF(jstr(this.sqlStrings.SQL_STATEMENT_LABEL) & jstr(stringBuffer), this, this.METHOD_GET_ROWS)
            stringBuffer.append(more)
            let sqlStatement: string = stringBuffer.toString()
            let rset: ResultSet = this.executeSQLStatement(sqlStatement)
            let resultSetMetaData: ResultSetMetaData = rset.getMetaData()
            while rset.next():
                let jresult: HashMap = this.stdUtil.createHashMap()
                let columnCount: int32 = resultSetMetaData.getColumnCount()
                block:
                    var index: int32 = 1
                    while index <= columnCount:
                        defer: index = index +% 1
                        let columnName: string = resultSetMetaData.getColumnName(index)
                        let field: string = rset.getString(columnName)
                        jresult.put(columnName, field)
                let resultAsString: string = jresult.toString()
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                    this.logUtilOfAbSqlRow.putF(jstr(this.GET_ROW) & jstr(resultAsString), this, this.METHOD_GET_ROWS)
                rows.add(jresult)
            return rows
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR):
                this.logUtilOfAbSqlRow.put(jstr(this.FAILED_SQL_STATEMENT) & jstr(stringBuffer), this, this.METHOD_GET_ROWS, e)
            return nil

method getAllRows*(this: AbSqlRow): BasicArrayList {.base, discardable.} =
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(this.sqlStrings.SELECT_ALL_FROM)
        stringBuffer.append(this.getTableName())
        try:
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfAbSqlRow.putF(jstr(this.sqlStrings.SQL_STATEMENT_LABEL) & jstr(stringBuffer), this, this.METHOD_GET_ALL_ROWS)
            let rows: BasicArrayList = newBasicArrayListD()
            let sqlStatement: string = stringBuffer.toString()
            let rset: ResultSet = this.executeSQLStatement(sqlStatement)
            let resultSetMetaData: ResultSetMetaData = rset.getMetaData()
            while rset.next():
                let jresult: HashMap = this.stdUtil.createHashMap()
                var columnCount: int32 = resultSetMetaData.getColumnCount()
                block:
                    var index: int32 = 1
                    while index <= columnCount:
                        defer: index = index +% 1
                        let columnName: string = resultSetMetaData.getColumnName(index)
                        let field: string = rset.getString(columnName)
                        jresult.put(columnName, field)
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                    this.logUtilOfAbSqlRow.putF(jstr(this.ROW_VALUES_LABEL) & jstr(jresult.toString()), this, this.METHOD_GET_ALL_ROWS)
                rows.add(jresult)
            return rows
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR):
                this.logUtilOfAbSqlRow.put(jstr(this.FAILED_SQL_STATEMENT) & jstr(stringBuffer), this, this.METHOD_GET_ALL_ROWS, e)
            return nil

method getRowsWhereBetween*(this: AbSqlRow, whereKeyValuePairs: HashMap, betweenColumn: string, smallest: string, largest: string): BasicArrayList {.base, discardable.} =
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(this.sqlStrings.SELECT_ALL_FROM)
        stringBuffer.append(this.getTableName())
        try:
            let rows: BasicArrayList = newBasicArrayListD()
            stringBuffer.append(this.sqlStrings.WHERE)
            let set: Set = whereKeyValuePairs.keySet()
            var key: string = ""
            var value: string = ""
            let keyArray: JArray[JObject] = set.toArray()
            let size: int32 = keyArray.length
            block:
                var index: int32 = 0
                while index < size:
                    defer: index = index +% 1
                    key = jCastString(keyArray[index])
                    value = jCastString(whereKeyValuePairs.get(key))
                    stringBuffer.append(key)
                    stringBuffer.append(this.sqlStrings.EQUAL_QUOTE)
                    stringBuffer.append(this.getValue(value))
                    stringBuffer.append(this.sqlStrings.CLOSE_QUOTE)
                    stringBuffer.append(this.sqlStrings.AND)
            stringBuffer.append(betweenColumn)
            stringBuffer.append(this.sqlStrings.MORE_THAN_QUOTE)
            stringBuffer.append(smallest)
            stringBuffer.append(this.sqlStrings.CLOSE_QUOTE)
            stringBuffer.append(this.sqlStrings.AND)
            stringBuffer.append(betweenColumn)
            stringBuffer.append(this.sqlStrings.LESS_THAN_QUOTE)
            stringBuffer.append(largest)
            stringBuffer.append(this.sqlStrings.CLOSE_QUOTE)
            let sqlStatement: string = stringBuffer.toString()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfAbSqlRow.putF(jstr(this.sqlStrings.SQL_STATEMENT_LABEL) & jstr(sqlStatement), this, this.METHOD_GET_ROWS_WHERE_BETWEEN)
            let rset: ResultSet = this.executeSQLStatement(sqlStatement)
            let resultSetMetaData: ResultSetMetaData = rset.getMetaData()
            var jresult: HashMap = nil
            var columnNames: BasicArrayList = nil
            var columnCount: int32 = 0
            var columnName: string = ""
            var field: string = ""
            while rset.next():
                jresult = this.stdUtil.createHashMap()
                columnNames = newBasicArrayListD()
                columnCount = resultSetMetaData.getColumnCount()
                block:
                    var index: int32 = 1
                    while index <= columnCount:
                        defer: index = index +% 1
                        columnName = resultSetMetaData.getColumnName(index)
                        field = rset.getString(columnName)
                        jresult.put(columnName, field)
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                    this.logUtilOfAbSqlRow.putF(jstr(this.ROW_VALUE_LABEL) & jstr(jresult.toString()), this, this.METHOD_GET_ROWS_WHERE_BETWEEN)
                rows.add(jresult)
            return rows
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR):
                this.logUtilOfAbSqlRow.put(jstr(this.FAILED_SQL_STATEMENT) & jstr(stringBuffer), this, this.METHOD_GET_ROWS_WHERE_BETWEEN, e)
            return nil

method getRowsWhereBetween*(this: AbSqlRow, betweenColumn: string, smallest: string, largest: string): BasicArrayList {.base, discardable.} =
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(this.sqlStrings.SELECT_ALL_FROM)
        stringBuffer.append(this.getTableName())
        try:
            let rows: BasicArrayList = newBasicArrayListD()
            stringBuffer.append(this.sqlStrings.WHERE)
            stringBuffer.append(betweenColumn)
            stringBuffer.append(this.sqlStrings.MORE_THAN_QUOTE)
            stringBuffer.append(smallest)
            stringBuffer.append(this.sqlStrings.CLOSE_QUOTE)
            stringBuffer.append(this.sqlStrings.AND)
            stringBuffer.append(betweenColumn)
            stringBuffer.append(this.sqlStrings.LESS_THAN_QUOTE)
            stringBuffer.append(largest)
            stringBuffer.append(this.sqlStrings.CLOSE_QUOTE)
            let sqlStatement: string = stringBuffer.toString()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfAbSqlRow.putF(jstr(this.sqlStrings.SQL_STATEMENT_LABEL) & jstr(sqlStatement), this, this.METHOD_GET_ROWS_WHERE_BETWEEN)
            let rset: ResultSet = this.executeSQLStatement(sqlStatement)
            let resultSetMetaData: ResultSetMetaData = rset.getMetaData()
            var columnName: string = ""
            var field: string = ""
            var jresult: HashMap = nil
            var columnNames: BasicArrayList = nil
            var columnCount: int32 = 0
            while rset.next():
                jresult = this.stdUtil.createHashMap()
                columnNames = newBasicArrayListD()
                columnCount = resultSetMetaData.getColumnCount()
                block:
                    var index: int32 = 1
                    while index <= columnCount:
                        defer: index = index +% 1
                        columnName = resultSetMetaData.getColumnName(index)
                        field = rset.getString(columnName)
                        jresult.put(columnName, field)
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                    this.logUtilOfAbSqlRow.putF(jstr(this.ROW_VALUE_LABEL) & jstr(jresult.toString()), this, this.METHOD_GET_ROWS_WHERE_BETWEEN)
                rows.add(jresult)
            return rows
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR):
                this.logUtilOfAbSqlRow.put(jstr(this.FAILED_SQL_STATEMENT) & jstr(stringBuffer), this, this.METHOD_GET_ROWS_WHERE_BETWEEN, e)
            return nil

when declared(newAbSqlRowHook1):
    newAbSqlRowHook1 = proc (databaseConnectionInfoInterface: DbConnectionInfo): AbSqlColumn = newAbSqlRow(databaseConnectionInfoInterface)

