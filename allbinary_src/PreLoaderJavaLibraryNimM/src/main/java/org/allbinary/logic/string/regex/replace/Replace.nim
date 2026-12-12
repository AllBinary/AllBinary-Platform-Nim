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
# package org.allbinary.logic.string.regex.replace

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/System as SystemModule
export SystemModule
import java/lang/Integer as IntegerModule
export IntegerModule
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/J2SEUtil as J2SEUtilModule
export J2SEUtilModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule

type
    Replace* = ref object of JObject
        logUtil*: LogUtil
        j2seUtil*: J2SEUtil
        REPLACERS_U*: string
        ALL*: string
        FOUND_KEY*: string
        hashMap*: HashMap

proc newReplace*(key: string, value: string): Replace
proc newReplace*(keys: JArray[string], values: JArray[string]): Replace
proc newReplace*(hashMap: HashMap): Replace
proc initReplace*(this: Replace, key: string, value: string)
proc initReplace*(this: Replace, keys: JArray[string], values: JArray[string])
proc initReplace*(this: Replace, hashMap: HashMap)
method all*(this: Replace, replace: string): string {.base, discardable.}
method upTo*(this: Replace, replace: string, total: int32): string {.base, discardable.}
method line*(this: Replace, replace: string): string {.base, discardable.}
proc main*(t: typedesc[Replace], args: JArray[string])

import org/allbinary/globals/AppUrlGlobals as AppUrlGlobalsModule
export AppUrlGlobalsModule
import org/allbinary/globals/URLGLOBALS as URLGLOBALSModule
export URLGLOBALSModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule


# Java field initializers run after the base initializer
proc initFieldsReplace(this: Replace) =
    this.logUtil = LogUtil.getInstance()
    this.j2seUtil = J2SEUtil.getInstance()
    this.REPLACERS_U = "Replacers: "
    this.ALL = "all"
    this.FOUND_KEY = "found key total: "
    
    discard

proc initReplace*(this: Replace, key: string, value: string) =
        this.initFieldsReplace()
        this.hashMap = StdUtil.getInstance().createHashMap()
        this.hashMap.put(newJArrayFrom[string]([key]), newJArrayFrom[string]([value]))

proc newReplace*(key: string, value: string): Replace =
    result = jnewNamed(Replace(), "org.allbinary.logic.string.regex.replace.Replace")
    initReplace(result, key, value)

proc initReplace*(this: Replace, keys: JArray[string], values: JArray[string]) =
        this.initFieldsReplace()
        this.hashMap = StdUtil.getInstance().createHashMap()
        this.hashMap.put(keys, values)

proc newReplace*(keys: JArray[string], values: JArray[string]): Replace =
    result = jnewNamed(Replace(), "org.allbinary.logic.string.regex.replace.Replace")
    initReplace(result, keys, values)

proc initReplace*(this: Replace, hashMap: HashMap) =
        this.initFieldsReplace()
        this.hashMap = hashMap

proc newReplace*(hashMap: HashMap): Replace =
    result = jnewNamed(Replace(), "org.allbinary.logic.string.regex.replace.Replace")
    initReplace(result, hashMap)

method all*(this: Replace, replace: string): string {.base, discardable.} =
        return this.upTo(replace, Integer.MIN_VALUE)

