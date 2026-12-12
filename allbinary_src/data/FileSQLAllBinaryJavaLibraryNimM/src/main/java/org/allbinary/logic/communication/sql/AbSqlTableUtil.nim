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
import java/lang/Long as LongModule
export LongModule
import java/sql/ResultSet as ResultSetModule
export ResultSetModule
import java/sql/ResultSetMetaData as ResultSetMetaDataModule
export ResultSetMetaDataModule
import java/util/Calendar as CalendarModule
export CalendarModule
import org/allbinary/business/installer/Portion as PortionModule
export PortionModule
import org/allbinary/logic/io/path/AbPath as AbPathModule
export AbPathModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import java/io/OutputStream as OutputStreamModule
export OutputStreamModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/logic/communication/sql/SqlStrings as SqlStringsModule
export SqlStringsModule
import org/allbinary/logic/communication/sql/AbSqlTable as AbSqlTableModule
export AbSqlTableModule

type
    AbSqlTableUtil* = ref object of JObject
        logUtil*: LogUtil
        EXTENSION*: string
        END*: string
        SAVING_BACKUP_PATH*: string
        FILE_LABEL*: string
        METHOD_RESTORE_TABLE*: string
        METHOD_BACKUP_TABLE*: string
        METHOD_BACKUP_FILE*: string
        METHOD_GET_OUTPUT_STREAM*: string
        TABLE_CREATION_SUCCESS*: string
        DROPPED_SUCCESS*: string
        SAVING*: string
        APPENDING*: string
        TABLE_LABEL*: string
        BACKUP_SUCCESS*: string
        ERROR_CREATING*: string
        TOTAL_LABEL*: string
        SECTION_LABEL*: string
        DASH*: string
        PORTION_RESTORED*: string
        specialCharArray*: JArray[uint16]
        NEW_LINE*: string
        stringUtil*: StringUtil
        commonStrings*: CommonStrings
        commonSeps*: CommonSeps
        sqlStrings*: SqlStrings

proc newAbSqlTableUtil*(): AbSqlTableUtil
proc getInstance*(t: typedesc[AbSqlTableUtil]): AbSqlTableUtil {.discardable.}
method getOutputStream*(this: AbSqlTableUtil, backupPath: string, tableName: string): OutputStream {.base, discardable.}
method backupFile*(this: AbSqlTableUtil, path: AbPath, backupPath: string, tableName: string): bool {.base, discardable.}
method convertNewLines*(this: AbSqlTableUtil, value: string): string {.base, discardable.}
method backupTable*(this: AbSqlTableUtil, abSqlTable: AbSqlTable): string {.base, discardable.}
method restoreTable*(this: AbSqlTableUtil, abSqlTable: AbSqlTable, portion: Portion): string {.base, discardable.}

import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/io/AbFileOutputStream as AbFileOutputStreamModule
export AbFileOutputStreamModule
import org/allbinary/logic/io/BufferedLineReader as BufferedLineReaderModule
export BufferedLineReaderModule
import org/allbinary/logic/io/StreamUtil as StreamUtilModule
export StreamUtilModule
import org/allbinary/logic/io/file/AbFile as AbFileModule
export AbFileModule
import org/allbinary/logic/io/file/FileUtil as FileUtilModule
export FileUtilModule
import org/allbinary/logic/io/file/directory/Directory as DirectoryModule
export DirectoryModule
import org/allbinary/logic/io/path/AbPathData as AbPathDataModule
export AbPathDataModule
import org/allbinary/globals/PATH_GLOBALS as PATH_GLOBALSModule
export PATH_GLOBALSModule
import org/allbinary/globals/URLGLOBALS as URLGLOBALSModule
export URLGLOBALSModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule

var AbSqlTableUtil_instanceValue: AbSqlTableUtil
var AbSqlTableUtil_instanceSet = false
var AbSqlTableUtil_instanceFailed = false
proc instance*(t: typedesc[AbSqlTableUtil]): AbSqlTableUtil =
    if not AbSqlTableUtil_instanceSet:
        AbSqlTableUtil_instanceSet = true
        try:
            AbSqlTableUtil_instanceValue = newAbSqlTableUtil()
        except JException:
            AbSqlTableUtil_instanceFailed = true
            raise
    elif AbSqlTableUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AbSqlTableUtil")
    AbSqlTableUtil_instanceValue


