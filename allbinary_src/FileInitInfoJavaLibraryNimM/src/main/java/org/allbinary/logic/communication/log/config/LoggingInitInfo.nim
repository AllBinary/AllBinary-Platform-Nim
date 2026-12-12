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
# package org.allbinary.logic.communication.log.config

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule

type
    LoggingInitInfo* = ref object of JObject

proc newLoggingInitInfo*(): LoggingInitInfo
proc initLoggingInitInfo*(this: LoggingInitInfo)
proc getDoc*(t: typedesc[LoggingInitInfo]): Document {.discardable.}
proc write*(t: typedesc[LoggingInitInfo])
proc read*(t: typedesc[LoggingInitInfo])
proc setHasRead*(t: typedesc[LoggingInitInfo], value: bool)
proc updateIfNeeded*(t: typedesc[LoggingInitInfo])
method isValid*(this: LoggingInitInfo): bool {.base, discardable.}
proc set*(t: typedesc[LoggingInitInfo], logConfigInfoVector: BasicArrayList)
proc get*(t: typedesc[LoggingInitInfo]): BasicArrayList {.discardable.}
proc getTypeNameList*(t: typedesc[LoggingInitInfo]): BasicArrayList {.discardable.}
proc getTypeList*(t: typedesc[LoggingInitInfo]): BasicArrayList {.discardable.}
method getNumberOfLogConfigs*(this: LoggingInitInfo): int32 {.base, discardable.}
method toString*(this: LoggingInitInfo): string {.discardable.}

var LoggingInitInfo_INITFILENAMEValue: string
var LoggingInitInfo_INITFILENAMESet = false
var LoggingInitInfo_INITFILENAMEFailed = false
proc INITFILENAME*(t: typedesc[LoggingInitInfo]): string =
    if not LoggingInitInfo_INITFILENAMESet:
        LoggingInitInfo_INITFILENAMESet = true
        try:
            LoggingInitInfo_INITFILENAMEValue = "logConfig.xml"
        except JException:
            LoggingInitInfo_INITFILENAMEFailed = true
            raise
    elif LoggingInitInfo_INITFILENAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class LoggingInitInfo")
    LoggingInitInfo_INITFILENAMEValue

var LoggingInitInfo_hasReadValue: bool
var LoggingInitInfo_hasReadSet = false
var LoggingInitInfo_hasReadFailed = false
proc hasRead*(t: typedesc[LoggingInitInfo]): bool =
    if not LoggingInitInfo_hasReadSet:
        LoggingInitInfo_hasReadSet = true
        try:
            LoggingInitInfo_hasReadValue = false
        except JException:
            LoggingInitInfo_hasReadFailed = true
            raise
    elif LoggingInitInfo_hasReadFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class LoggingInitInfo")
    LoggingInitInfo_hasReadValue
proc `hasRead=`*(t: typedesc[LoggingInitInfo], value: bool) =
    LoggingInitInfo_hasReadSet = true
    LoggingInitInfo_hasReadValue = value

import org/allbinary/data/tree/dom/DomSearchHelper as DomSearchHelperModule
export DomSearchHelperModule
import org/allbinary/data/tree/dom/document/DomDocumentHelper as DomDocumentHelperModule
export DomDocumentHelperModule
import org/allbinary/data/tree/dom/document/XmlDocumentHelper as XmlDocumentHelperModule
export XmlDocumentHelperModule
import org/allbinary/globals/PATH_GLOBALS as PATH_GLOBALSModule
export PATH_GLOBALSModule
import org/allbinary/globals/URLGLOBALS as URLGLOBALSModule
export URLGLOBALSModule
import org/allbinary/logic/io/AbFileLocalInputStream as AbFileLocalInputStreamModule
export AbFileLocalInputStreamModule
import org/allbinary/logic/io/file/AbFile as AbFileModule
export AbFileModule
import org/allbinary/logic/io/path/AbPath as AbPathModule
export AbPathModule
import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/w3c/dom/NodeList as NodeListModule
export NodeListModule
import org/allbinary/logic/communication/log/config/LogConfigsData as LogConfigsDataModule
export LogConfigsDataModule
import org/allbinary/logic/communication/log/config/LogConfigData as LogConfigDataModule
export LogConfigDataModule
import org/allbinary/logic/communication/log/config/LogConfig as LogConfigModule
export LogConfigModule

var LoggingInitInfo_PACKAGEValue: string
var LoggingInitInfo_PACKAGESet = false
var LoggingInitInfo_PACKAGEFailed = false
proc PACKAGE*(t: typedesc[LoggingInitInfo]): string =
    if not LoggingInitInfo_PACKAGESet:
        LoggingInitInfo_PACKAGESet = true
        try:
            LoggingInitInfo_PACKAGEValue = PATH_GLOBALS.getInstance().INIT_PATH
        except JException:
            LoggingInitInfo_PACKAGEFailed = true
            raise
    elif LoggingInitInfo_PACKAGEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class LoggingInitInfo")
    LoggingInitInfo_PACKAGEValue

var LoggingInitInfo_logConfigInfoListValue: BasicArrayList
var LoggingInitInfo_logConfigInfoListSet = false
var LoggingInitInfo_logConfigInfoListFailed = false
proc logConfigInfoList*(t: typedesc[LoggingInitInfo]): BasicArrayList =
    if not LoggingInitInfo_logConfigInfoListSet:
        LoggingInitInfo_logConfigInfoListSet = true
        try:
            LoggingInitInfo_logConfigInfoListValue = nil
        except JException:
            LoggingInitInfo_logConfigInfoListFailed = true
            raise
    elif LoggingInitInfo_logConfigInfoListFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class LoggingInitInfo")
    LoggingInitInfo_logConfigInfoListValue
