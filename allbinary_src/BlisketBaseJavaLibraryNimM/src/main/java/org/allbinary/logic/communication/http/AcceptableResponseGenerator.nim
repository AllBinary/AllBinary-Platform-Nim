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
# package org.allbinary.logic.communication.http

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule

type
    AcceptableResponseGenerator* = ref object of JObject
        logUtil*: LogUtil

proc newAcceptableResponseGenerator*(): AcceptableResponseGenerator
proc initAcceptableResponseGenerator*(this: AcceptableResponseGenerator)
proc getInstance*(t: typedesc[AcceptableResponseGenerator]): AcceptableResponseGenerator {.discardable.}
method get*(this: AcceptableResponseGenerator, httpServletRequest: HttpServletRequest): string {.base, discardable.}

import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/logic/communication/http/AcceptableResponseUtil as AcceptableResponseUtilModule
export AcceptableResponseUtilModule

var AcceptableResponseGenerator_instanceValue: AcceptableResponseGenerator
var AcceptableResponseGenerator_instanceSet = false
var AcceptableResponseGenerator_instanceFailed = false
proc instance*(t: typedesc[AcceptableResponseGenerator]): AcceptableResponseGenerator =
    if not AcceptableResponseGenerator_instanceSet:
        AcceptableResponseGenerator_instanceSet = true
        try:
            AcceptableResponseGenerator_instanceValue = newAcceptableResponseGenerator()
        except JException:
            AcceptableResponseGenerator_instanceFailed = true
            raise
    elif AcceptableResponseGenerator_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AcceptableResponseGenerator")
    AcceptableResponseGenerator_instanceValue


# Java field initializers run after the base initializer
proc initFieldsAcceptableResponseGenerator(this: AcceptableResponseGenerator) =
    this.logUtil = LogUtil.getInstance()
    discard

proc getInstance*(t: typedesc[AcceptableResponseGenerator]): AcceptableResponseGenerator {.discardable.} =
        return AcceptableResponseGenerator.instance

proc initAcceptableResponseGenerator*(this: AcceptableResponseGenerator) =
        this.initFieldsAcceptableResponseGenerator()
        discard

proc newAcceptableResponseGenerator*(): AcceptableResponseGenerator =
    result = jnewNamed(AcceptableResponseGenerator(), "org.allbinary.logic.communication.http.AcceptableResponseGenerator")
    initAcceptableResponseGenerator(result)

method get*(this: AcceptableResponseGenerator, httpServletRequest: HttpServletRequest): string {.base, discardable.} =
        let commonStrings: CommonStrings = CommonStrings.getInstance()
        try:
            var acceptableResponseUtil: AcceptableResponseUtil = AcceptableResponseUtil.getInstance()
            var acceptable: string = httpServletRequest.getHeader("accept")
            var jresult: string = acceptableResponseUtil.getTagName(0)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTP):
                this.logUtil.putF(jstr("Request Type: ") & jstr(acceptable), this, commonStrings.GET)
            if (not jIsNil(acceptable)):
                var size: int32 = acceptableResponseUtil.size()
                block:
                    var index: int32 = 0
                    while index < size:
                        defer: index = index +% 1
                        if jCompareTo(acceptable, acceptableResponseUtil.get(index)) == 0:
                            jresult = acceptableResponseUtil.getTagName(index)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTP):
                this.logUtil.putF(jstr("Response Type: ") & jstr(jresult), this, commonStrings.GET)
            return jresult
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPERROR):
                this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET, e)
            raise e

when defined(jStaticCheck):
    proc jStaticCheckAcceptableResponseGenerator() {.used.} =
        discard AcceptableResponseGenerator.getInstance()
        discard AcceptableResponseGenerator.instance


when defined(jClinits):
    proc jclinitAcceptableResponseGenerator*() =
        discard AcceptableResponseGenerator.instance


