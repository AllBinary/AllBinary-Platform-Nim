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
import java/lang/System as SystemModule
export SystemModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/io/file/AbFile as AbFileModule
export AbFileModule
import org/allbinary/logic/io/file/directory/SubDirectory as SubDirectoryModule
export SubDirectoryModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule

type
    WeblisketFinder* = ref object of JObject
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        subDirectory*: SubDirectory

proc newWeblisketFinder*(): WeblisketFinder
proc initWeblisketFinder*(this: WeblisketFinder)
proc getInstance*(t: typedesc[WeblisketFinder]): WeblisketFinder {.discardable.}
method findAll*(this: WeblisketFinder, path: string): BasicArrayList {.base, discardable.}
method getInstallationPath*(this: WeblisketFinder, file: AbFile): string {.base, discardable.}
proc main*(t: typedesc[WeblisketFinder], args: JArray[string])

var WeblisketFinder_KEYValue: string
var WeblisketFinder_KEYSet = false
var WeblisketFinder_KEYFailed = false
proc KEY*(t: typedesc[WeblisketFinder]): string =
    if not WeblisketFinder_KEYSet:
        WeblisketFinder_KEYSet = true
        try:
            WeblisketFinder_KEYValue = "installerdata.dat"
        except JException:
            WeblisketFinder_KEYFailed = true
            raise
    elif WeblisketFinder_KEYFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class WeblisketFinder")
    WeblisketFinder_KEYValue

import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule

var WeblisketFinder_instanceValue: WeblisketFinder
var WeblisketFinder_instanceSet = false
var WeblisketFinder_instanceFailed = false
proc instance*(t: typedesc[WeblisketFinder]): WeblisketFinder =
    if not WeblisketFinder_instanceSet:
        WeblisketFinder_instanceSet = true
        try:
            WeblisketFinder_instanceValue = newWeblisketFinder()
        except JException:
            WeblisketFinder_instanceFailed = true
            raise
    elif WeblisketFinder_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class WeblisketFinder")
    WeblisketFinder_instanceValue


# Java field initializers run after the base initializer
proc initFieldsWeblisketFinder(this: WeblisketFinder) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    this.subDirectory = SubDirectory.getInstance()
    discard

proc getInstance*(t: typedesc[WeblisketFinder]): WeblisketFinder {.discardable.} =
        return WeblisketFinder.instance

proc initWeblisketFinder*(this: WeblisketFinder) =
        this.initFieldsWeblisketFinder()
        discard

proc newWeblisketFinder*(): WeblisketFinder =
    result = jnewNamed(WeblisketFinder(), "org.allbinary.business.init.WeblisketFinder")
    initWeblisketFinder(result)

method findAll*(this: WeblisketFinder, path: string): BasicArrayList {.base, discardable.} =
        try:
            this.logUtil.putF(this.commonStrings.START, this, "findAll")
            return this.subDirectory.search(WeblisketFinder.KEY, AbFile.createAbFile(path))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "findAll", e)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRELOADERERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "findAll", e)
            return nil

method getInstallationPath*(this: WeblisketFinder, file: AbFile): string {.base, discardable.} =
        try:
            var filePath: string = file.getPath()
            var `end`: int32 = jIndexOf(filePath, WeblisketFinder.KEY)
            if `end` < 0:
                return ""
            return jSubstring(filePath, 0, `end`)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRELOADERERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "getInstallationPath", e)
            return ""

proc main*(t: typedesc[WeblisketFinder], args: JArray[string]) =
        let stringUtil: StringUtil = StringUtil.getInstance()
        let vector: BasicArrayList = WeblisketFinder.getInstance().findAll(stringUtil.EMPTY_STRING)
        echo jstr(vector.size())

when defined(jStaticCheck):
    proc jStaticCheckWeblisketFinder() {.used.} =
        discard WeblisketFinder.getInstance()
        WeblisketFinder.main(default(JArray[string]))
        discard WeblisketFinder.instance


when defined(jClinits):
    proc jclinitWeblisketFinder*() =
        discard WeblisketFinder.instance


