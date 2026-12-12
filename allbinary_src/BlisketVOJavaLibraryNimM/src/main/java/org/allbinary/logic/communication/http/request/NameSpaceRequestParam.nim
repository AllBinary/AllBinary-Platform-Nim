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
# package org.allbinary.logic.communication.http.request

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Integer as IntegerModule
export IntegerModule
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule

type
    NameSpaceRequestParam* = ref object of JObject
        logUtil*: LogUtil
        nameSpaceVector*: BasicArrayList
        nameSpacePropertiesHashMap*: HashMap
        value*: string

proc newNameSpaceRequestParam*(nameSpace: string, value: string): NameSpaceRequestParam
proc initNameSpaceRequestParam*(this: NameSpaceRequestParam, nameSpace: string, value: string)
method getPackages*(this: NameSpaceRequestParam): BasicArrayList {.base, discardable.}
method getPackageProperties*(this: NameSpaceRequestParam, packageIndex: int32): HashMap {.base, discardable.}
method getValue*(this: NameSpaceRequestParam): string {.base, discardable.}
method generatePackagePropertiesHashMap*(this: NameSpaceRequestParam, properties: string): HashMap {.base, discardable.}

import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/logic/string/tokens/Tokenizer as TokenizerModule
export TokenizerModule
import org/allbinary/logic/visual/dhtml/html/name/HtmlNameMathData as HtmlNameMathDataModule
export HtmlNameMathDataModule
import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/logic/communication/http/request/NameSpaceRequestParamData as NameSpaceRequestParamDataModule
export NameSpaceRequestParamDataModule


# Java field initializers run after the base initializer
proc initFieldsNameSpaceRequestParam(this: NameSpaceRequestParam) =
    this.logUtil = LogUtil.getInstance()
    
    
    
    discard

proc initNameSpaceRequestParam*(this: NameSpaceRequestParam, nameSpace: string, value: string) =
        this.initFieldsNameSpaceRequestParam()
        this.nameSpaceVector = newBasicArrayListD()
        this.nameSpacePropertiesHashMap = StdUtil.getInstance().createHashMap()
        this.value = value
        var beginIndex: int32 = jIndexOf(nameSpace, NameSpaceRequestParamData.NAME)
        if beginIndex < 0:
            raise newJException("Exception", "Not a NameSpaceRequest")
        var packages: string = jSubstring(nameSpace, beginIndex +% NameSpaceRequestParamData.NAME.length() +% NameSpaceRequestParamData.SEP.length())
        var sepTokenizer: Tokenizer = newTokenizer(NameSpaceRequestParamData.SEP)
        var nameSpaceWithPropertiesVector: BasicArrayList = sepTokenizer.getTokensFromString(packages, newBasicArrayListD())
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST):
            this.logUtil.putF(jstr("\nSep Tokens: ") & jstr(nameSpaceWithPropertiesVector.toString()), this, "NameSpaceRequestParam()")
        var nameSpaceAndPropertiesTokenizer: Tokenizer = newTokenizer(NameSpaceRequestParamData.PROPERTIES)
        var packageIndex: int32 = 0
        let list: BasicArrayList = newBasicArrayListD()
        var index: int32 = 0
        var size: int32 = nameSpaceWithPropertiesVector.size()
        while index < size:
            var nameSpaceWithProperties: string = jCastString(nameSpaceWithPropertiesVector.get(jPostIncrement(index)))
            list.clear()
            var nameSpaceAndPropertiesVector: BasicArrayList = nameSpaceAndPropertiesTokenizer.getTokensFromString(nameSpaceWithProperties, list)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST):
                this.logUtil.putF(jstr("\nPackageName and PackageName Properties Tokens: ") & jstr(nameSpaceAndPropertiesVector.toString()), this, "NameSpaceRequestParam()")
            if nameSpaceAndPropertiesVector.size() > 0:
                var packageName: string = jCastString(nameSpaceAndPropertiesVector.get(0))
                if (jIsNil(packageName)):
                    raise newJException("Exception", "Package Name Is Null")
                this.nameSpaceVector.add(packageName)
                if nameSpaceAndPropertiesVector.size() > 1:
                    var properties: string = jCastString(nameSpaceAndPropertiesVector.get(1))
                    var packagePropertiesHashMap: HashMap = this.generatePackagePropertiesHashMap(properties)
                    this.nameSpacePropertiesHashMap.put(jstr(packageIndex), packagePropertiesHashMap)
                packageIndex = packageIndex +% 1
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST):
            this.logUtil.putF(jstr("NameSpace: ") & jstr(this.nameSpaceVector.toString()), this, "NameSpaceRequestParam()")

