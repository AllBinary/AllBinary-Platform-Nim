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
import java/util/HashMap as HashMapModule
export HashMapModule
import java/util/Map as MapModule
export MapModule
import java/util/Set as SetModule
export SetModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule

#Note: if request is destroyed or messed up this will not work. Use fileRequestParams
type
    RequestParams* = ref object of JObject
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        map*: Map
        KEY*: string
        VALUE*: string

proc newRequestParams*(): RequestParams
proc newRequestParams*(request: HttpServletRequest): RequestParams
proc newRequestParams*(pageContext: PageContext): RequestParams
proc initRequestParams*(this: RequestParams)
proc initRequestParams*(this: RequestParams, request: HttpServletRequest)
proc initRequestParams*(this: RequestParams, pageContext: PageContext)
method setMap*(this: RequestParams, map: Map) {.base.}
method getMap*(this: RequestParams): Map {.base, discardable.}
method toXmlNode*(this: RequestParams, document: Document): Node {.base, discardable.}
method toHashMap*(this: RequestParams): HashMap {.base, discardable.}

import org/allbinary/data/tree/dom/ModDomHelper as ModDomHelperModule
export ModDomHelperModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/communication/http/request/RequestData as RequestDataModule
export RequestDataModule


# Java field initializers run after the base initializer
proc initFieldsRequestParams(this: RequestParams) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    
    this.KEY = "Key: "
    this.VALUE = " Value: "
    discard

proc initRequestParams*(this: RequestParams) =
        this.initFieldsRequestParams()
        this.logUtil.putF("New RequestParams Size: 0", this, this.commonStrings.CONSTRUCTOR)

proc newRequestParams*(): RequestParams =
    result = jnewNamed(RequestParams(), "org.allbinary.logic.communication.http.request.RequestParams")
    initRequestParams(result)

proc initRequestParams*(this: RequestParams, request: HttpServletRequest) =
        this.initFieldsRequestParams()
        this.map = request.getParameterMap()
        this.logUtil.putF(jstr("RequestParams Size: ") & jstr(this.getMap().keySet().size()), this, this.commonStrings.CONSTRUCTOR)

proc newRequestParams*(request: HttpServletRequest): RequestParams =
    result = jnewNamed(RequestParams(), "org.allbinary.logic.communication.http.request.RequestParams")
    initRequestParams(result, request)

proc initRequestParams*(this: RequestParams, pageContext: PageContext) =
        this.initFieldsRequestParams()
        this.map = pageContext.getRequest().getParameterMap()
        this.logUtil.putF(jstr("Request Params Size: ") & jstr(this.getMap().keySet().size()), this, this.commonStrings.CONSTRUCTOR)

proc newRequestParams*(pageContext: PageContext): RequestParams =
    result = jnewNamed(RequestParams(), "org.allbinary.logic.communication.http.request.RequestParams")
    initRequestParams(result, pageContext)

method setMap*(this: RequestParams, map: Map) {.base.} =
        this.map = map

method getMap*(this: RequestParams): Map {.base, discardable.} =
        return this.map

method toXmlNode*(this: RequestParams, document: Document): Node {.base, discardable.} =
        try:
            let node: Node = document.createElement(RequestData.REQUEST)
            let stringBuffer: StringMaker = newStringMaker()
            let keys: Set = this.map.keySet()
            let keyArray: JArray[JObject] = keys.toArray()
            let size: int32 = keyArray.length
            block:
                var i: int32 = 0
                while i < size:
                    defer: i = i +% 1
                    var key: string = jCastString(keyArray[i])
                    var values: JArray[string] = jObjectsToStrings(this.map.get(key))
                    stringBuffer.delete(0, stringBuffer.length())
                    stringBuffer.append(this.KEY)
                    stringBuffer.append(key)
                    stringBuffer.append(this.VALUE)
                    stringBuffer.append(values[0])
                    this.logUtil.putF(stringBuffer.toString(), this, "toXmlNode(document)")
                    node.appendChild(ModDomHelper.createNameValueNodes(document, RequestData.PARAMETER, jNewString(key), jNewString(values[0])))
            return node
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "toXmlNode(document)", e)
            return nil

method toHashMap*(this: RequestParams): HashMap {.base, discardable.} =
        var hashMap: HashMap = StdUtil.getInstance().createHashMap()
        var keys: Set = this.map.keySet()
        var keyArray: JArray[JObject] = keys.toArray()
        var size: int32 = keyArray.length
        var stringBuffer: StringMaker = newStringMaker()
        block:
            var i: int32 = 0
            while i < size:
                defer: i = i +% 1
                var key: string = jCastString(keyArray[i])
                var values: JArray[string] = jObjectsToStrings(this.map.get(key))
                hashMap.put(jNewString(key), jNewString(values[0]))
        stringBuffer.delete(0, stringBuffer.length())
        stringBuffer.append("RequestParams: ")
        stringBuffer.append(this.map.toString())
        stringBuffer.append("\ntoHashMap: ")
        stringBuffer.append(hashMap.toString())
        this.logUtil.putF(stringBuffer.toString(), this, "toHashMap()")
        return hashMap