proc `logConfigInfoList=`*(t: typedesc[LoggingInitInfo], value: BasicArrayList) =
    LoggingInitInfo_logConfigInfoListSet = true
    LoggingInitInfo_logConfigInfoListValue = value


proc initLoggingInitInfo*(this: LoggingInitInfo) =
        discard
        discard

proc newLoggingInitInfo*(): LoggingInitInfo =
    result = jnewNamed(LoggingInitInfo(), "org.allbinary.logic.communication.log.config.LoggingInitInfo")
    initLoggingInitInfo(result)

proc getDoc*(t: typedesc[LoggingInitInfo]): Document {.discardable.} =
        let path: string = jstr(URLGLOBALS.getWebappPath()) & jstr(LoggingInitInfo.PACKAGE)
        let FILEABPATH: AbPath = newAbPath(path, LoggingInitInfo.INITFILENAME)
        let file: AbFile = AbFile.createAbFileFromAbPath(FILEABPATH)
        let document: Document = DomDocumentHelper.create(newAbFileLocalInputStream(file))
        return document

proc write*(t: typedesc[LoggingInitInfo]) =
        try:
            LoggingInitInfo.hasRead = false
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            raise e

proc read*(t: typedesc[LoggingInitInfo]) =
        try:
            let document: Document = LoggingInitInfo.getDoc()
            let logConfigsNodeList: NodeList = document.getElementsByTagName(LogConfigsData.getInstance().NAME)
            let logConfigsNode: Node = logConfigsNodeList.item(0)
            let logConfigNodeVector: BasicArrayList = DomSearchHelper.getAllNodes(LogConfigData.getInstance().NAME, logConfigsNode.getChildNodes())
            LoggingInitInfo.logConfigInfoList = newBasicArrayListD()
            let size: int32 = logConfigNodeVector.size()
            block:
                var i: int32 = 0
                while i < size:
                    defer: i = i +% 1
                    let node: Node = Node(JObject(logConfigNodeVector.get(i)))
                    var logConfigInfo: LogConfig = newLogConfig(node)
                    LoggingInitInfo.logConfigInfoList.add(logConfigInfo)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            raise e

proc setHasRead*(t: typedesc[LoggingInitInfo], value: bool) =
        LoggingInitInfo.hasRead = value

proc updateIfNeeded*(t: typedesc[LoggingInitInfo]) =
        if (not LoggingInitInfo.hasRead):
            LoggingInitInfo.read()
            LoggingInitInfo.hasRead = true
            if (jIsNil(LoggingInitInfo.logConfigInfoList)):
                raise newJException("Exception", "Read Failed")

method isValid*(this: LoggingInitInfo): bool {.base, discardable.} =
        try:
            return true
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            return false

proc set*(t: typedesc[LoggingInitInfo], logConfigInfoVector: BasicArrayList) =
        LoggingInitInfo.logConfigInfoList = logConfigInfoVector

proc get*(t: typedesc[LoggingInitInfo]): BasicArrayList {.discardable.} =
        LoggingInitInfo.updateIfNeeded()
        return LoggingInitInfo.logConfigInfoList

proc getTypeNameList*(t: typedesc[LoggingInitInfo]): BasicArrayList {.discardable.} =
        LoggingInitInfo.updateIfNeeded()
        var allLogTypeVector: BasicArrayList = newBasicArrayListD()
        let size: int32 = LoggingInitInfo.logConfigInfoList.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                let logConfigInfo: LogConfig = LogConfig(JObject(LoggingInitInfo.logConfigInfoList.objectArray[index]))
                var logTypeVector: BasicArrayList = logConfigInfo.getTypeVector()
                if logConfigInfo.isEnabled():
                    allLogTypeVector.addAllList(logTypeVector)
        return allLogTypeVector

proc getTypeList*(t: typedesc[LoggingInitInfo]): BasicArrayList {.discardable.} =
        LoggingInitInfo.updateIfNeeded()
        let allLogTypeVector: BasicArrayList = newBasicArrayListD()
        let size: int32 = LoggingInitInfo.logConfigInfoList.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                let logConfigInfo: LogConfig = LogConfig(JObject(LoggingInitInfo.logConfigInfoList.objectArray[index]))
                let logTypeVector: BasicArrayList = logConfigInfo.getTypeVector()
                if logConfigInfo.isEnabled():
                    allLogTypeVector.addAllList(logTypeVector)
        return allLogTypeVector

method getNumberOfLogConfigs*(this: LoggingInitInfo): int32 {.base, discardable.} =
        return LoggingInitInfo.logConfigInfoList.size()

method toString*(this: LoggingInitInfo): string {.discardable.} =
        try:
            let document: Document = LoggingInitInfo.getDoc()
            return XmlDocumentHelper.toString(document)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            return "Error"

when defined(jStaticCheck):
    proc jStaticCheckLoggingInitInfo() {.used.} =
        discard LoggingInitInfo.getDoc()
        LoggingInitInfo.write()
        LoggingInitInfo.read()
        LoggingInitInfo.setHasRead(default(bool))
        LoggingInitInfo.updateIfNeeded()
        LoggingInitInfo.set(default(BasicArrayList))
        discard LoggingInitInfo.get()
        discard LoggingInitInfo.getTypeNameList()
        discard LoggingInitInfo.getTypeList()
        discard LoggingInitInfo.PACKAGE
        discard LoggingInitInfo.logConfigInfoList


when defined(jClinits):
    proc jclinitLoggingInitInfo*() =
        discard LoggingInitInfo.PACKAGE
        discard LoggingInitInfo.logConfigInfoList


