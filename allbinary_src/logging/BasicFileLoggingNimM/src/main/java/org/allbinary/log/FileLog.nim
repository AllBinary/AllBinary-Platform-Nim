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
# package org.allbinary.log

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/System as SystemModule
export SystemModule
import java/io/BufferedReader as BufferedReaderModule
export BufferedReaderModule
import java/io/BufferedWriter as BufferedWriterModule
export BufferedWriterModule
import java/io/File as FileModule
export FileModule
import java/io/FileReader as FileReaderModule
export FileReaderModule
import java/io/FileWriter as FileWriterModule
export FileWriterModule
import java/io/RandomAccessFile as RandomAccessFileModule
export RandomAccessFileModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule

type
    FileLog* = ref object of JObject

proc newFileLog*(): FileLog
proc initFileLog*(this: FileLog)
proc createLogFile*(t: typedesc[FileLog]): bool {.discardable.}
proc createLogFileBackup*(t: typedesc[FileLog]): bool {.discardable.}
proc put*(t: typedesc[FileLog], specialMessage: string, anyType: JObject, functionName: string): string {.discardable.}
proc put*(t: typedesc[FileLog], specialMessage: string, anyType: JObject, functionName: string, exception: JException): string {.discardable.}
proc put*(t: typedesc[FileLog], specialMessage: string, className: string, functionName: string): string {.discardable.}
proc put*(t: typedesc[FileLog], specialMessage: string, className: string, functionName: string, exception: JException): string {.discardable.}
proc getFilePath*(t: typedesc[FileLog]): string {.discardable.}

var FileLog_logLengthValue: int64
var FileLog_logLengthSet = false
var FileLog_logLengthFailed = false
proc logLength*(t: typedesc[FileLog]): int64 =
    if not FileLog_logLengthSet:
        FileLog_logLengthSet = true
        try:
            FileLog_logLengthValue = 33000000'i64
        except JException:
            FileLog_logLengthFailed = true
            raise
    elif FileLog_logLengthFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class FileLog")
    FileLog_logLengthValue

var FileLog_logPathValue: string
var FileLog_logPathSet = false
var FileLog_logPathFailed = false
proc logPath*(t: typedesc[FileLog]): string =
    if not FileLog_logPathSet:
        FileLog_logPathSet = true
        try:
            FileLog_logPathValue = "g:\\log\\"
        except JException:
            FileLog_logPathFailed = true
            raise
    elif FileLog_logPathFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class FileLog")
    FileLog_logPathValue

var FileLog_ORG_ALLBINARYValue: string
var FileLog_ORG_ALLBINARYSet = false
var FileLog_ORG_ALLBINARYFailed = false
proc ORG_ALLBINARYPrivate*(t: typedesc[FileLog]): string =
    if not FileLog_ORG_ALLBINARYSet:
        FileLog_ORG_ALLBINARYSet = true
        try:
            FileLog_ORG_ALLBINARYValue = "org.allbinary: "
        except JException:
            FileLog_ORG_ALLBINARYFailed = true
            raise
    elif FileLog_ORG_ALLBINARYFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class FileLog")
    FileLog_ORG_ALLBINARYValue

var FileLog_firstTimeValue: bool
var FileLog_firstTimeSet = false
var FileLog_firstTimeFailed = false
proc firstTime*(t: typedesc[FileLog]): bool =
    if not FileLog_firstTimeSet:
        FileLog_firstTimeSet = true
        try:
            FileLog_firstTimeValue = true
        except JException:
            FileLog_firstTimeFailed = true
            raise
    elif FileLog_firstTimeFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class FileLog")
    FileLog_firstTimeValue
proc `firstTime=`*(t: typedesc[FileLog], value: bool) =
    FileLog_firstTimeSet = true
    FileLog_firstTimeValue = value

import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/allbinary/logic/communication/log/LogFormatUtil as LogFormatUtilModule
export LogFormatUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule

var FileLog_stringUtilValue: StringUtil
var FileLog_stringUtilSet = false
var FileLog_stringUtilFailed = false
proc stringUtil*(t: typedesc[FileLog]): StringUtil =
    if not FileLog_stringUtilSet:
        FileLog_stringUtilSet = true
        try:
            FileLog_stringUtilValue = StringUtil.getInstance()
        except JException:
            FileLog_stringUtilFailed = true
            raise
    elif FileLog_stringUtilFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class FileLog")
    FileLog_stringUtilValue

var FileLog_extensionValue: string
var FileLog_extensionSet = false
var FileLog_extensionFailed = false
proc extension*(t: typedesc[FileLog]): string =
    if not FileLog_extensionSet:
        FileLog_extensionSet = true
        try:
            FileLog_extensionValue = jNewString("dat")
        except JException:
            FileLog_extensionFailed = true
            raise
    elif FileLog_extensionFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class FileLog")
    FileLog_extensionValue

