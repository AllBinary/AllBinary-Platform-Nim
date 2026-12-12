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
import java/util/Enumeration as EnumerationModule
export EnumerationModule
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/allbinary/logic/communication/http/request/AbeHttpRequestInfoData as AbeHttpRequestInfoDataModule
export AbeHttpRequestInfoDataModule

type
    AbeHttpRequestInfo* = ref object of JObject
        NAME*: string
        abeHttpRequestInfoData*: AbeHttpRequestInfoData
        commonSeps*: CommonSeps
        httpUserAgent*: string
        remoteAddress*: string
        remoteHost*: string
        remoteHostByAddr*: string
        remotePort*: string
        requestedFilePath*: string

proc newAbeHttpRequestInfo*(hashMap: HashMap): AbeHttpRequestInfo
proc newAbeHttpRequestInfo*(httpServletRequest: HttpServletRequest): AbeHttpRequestInfo
proc initAbeHttpRequestInfo*(this: AbeHttpRequestInfo, hashMap: HashMap)
proc initAbeHttpRequestInfo*(this: AbeHttpRequestInfo, httpServletRequest: HttpServletRequest)
method toHashMap*(this: AbeHttpRequestInfo): HashMap {.base, discardable.}
method toVector*(this: AbeHttpRequestInfo): BasicArrayList {.base, discardable.}
method toString*(this: AbeHttpRequestInfo): string {.discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule


# Java field initializers run after the base initializer
proc initFieldsAbeHttpRequestInfo(this: AbeHttpRequestInfo) =
    this.NAME = "AbeHttpRequestInfo"
    this.abeHttpRequestInfoData = AbeHttpRequestInfoData.getInstance()
    this.commonSeps = CommonSeps.getInstance()
    
    
    
    
    
    
    discard

proc initAbeHttpRequestInfo*(this: AbeHttpRequestInfo, hashMap: HashMap) =
        this.initFieldsAbeHttpRequestInfo()
        var stringUtil: StringUtil = StringUtil.getInstance()
        this.httpUserAgent = stringUtil.getNonNull(jCastString(hashMap.get(this.abeHttpRequestInfoData.HTTP_USER_AGENT)))
        this.remoteAddress = stringUtil.getNonNull(jCastString(hashMap.get(this.abeHttpRequestInfoData.REMOTE_ADDRESS)))
        this.remoteHost = stringUtil.getNonNull(jCastString(hashMap.get(this.abeHttpRequestInfoData.REMOTE_HOST)))
        this.remoteHostByAddr = stringUtil.getNonNull(jCastString(hashMap.get(this.abeHttpRequestInfoData.REMOTE_HOST_BY_ADDRESS)))
        this.remotePort = stringUtil.getNonNull(jCastString(hashMap.get(this.abeHttpRequestInfoData.REMOTE_PORT)))
        this.requestedFilePath = stringUtil.getNonNull(jCastString(hashMap.get(this.abeHttpRequestInfoData.REQUEST_FILE_PATH)))

proc newAbeHttpRequestInfo*(hashMap: HashMap): AbeHttpRequestInfo =
    result = jnewNamed(AbeHttpRequestInfo(), "org.allbinary.logic.communication.http.request.AbeHttpRequestInfo")
    initAbeHttpRequestInfo(result, hashMap)

proc initAbeHttpRequestInfo*(this: AbeHttpRequestInfo, httpServletRequest: HttpServletRequest) =
        this.initFieldsAbeHttpRequestInfo()
        let stringUtil: StringUtil = StringUtil.getInstance()
        this.httpUserAgent = stringUtil.EMPTY_STRING
        var enumuration: Enumeration = httpServletRequest.getHeaderNames()
        while enumuration.hasMoreElements():
            var key: string = jCastString(enumuration.nextElement())
            var value: string = httpServletRequest.getHeader(key)
            if jIndexOf(key, "user") >= 0:
                this.httpUserAgent = jstr(jstr(jstr("key: ") & jstr(key)) & jstr(" value: ")) & jstr(value)
        this.remoteHostByAddr = stringUtil.EMPTY_STRING
        this.remoteAddress = httpServletRequest.getRemoteAddr()
        this.remoteHost = httpServletRequest.getRemoteHost()
        this.requestedFilePath = httpServletRequest.getServletPath()
        this.remotePort = jstr(httpServletRequest.getRemotePort())

proc newAbeHttpRequestInfo*(httpServletRequest: HttpServletRequest): AbeHttpRequestInfo =
    result = jnewNamed(AbeHttpRequestInfo(), "org.allbinary.logic.communication.http.request.AbeHttpRequestInfo")
    initAbeHttpRequestInfo(result, httpServletRequest)

method toHashMap*(this: AbeHttpRequestInfo): HashMap {.base, discardable.} =
        var hashMap: HashMap = StdUtil.getInstance().createHashMap()
        hashMap.put(this.abeHttpRequestInfoData.HTTP_USER_AGENT, this.httpUserAgent)
        hashMap.put(this.abeHttpRequestInfoData.REMOTE_ADDRESS, this.remoteAddress)
        hashMap.put(this.abeHttpRequestInfoData.REMOTE_HOST, this.remoteHost)
        hashMap.put(this.abeHttpRequestInfoData.REMOTE_HOST_BY_ADDRESS, this.remoteHostByAddr)
        hashMap.put(this.abeHttpRequestInfoData.REMOTE_PORT, this.remotePort)
        hashMap.put(this.abeHttpRequestInfoData.REQUEST_FILE_PATH, this.requestedFilePath)
        return hashMap

method toVector*(this: AbeHttpRequestInfo): BasicArrayList {.base, discardable.} =
        var vector: BasicArrayList = newBasicArrayListD()
        vector.add(this.httpUserAgent)
        vector.add(this.remoteAddress)
        vector.add(this.remoteHost)
        vector.add(this.remoteHostByAddr)
        vector.add(this.remotePort)
        vector.add(this.requestedFilePath)
        return vector

method toString*(this: AbeHttpRequestInfo): string {.discardable.} =
        return newStringMaker().append(this.NAME).append(this.commonSeps.COLON_SEP).append(this.abeHttpRequestInfoData.HTTP_USER_AGENT).append(this.commonSeps.COLON_SEP).append(this.httpUserAgent).append(this.commonSeps.SPACE).append(this.abeHttpRequestInfoData.REMOTE_ADDRESS).append(this.commonSeps.COLON_SEP).append(this.remoteAddress).append(this.commonSeps.SPACE).append(this.abeHttpRequestInfoData.REMOTE_HOST).append(this.commonSeps.COLON_SEP).append(this.remoteHost).append(this.commonSeps.SPACE).append(this.abeHttpRequestInfoData.REMOTE_HOST_BY_ADDRESS).append(this.commonSeps.COLON_SEP).append(this.remoteHostByAddr).append(this.commonSeps.SPACE).append(this.abeHttpRequestInfoData.REMOTE_PORT).append(this.commonSeps.COLON_SEP).append(this.remotePort).append(this.commonSeps.SPACE).append(this.abeHttpRequestInfoData.REQUEST_FILE_PATH).append(this.commonSeps.COLON_SEP).append(this.requestedFilePath).toString()