# Java field initializers run after the base initializer
proc initFieldsAbSqlTableUtil(this: AbSqlTableUtil) =
    this.logUtil = LogUtil.getInstance()
    this.EXTENSION = ".adb"
    this.END = "')\n"
    this.SAVING_BACKUP_PATH = "Saving Backup: Path: "
    this.FILE_LABEL = " File: "
    this.METHOD_RESTORE_TABLE = "restoreTable()"
    this.METHOD_BACKUP_TABLE = "backupTable()"
    this.METHOD_BACKUP_FILE = "backupFile()"
    this.METHOD_GET_OUTPUT_STREAM = "getOutputStream()"
    this.TABLE_CREATION_SUCCESS = "Table Creation Successful: "
    this.DROPPED_SUCCESS = " Dropped Successfully"
    this.SAVING = "Saving: "
    this.APPENDING = "Appending: "
    this.TABLE_LABEL = "Table: "
    this.BACKUP_SUCCESS = " Backup Success"
    this.ERROR_CREATING = "Error Creating: "
    this.TOTAL_LABEL = " Total: "
    this.SECTION_LABEL = " Section: "
    this.DASH = " - "
    this.PORTION_RESTORED = " Portion Restored"
    this.specialCharArray = newJArrayFrom[uint16]([uint16(ord('\n')), uint16(ord('\f')), uint16(ord('\r'))])
    this.NEW_LINE = "\\n"
    this.stringUtil = StringUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    this.commonSeps = CommonSeps.getInstance()
    this.sqlStrings = SqlStrings.getInstance()
    discard

proc initAbSqlTableUtil*(this: AbSqlTableUtil) =
    this.initFieldsAbSqlTableUtil()

proc newAbSqlTableUtil*(): AbSqlTableUtil =
    result = jnewNamed(AbSqlTableUtil(), "org.allbinary.logic.communication.sql.AbSqlTableUtil")
    initAbSqlTableUtil(result)

proc getInstance*(t: typedesc[AbSqlTableUtil]): AbSqlTableUtil {.discardable.} =
        return AbSqlTableUtil.instance

method getOutputStream*(this: AbSqlTableUtil, backupPath: string, tableName: string): OutputStream {.base, discardable.} =
        try:
            var fileName: string = jstr(tableName) & jstr(this.EXTENSION)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtil.putF(jstr(this.SAVING) & jstr(tableName), this, this.METHOD_GET_OUTPUT_STREAM)
            var backupFilePath: AbPath = newAbPath(backupPath, fileName)
            var backupFile: AbFile = AbFile.createAbFile(backupFilePath)
            if backupFile.exists():
                this.backupFile(backupFilePath, backupPath, tableName)
                backupFile.delete()
            backupFile.createNewFile()
            var outputStream: OutputStream = newAbFileOutputStream(backupFile)
            return outputStream
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR):
                this.logUtil.put("Create File", this, this.METHOD_GET_OUTPUT_STREAM, e)
            return nil

method backupFile*(this: AbSqlTableUtil, path: AbPath, backupPath: string, tableName: string): bool {.base, discardable.} =
        try:
            var calendar: Calendar = Calendar.getInstance()
            var timeLong: int64 = calendar.getTimeInMillis()
            var time: string = timeLong.toString()
            let stringBuffer: StringMaker = newStringMaker()
            var fileName: string = jstr(tableName) & jstr(this.EXTENSION)
            stringBuffer.append(backupPath)
            stringBuffer.append(AbPathData.getInstance().SEPARATOR)
            stringBuffer.append(time)
            var backupAbPath: AbPath = newAbPath(stringBuffer.toString())
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                stringBuffer.delete(0, stringBuffer.length())
                stringBuffer.append(this.SAVING_BACKUP_PATH)
                stringBuffer.append(backupAbPath.toFileSystemString())
                stringBuffer.append(this.FILE_LABEL)
                stringBuffer.append(fileName)
                this.logUtil.putF(stringBuffer.toString(), this, this.METHOD_BACKUP_FILE)
            Directory.create(backupAbPath)
            var backupFileBak: AbFile = AbFile.createAbFile(backupAbPath.toFileSystemString())
            backupFileBak.createNewFile()
            FileUtil.getInstance().copy(path, backupAbPath)
            return true
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.METHOD_BACKUP_FILE, e)
            return false

method convertNewLines*(this: AbSqlTableUtil, value: string): string {.base, discardable.} =
        var stringBuffer: StringMaker = newStringMaker()
        var index: int32 = 0
        var lastIndex: int32 = 0
        while index < jLength(value):
            index = jIndexOf(value, this.specialCharArray[0], lastIndex)
            if index != -1:
                var nextLine: string = jSubstring(value, lastIndex, index -% 1)
                stringBuffer.append(nextLine)
                stringBuffer.append(this.NEW_LINE)
                lastIndex = index +% 1
                discard
            else:
                break
        if lastIndex < jLength(value):
            stringBuffer.append(jSubstring(value, lastIndex, jLength(value)))
        return stringBuffer.toString()