method upTo*(this: Replace, replace: string, total: int32): string {.base, discardable.} =
        var replace = replace
        let newStringBuffer: StringMaker = newStringMaker()
        var totalNumberOfReplaces: int32 = 0
        var keys: JArray[string] = nil
        var values: JArray[string] = nil
        let keyArray: JArray[JObject] = this.j2seUtil.getHashMapAsArray(this.hashMap)
        let size: int32 = keyArray.length
        block:
            var index2: int32 = 0
            while index2 < size:
                defer: index2 = index2 +% 1
                keys = jObjectsToStrings(keyArray[index2])
                values = jObjectsToStrings(this.hashMap.get(keys))
                var foundTotal: int64 = 0'i64
                var index: int32 = 0
                var nextKey: string = ""
                var `end`: int32 = 0
                var nextSecondKey: string = ""
                var begin2: int32 = 0
                while index < jLength(replace):
                    let begin: int32 = jIndexOf(replace, keys[0], index)
                    if begin != -1:
                        foundTotal = foundTotal +% 1
                        if foundTotal mod 100'i64 == 0'i64:
                            echo jstr(jstr(this.FOUND_KEY) & jstr(foundTotal))
                        nextKey = keys[0]
                        `end` = begin +% jLength(nextKey)
                        newStringBuffer.delete(0, newStringBuffer.length())
                        newStringBuffer.append(jSubstring(replace, 0, begin))
                        newStringBuffer.append(values[0])
                        index = newStringBuffer.length()
                        newStringBuffer.append(jSubstring(replace, `end`, jLength(replace)))
                        replace = newStringBuffer.toString()
                        if keys.length > 1:
                            nextSecondKey = keys[1]
                            begin2 = jIndexOf(replace, nextSecondKey, index)
                            if begin2 != -1:
                                let end2: int32 = begin2 +% jLength(nextSecondKey)
                                newStringBuffer.delete(0, newStringBuffer.length())
                                newStringBuffer.append(jSubstring(replace, 0, begin2))
                                newStringBuffer.append(values[1])
                                index = newStringBuffer.length()
                                newStringBuffer.append(jSubstring(replace, end2, jLength(replace)))
                                replace = newStringBuffer.toString()
                        totalNumberOfReplaces = totalNumberOfReplaces +% 1
                        if total != Integer.MIN_VALUE and totalNumberOfReplaces >= total:
                            break
                    else:
                        break
        if totalNumberOfReplaces > 0:
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().REPLACE):
                this.logUtil.putF(jstr("Total Number Of Replaces: ") & jstr(totalNumberOfReplaces), this, this.ALL)
        return replace

method line*(this: Replace, replace: string): string {.base, discardable.} =
        var replace = replace
        let newStringBuffer: StringMaker = newStringMaker()
        var totalNumberOfReplaces: int32 = 0
        var key: string = ""
        var value: string = ""
        let keyArray: JArray[JObject] = this.j2seUtil.getHashMapAsArray(this.hashMap)
        let size: int32 = keyArray.length
        block:
            var index2: int32 = 0
            while index2 < size:
                defer: index2 = index2 +% 1
                key = jCastString(keyArray[index2])
                value = jCastString(this.hashMap.get(key))
                var index: int32 = 0
                while index < jLength(replace):
                    newStringBuffer.delete(0, newStringBuffer.length())
                    let begin: int32 = jIndexOf(replace, key, index)
                    if begin != -1:
                        echo jstr(this.FOUND_KEY)
                        let `end`: int32 = jIndexOf(replace, uint16(ord('\n')), begin +% jLength(key)) +% 1
                        if `end` >= 0:
                            newStringBuffer.append(jSubstring(replace, 0, begin))
                            index = newStringBuffer.length()
                            newStringBuffer.append(jSubstring(replace, `end`, jLength(replace)))
                            replace = newStringBuffer.toString()
                            totalNumberOfReplaces = totalNumberOfReplaces +% 1
                    else:
                        break
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().REPLACE):
            this.logUtil.putF(jstr("Total Number Of Replaces: ") & jstr(totalNumberOfReplaces), this, this.ALL)
        return replace

proc main*(t: typedesc[Replace], args: JArray[string]) =
        try:
            let stringUtil: StringUtil = StringUtil.getInstance()
            var appUrlGlobals: AppUrlGlobals = newAppUrlGlobals()
            appUrlGlobals.setWebappPath("G:/mnt/bc/mydev/work/allbinary_src/ToolsJavaLibrary/tools")
            URLGLOBALS.init(appUrlGlobals)
            var testString: string = "\"super gun\" big tank \"goodgunriflegun"
            var replace: Replace = newReplace("gun", "abcdefghijklmnopqrstuxwxyzabcdefghijklmnopqrstuxwxyz")
            echo jstr(jstr("Old String: ") & jstr(testString))
            testString = replace.all(testString)
            echo jstr(jstr("New String: ") & jstr(testString))
            var replaceCat: Replace = newReplace("abcdefghijklmnopqrstuxwxyzabcdefghijklmnopqrstuxwxyz", stringUtil.EMPTY_STRING)
            testString = replaceCat.all(testString)
            echo jstr(jstr("New String: ") & jstr(testString))
        except CatchableError as jcaught:
            discard

when defined(jStaticCheck):
    proc jStaticCheckReplace() {.used.} =
        Replace.main(default(JArray[string]))