var FileLog_fileNameValue: string
var FileLog_fileNameSet = false
var FileLog_fileNameFailed = false
proc fileName*(t: typedesc[FileLog]): string =
    if not FileLog_fileNameSet:
        FileLog_fileNameSet = true
        try:
            FileLog_fileNameValue = jNewString(jstr("log.") & jstr(FileLog.extension))
        except JException:
            FileLog_fileNameFailed = true
            raise
    elif FileLog_fileNameFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class FileLog")
    FileLog_fileNameValue

var FileLog_backupFileNameValue: string
var FileLog_backupFileNameSet = false
var FileLog_backupFileNameFailed = false
proc backupFileName*(t: typedesc[FileLog]): string =
    if not FileLog_backupFileNameSet:
        FileLog_backupFileNameSet = true
        try:
            FileLog_backupFileNameValue = FileLog.fileName.concat(".bak")
        except JException:
            FileLog_backupFileNameFailed = true
            raise
    elif FileLog_backupFileNameFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class FileLog")
    FileLog_backupFileNameValue

var FileLog_logFileValue: JFile
var FileLog_logFileSet = false
var FileLog_logFileFailed = false
proc logFile*(t: typedesc[FileLog]): JFile =
    if not FileLog_logFileSet:
        FileLog_logFileSet = true
        try:
            FileLog_logFileValue = newJFile(FileLog.logPath, FileLog.fileName)
        except JException:
            FileLog_logFileFailed = true
            raise
    elif FileLog_logFileFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class FileLog")
    FileLog_logFileValue
proc `logFile=`*(t: typedesc[FileLog], value: JFile) =
    FileLog_logFileSet = true
    FileLog_logFileValue = value

var FileLog_logFileBakValue: JFile
var FileLog_logFileBakSet = false
var FileLog_logFileBakFailed = false
proc logFileBak*(t: typedesc[FileLog]): JFile =
    if not FileLog_logFileBakSet:
        FileLog_logFileBakSet = true
        try:
            FileLog_logFileBakValue = nil
        except JException:
            FileLog_logFileBakFailed = true
            raise
    elif FileLog_logFileBakFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class FileLog")
    FileLog_logFileBakValue
proc `logFileBak=`*(t: typedesc[FileLog], value: JFile) =
    FileLog_logFileBakSet = true
    FileLog_logFileBakValue = value

var FileLog_fileOutValue: BufferedWriter
var FileLog_fileOutSet = false
var FileLog_fileOutFailed = false
proc fileOut*(t: typedesc[FileLog]): BufferedWriter =
    if not FileLog_fileOutSet:
        FileLog_fileOutSet = true
        try:
            FileLog_fileOutValue = nil
        except JException:
            FileLog_fileOutFailed = true
            raise
    elif FileLog_fileOutFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class FileLog")
    FileLog_fileOutValue
proc `fileOut=`*(t: typedesc[FileLog], value: BufferedWriter) =
    FileLog_fileOutSet = true
    FileLog_fileOutValue = value

var FileLog_backupIndexValue: int32
var FileLog_backupIndexSet = false
var FileLog_backupIndexFailed = false
proc backupIndex*(t: typedesc[FileLog]): int32 =
    if not FileLog_backupIndexSet:
        FileLog_backupIndexSet = true
        try:
            FileLog_backupIndexValue = 0
        except JException:
            FileLog_backupIndexFailed = true
            raise
    elif FileLog_backupIndexFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class FileLog")
    FileLog_backupIndexValue
proc `backupIndex=`*(t: typedesc[FileLog], value: int32) =
    FileLog_backupIndexSet = true
    FileLog_backupIndexValue = value


proc initFileLog*(this: FileLog) =
        discard
        discard

proc newFileLog*(): FileLog =
    result = jnewNamed(FileLog(), "org.allbinary.log.FileLog")
    initFileLog(result)

proc createLogFile*(t: typedesc[FileLog]): bool {.discardable.} =
        try:
            FileLog.logFile = newJFile(FileLog.logPath, FileLog.fileName)
            if (not FileLog.firstTime):
                FileLog.fileOut = newBufferedWriter(newFileWriter(FileLog.logFile))
                discard
            else:
                FileLog.firstTime = false
                var raFile: RandomAccessFile = newRandomAccessFile(FileLog.logFile, "rw")
                raFile.seek(raFile.length())
                FileLog.fileOut = newBufferedWriter(newFileWriter(raFile.getFD()))
            var canWrite: bool = FileLog.logFile.canWrite()
            return canWrite
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            echo jstr(jstr("Error Creating Log: ") & jstr(e))
            return false

