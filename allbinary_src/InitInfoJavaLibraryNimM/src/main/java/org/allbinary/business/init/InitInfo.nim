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
# package org.allbinary.business.init

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/logic/io/path/AbPath as AbPathModule
export AbPathModule

type
    InitInfo* = ref object of JObject
        TESTING*: string
        MAINPATH*: string
        TESTHTMLPATH*: string
        testing*: string
        mainPath*: AbPath
        testHtmlPath*: AbPath
        hasRead*: bool

proc newInitInfo*(): InitInfo
proc initInitInfo*(this: InitInfo)
proc getInstance*(t: typedesc[InitInfo]): InitInfo {.discardable.}
method set*(this: InitInfo) {.base.}
method set*(this: InitInfo, hashMap: HashMap) {.base.}
method get*(this: InitInfo) {.base.}
method setHasRead*(this: InitInfo, value: bool) {.base.}
method updateIfNeeded*(this: InitInfo) {.base.}
method isTesting*(this: InitInfo): bool {.base, discardable.}
method getTesting*(this: InitInfo): string {.base, discardable.}
method getTestHtmlPath*(this: InitInfo): string {.base, discardable.}
method getMainPath*(this: InitInfo): string {.base, discardable.}
method setTesting*(this: InitInfo, value: string) {.base.}
method setTestHtmlPath*(this: InitInfo, value: AbPath) {.base.}
method setMainPath*(this: InitInfo, value: AbPath) {.base.}
method isMainPathValid*(this: InitInfo, abPath: AbPath): bool {.base, discardable.}
method isTestHtmlPathValid*(this: InitInfo, abPath: AbPath): bool {.base, discardable.}
method isTestingValid*(this: InitInfo, testing: string): bool {.base, discardable.}
method toHashMap*(this: InitInfo): HashMap {.base, discardable.}

import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/communication/log/PreLogUtil as PreLogUtilModule
export PreLogUtilModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/logic/java/bool/BooleanUtil as BooleanUtilModule
export BooleanUtilModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/business/init/InitInfoEntity as InitInfoEntityModule
export InitInfoEntityModule
import org/allbinary/business/init/InitException as InitExceptionModule
export InitExceptionModule

var InitInfo_instanceValue: InitInfo
var InitInfo_instanceSet = false
var InitInfo_instanceFailed = false
proc instance*(t: typedesc[InitInfo]): InitInfo =
    if not InitInfo_instanceSet:
        InitInfo_instanceSet = true
        try:
            InitInfo_instanceValue = newInitInfo()
        except JException:
            InitInfo_instanceFailed = true
            raise
    elif InitInfo_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class InitInfo")
    InitInfo_instanceValue


# Java field initializers run after the base initializer
proc initFieldsInitInfo(this: InitInfo) =
    this.TESTING = "TESTING"
    this.MAINPATH = "MAINPATH"
    this.TESTHTMLPATH = "TESTHTMLPATH"
    this.testing = ""
    this.mainPath = nil
    this.testHtmlPath = nil
    this.hasRead = false
    discard

proc getInstance*(t: typedesc[InitInfo]): InitInfo {.discardable.} =
        return InitInfo.instance

proc initInitInfo*(this: InitInfo) =
        this.initFieldsInitInfo()
        discard

proc newInitInfo*(): InitInfo =
    result = jnewNamed(InitInfo(), "org.allbinary.business.init.InitInfo")
    initInitInfo(result)

method set*(this: InitInfo) {.base.} =
        try:
            var initInfoEntity: InitInfoEntity = newInitInfoEntity()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRELOADER):
                PreLogUtil.put("created entity", "InitInfo", "set()")
            if (not initInfoEntity.`is`()):
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRELOADER):
                    PreLogUtil.put("adding", "InitInfo", "set()")
                initInfoEntity.add()
                discard
            else:
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRELOADER):
                    PreLogUtil.put("update", "InitInfo", "set()")
                initInfoEntity.update()
            this.hasRead = false
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRELOADERERROR):
                PreLogUtil.putOE("error", "InitInfo", "set()", e)

method set*(this: InitInfo, hashMap: HashMap) {.base.} =
        try:
            this.testing = jCastString(hashMap.get(this.TESTING))
            this.mainPath = newAbPath(jCastString(hashMap.get(this.MAINPATH)), StringUtil.getInstance().EMPTY_STRING)
            this.testHtmlPath = newAbPath(jCastString(hashMap.get(this.TESTHTMLPATH)), StringUtil.getInstance().EMPTY_STRING)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRELOADERERROR):
                PreLogUtil.putOE("error", "InitInfo", "set()", e)

method get*(this: InitInfo) {.base.} =
        try:
            this.testing = nil
            this.mainPath = nil
            this.testHtmlPath = nil
            var initInfoEntity: InitInfoEntity = newInitInfoEntity()
            initInfoEntity.get()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRELOADERERROR):
                PreLogUtil.putOE("error", "InitInfo", "set()", e)
            return

method setHasRead*(this: InitInfo, value: bool) {.base.} =
        this.hasRead = value

method updateIfNeeded*(this: InitInfo) {.base.} =
        try:
            if (not this.hasRead):
                this.hasRead = true
                this.get()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRELOADERERROR):
                PreLogUtil.putOE("error", "InitInfo", "updateIfNeeded()", e)
            return

method isTesting*(this: InitInfo): bool {.base, discardable.} =
        try:
            this.updateIfNeeded()
            return BooleanUtil.getInstance().getFromString(this.testing)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRELOADERERROR):
                PreLogUtil.putOE("error", "InitInfo", "updateIfNeeded()", e)
            return false

method getTesting*(this: InitInfo): string {.base, discardable.} =
        this.updateIfNeeded()
        return this.testing

method getTestHtmlPath*(this: InitInfo): string {.base, discardable.} =
        this.updateIfNeeded()
        if (not jIsNil(this.testHtmlPath)):
            return this.testHtmlPath.toString()
        else:
            return ""

method getMainPath*(this: InitInfo): string {.base, discardable.} =
        this.updateIfNeeded()
        if (not jIsNil(this.mainPath)):
            return this.mainPath.toString()
        else:
            return ""

method setTesting*(this: InitInfo, value: string) {.base.} =
        this.testing = value

method setTestHtmlPath*(this: InitInfo, value: AbPath) {.base.} =
        this.testHtmlPath = value

method setMainPath*(this: InitInfo, value: AbPath) {.base.} =
        this.mainPath = value

method isMainPathValid*(this: InitInfo, abPath: AbPath): bool {.base, discardable.} =
        return true

method isTestHtmlPathValid*(this: InitInfo, abPath: AbPath): bool {.base, discardable.} =
        return true

method isTestingValid*(this: InitInfo, testing: string): bool {.base, discardable.} =
        return BooleanUtil.getInstance().isStringBoolean(testing)

method toHashMap*(this: InitInfo): HashMap {.base, discardable.} =
        var hashMap: HashMap = StdUtil.getInstance().createHashMap()
        hashMap.put(this.TESTING, this.getTesting())
        hashMap.put(this.MAINPATH, this.getMainPath())
        hashMap.put(this.TESTHTMLPATH, this.getTestHtmlPath())
        return hashMap

when defined(jStaticCheck):
    proc jStaticCheckInitInfo() {.used.} =
        discard InitInfo.getInstance()
        discard InitInfo.instance


when defined(jClinits):
    proc jclinitInitInfo*() =
        discard InitInfo.instance