proc newNameSpaceRequestParam*(nameSpace: string, value: string): NameSpaceRequestParam =
    result = jnewNamed(NameSpaceRequestParam(), "org.allbinary.logic.communication.http.request.NameSpaceRequestParam")
    initNameSpaceRequestParam(result, nameSpace, value)

method getPackages*(this: NameSpaceRequestParam): BasicArrayList {.base, discardable.} =
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST):
            this.logUtil.putF(jstr("NameSpace: ") & jstr(this.nameSpaceVector.toString()), this, "getPackages()")
        return this.nameSpaceVector

method getPackageProperties*(this: NameSpaceRequestParam, packageIndex: int32): HashMap {.base, discardable.} =
        var packagePropertiesHashMap: HashMap = HashMap(JObject(this.nameSpacePropertiesHashMap.get(jstr(packageIndex))))
        if (jIsNil(packagePropertiesHashMap)):
            packagePropertiesHashMap = StdUtil.getInstance().createHashMap()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST):
            this.logUtil.putF(jstr("Package Properties: ") & jstr(packagePropertiesHashMap.toString()), this, "getPackagesProperties()")
        return packagePropertiesHashMap

method getValue*(this: NameSpaceRequestParam): string {.base, discardable.} =
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST):
            this.logUtil.putF(jstr("\nValue: ") & jstr(this.value), this, "getValue()")
        return this.value

method generatePackagePropertiesHashMap*(this: NameSpaceRequestParam, properties: string): HashMap {.base, discardable.} =
        var propertiesTokenizer: Tokenizer = newTokenizer(NameSpaceRequestParamData.PROPERTIESSEPARATOR)
        var packagePropertiesHashMap: HashMap = StdUtil.getInstance().createHashMap()
        var propertyVector: BasicArrayList = propertiesTokenizer.getTokensFromString(properties, newBasicArrayListD())
        let list: BasicArrayList = newBasicArrayListD()
        let propertyTokenizer: Tokenizer = newTokenizer(HtmlNameMathData.getInstance().EQUALS)
        var index: int32 = 0
        var size: int32 = propertyVector.size()
        while index < size:
            var property: string = jCastString(propertyVector.get(index))
            list.clear()
            var propertyNameValueVector: BasicArrayList = propertyTokenizer.getTokensFromString(property, list)
            var index2: int32 = 0
            while index2 < propertyNameValueVector.size():
                var propertyName: string = jCastString(propertyNameValueVector.get(jPostIncrement(index2)))
                if propertyNameValueVector.size() > 1:
                    var propertyValue: string = jCastString(propertyNameValueVector.get(jPostIncrement(index2)))
                    if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST):
                        this.logUtil.putF(jstr(jstr(jstr("\nProperty Name: ") & jstr(propertyName)) & jstr("\nProperty Value: ")) & jstr(propertyValue), this, "generatePackagePropertiesHashMap()")
                    packagePropertiesHashMap.put(propertyName, propertyValue)
                    discard
                else:
                    packagePropertiesHashMap.put(propertyName, StringUtil.getInstance().EMPTY_STRING)
        return packagePropertiesHashMap