proc createLogFileBackup*(t: typedesc[FileLog]): bool {.discardable.} =
        try:
            let stringMaker: StringMaker = newStringMaker()
            FileLog.logFileBak = newJFile(FileLog.logPath, stringMaker.append(FileLog.backupFileName).append(CommonSeps.getInstance().PERIOD).appendint(FileLog.backupIndex).toString())
            while FileLog.logFileBak.isFile():
                FileLog.backupIndex = FileLog.backupIndex +% 1
                stringMaker.delete(0, stringMaker.length())
                FileLog.logFileBak = newJFile(FileLog.logPath, stringMaker.append(FileLog.backupFileName).append(CommonSeps.getInstance().PERIOD).appendint(FileLog.backupIndex).toString())
            var line: string = ""
            var tmpOut: BufferedWriter = newBufferedWriter(newFileWriter(FileLog.logFileBak))
            var tmpIn: BufferedReader = newBufferedReader(newFileReader(FileLog.logFile))
            while tmpIn.ready():
                line = tmpIn.readLine()
                tmpOut.write(line, 0, jLength(line))
                tmpOut.newLine()
            tmpOut.flush()
            tmpOut.close()
            tmpIn.close()
            FileLog.logFile.delete()
            return true
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            echo jstr(jstr("Error Creating Backup: ") & jstr(e))
            return false

proc put*(t: typedesc[FileLog], specialMessage: string, anyType: JObject, functionName: string): string {.discardable.} =
        return FileLog.put(specialMessage, anyType, functionName, nil)

proc put*(t: typedesc[FileLog], specialMessage: string, anyType: JObject, functionName: string, exception: JException): string {.discardable.} =
        var specialMessage = specialMessage
        var functionName = functionName
        try:
            if FileLog.firstTime == true:
                FileLog.createLogFileBackup()
                if FileLog.createLogFile() == false:
                    return jNewString("Log File Creation Error")
            var length: int64 = int64(FileLog.logFile.length())
            if length > FileLog.logLength:
                if (not (FileLog.createLogFileBackup())) or FileLog.createLogFile() == false:
                    return jNewString("Couldn't Create a Backup file")
            var className: string = jNewString(FileLog.stringUtil.NULL_STRING)
            if (jIsNil(functionName)):
                functionName = jNewString(FileLog.stringUtil.NULL_STRING)
            if (jIsNil(specialMessage)):
                specialMessage = jNewString(FileLog.stringUtil.NULL_STRING)
            if (not jIsNil(jClassName(anyType))):
                className = jNewString(jClassName(anyType))
            let message: string = LogFormatUtil.getInstance().get(className, functionName, specialMessage, exception)
            FileLog.fileOut.write(message, 0, jLength(message))
            FileLog.fileOut.newLine()
            FileLog.fileOut.flush()
            return jNewString(jstr(FileLog.ORG_ALLBINARYPrivate) & jstr(message))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            return jNewString(jstr("Error: ") & jstr(e))

proc put*(t: typedesc[FileLog], specialMessage: string, className: string, functionName: string): string {.discardable.} =
        return FileLog.put(specialMessage, className, functionName, nil)

proc put*(t: typedesc[FileLog], specialMessage: string, className: string, functionName: string, exception: JException): string {.discardable.} =
        var specialMessage = specialMessage
        var functionName = functionName
        try:
            if FileLog.firstTime == true:
                FileLog.createLogFileBackup()
                if FileLog.createLogFile() == false:
                    return jNewString("Log File Creation Error")
            var length: int64 = int64(FileLog.logFile.length())
            if length > FileLog.logLength:
                if (not (FileLog.createLogFileBackup())) or FileLog.createLogFile() == false:
                    return jNewString("Couldn't Create a Backup file")
            if (jIsNil(functionName)):
                functionName = jNewString(FileLog.stringUtil.NULL_STRING)
            if (jIsNil(specialMessage)):
                specialMessage = jNewString(FileLog.stringUtil.NULL_STRING)
            let message: string = LogFormatUtil.getInstance().get(className, functionName, specialMessage, exception)
            FileLog.fileOut.write(message, 0, jLength(message))
            FileLog.fileOut.newLine()
            FileLog.fileOut.flush()
            return jNewString(jstr(FileLog.ORG_ALLBINARYPrivate) & jstr(message))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            return jNewString(jstr("Error: ") & jstr(e))

proc getFilePath*(t: typedesc[FileLog]): string {.discardable.} =
        return jstr(FileLog.logPath) & jstr(FileLog.fileName)

when defined(jStaticCheck):
    proc jStaticCheckFileLog() {.used.} =
        discard FileLog.createLogFile()
        discard FileLog.createLogFileBackup()
        discard FileLog.put(default(string), default(JObject), default(string))
        discard FileLog.put(default(string), default(JObject), default(string), default(JException))
        discard FileLog.put(default(string), default(string), default(string))
        discard FileLog.put(default(string), default(string), default(string), default(JException))
        discard FileLog.getFilePath()
        discard FileLog.stringUtil
        discard FileLog.extension
        discard FileLog.fileName
        discard FileLog.backupFileName
        discard FileLog.logFile
        discard FileLog.logFileBak
        discard FileLog.fileOut
        discard FileLog.backupIndex


when defined(jClinits):
    proc jclinitFileLog*() =
        discard FileLog.stringUtil
        discard FileLog.extension
        discard FileLog.fileName
        discard FileLog.backupFileName
        discard FileLog.logFile
        discard FileLog.logFileBak
        discard FileLog.fileOut
        discard FileLog.backupIndex