method backupTable*(this: AbSqlTableUtil, abSqlTable: AbSqlTable): string {.base, discardable.} =
        let tableName: string = abSqlTable.getTableName()
        try:
            var count: int32 = 0
            var sqlStatement: string = jstr(this.sqlStrings.SELECT_ALL_FROM) & jstr(tableName)
            var path: string = jstr(URLGLOBALS.getMainPath()) & jstr(PATH_GLOBALS.getInstance().BACKUP_PATH)
            if (not Directory.create(newAbPath(path))):
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                    this.logUtil.putF(jstr(this.ERROR_CREATING) & jstr(path), this, this.METHOD_BACKUP_TABLE)
            var rset: ResultSet = abSqlTable.executeSQLStatement(sqlStatement)
            var rsmd: ResultSetMetaData = rset.getMetaData()
            var colNum: int32 = rsmd.getColumnCount()
            let QUERY_START: string = newStringBuilder().append(this.sqlStrings.INSERT_INTO).append(tableName).append(this.sqlStrings.VALUES).toString()
            var stringBuffer: StringMaker = newStringMaker()
            var outputStream: OutputStream = this.getOutputStream(path, tableName)
            while rset.next():
                stringBuffer.delete(0, stringBuffer.length())
                stringBuffer.append(QUERY_START)
                block:
                    var i: int32 = 1
                    while i < colNum:
                        defer: i = i +% 1
                        var value: string = rset.getString(i)
                        stringBuffer.append(this.convertNewLines(value))
                        stringBuffer.append(this.sqlStrings.SINGLE_QUOTE_COMMA_SEP)
                stringBuffer.append(rset.getString(colNum))
                stringBuffer.append(this.END)
                var sqlStatementLine: string = stringBuffer.toString()
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                    this.logUtil.putF(jstr(this.APPENDING) & jstr(sqlStatementLine), this, this.METHOD_BACKUP_TABLE)
                outputStream.write(jGetBytes(sqlStatementLine))
            StreamUtil.getInstance().close(outputStream)
            return jstr(jstr(this.TABLE_LABEL) & jstr(tableName)) & jstr(this.BACKUP_SUCCESS)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR):
                this.logUtil.put("Backup Table Failed\nSQL Statement", this, this.METHOD_BACKUP_TABLE, e)
            return jstr(jstr(this.TABLE_LABEL) & jstr(tableName)) & jstr(" Backup Failed")

method restoreTable*(this: AbSqlTableUtil, abSqlTable: AbSqlTable, portion: Portion): string {.base, discardable.} =
        let tableName: string = abSqlTable.getTableName()
        try:
            var path: string = jstr(URLGLOBALS.getMainPath()) & jstr(PATH_GLOBALS.getInstance().BACKUP_PATH)
            var current: int32 = portion.getCurrent().intValue()
            if current == 0:
                if Directory.create(newAbPath(path)):
                    if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                        this.logUtil.putF(jstr(this.ERROR_CREATING) & jstr(path), this, this.METHOD_RESTORE_TABLE)
            var backupFile: AbFile = AbFile.createAbFile(path, jstr(tableName) & jstr(this.EXTENSION))
            var bufferedLineReader: BufferedLineReader = newBufferedLineReader(backupFile)
            var size: int64 = bufferedLineReader.getSize()
            var section: int64 = size div portion.getTotal().intValue() +% 1
            var start: int64 = section *% int64(current)
            var `end`: int64 = start +% section
            if `end` > size:
                `end` = size
            let stringBuffer: StringMaker = newStringMaker()
            stringBuffer.append(this.TOTAL_LABEL)
            stringBuffer.append(size)
            stringBuffer.append(this.SECTION_LABEL)
            stringBuffer.append(start)
            stringBuffer.append(this.DASH)
            stringBuffer.append(`end`)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtil.putF(stringBuffer.toString(), this, this.METHOD_RESTORE_TABLE)
            bufferedLineReader.readUpToLines(start)
            var line: string = this.stringUtil.EMPTY_STRING
            while int64(bufferedLineReader.getCurrent()) < `end` and bufferedLineReader.ready():
                line = bufferedLineReader.readLine()
                if jLength(line) > 1:
                    abSqlTable.executeSQLStatement(line)
            stringBuffer.append(this.commonSeps.SPACE)
            stringBuffer.append(this.TABLE_LABEL)
            stringBuffer.append(tableName)
            stringBuffer.append(this.PORTION_RESTORED)
            return stringBuffer.toString()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR):
                this.logUtil.put("Restore Table Failed\nSQL Statement", this, this.METHOD_RESTORE_TABLE, e)
            var stringBuffer: StringMaker = newStringMaker()
            stringBuffer.append(this.TABLE_LABEL)
            stringBuffer.append(tableName)
            stringBuffer.append(" Restoration Failed")
            return stringBuffer.toString()

when defined(jStaticCheck):
    proc jStaticCheckAbSqlTableUtil() {.used.} =
        discard AbSqlTableUtil.getInstance()
        discard AbSqlTableUtil.instance


when defined(jClinits):
    proc jclinitAbSqlTableUtil*() =
        discard AbSqlTableUtil.instance


