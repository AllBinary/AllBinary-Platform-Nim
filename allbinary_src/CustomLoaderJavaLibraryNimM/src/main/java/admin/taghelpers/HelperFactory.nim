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
# package admin.taghelpers

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/system/security/licensing/AbeClientInformationInterface as AbeClientInformationInterfaceModule
export AbeClientInformationInterfaceModule

type
    HelperFactory* = ref object of JObject
        logUtil*: LogUtil

proc newHelperFactory*(): HelperFactory
proc initHelperFactory*(this: HelperFactory)
proc getInstance*(t: typedesc[HelperFactory], abeClientInformation: AbeClientInformationInterface, factoryName: string, className: string, hashMap: HashMap, httpServletRequest: HttpServletRequest): JObject {.discardable.}
proc getInstance*(t: typedesc[HelperFactory], abeClientInformation: AbeClientInformationInterface, factoryName: string, className: string, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.}
proc getInstance*(t: typedesc[HelperFactory], abeClientInformation: AbeClientInformationInterface, factoryName: string, className: string, hashMap: HashMap, specialhashMap: HashMap, pageContext: PageContext): JObject {.discardable.}
proc getInstance*(t: typedesc[HelperFactory], abeClientInformation: AbeClientInformationInterface, factoryName: string, className: string): JObject {.discardable.}

import org/allbinary/logic/system/loader/AbeFactory as AbeFactoryModule
export AbeFactoryModule
import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsHelperFactory(this: HelperFactory) =
    this.logUtil = LogUtil.getInstance()
    discard

proc initHelperFactory*(this: HelperFactory) =
        this.initFieldsHelperFactory()
        discard

proc newHelperFactory*(): HelperFactory =
    result = jnewNamed(HelperFactory(), "admin.taghelpers.HelperFactory")
    initHelperFactory(result)

proc getInstance*(t: typedesc[HelperFactory], abeClientInformation: AbeClientInformationInterface, factoryName: string, className: string, hashMap: HashMap, httpServletRequest: HttpServletRequest): JObject {.discardable.} =
        let logUtil: LogUtil = LogUtil.getInstance()
        try:
            var params: JArray[JObject] = newJArray[JObject](2, default(JObject))
            var classes: JArray[string] = newJArray[system.string](2, "")
            let abeFactory: AbeFactory = AbeFactory.getInstance()
            classes[0] = jClassName(hashMap)
            classes[1] = abeFactory.getClass(abeClientInformation, "javax.servlet.http.HttpServletRequest")
            params[0] = JObject(JObject(hashMap))
            params[1] = JObject(JObject(httpServletRequest))
            var anyType: JObject = abeFactory.getInstance(abeClientInformation, className, classes, params)
            return anyType
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "LicensingException"):
                let e = LicensingException(jexception)
                var error: string = jstr(jstr(jstr("Failed To Get Instance Args: HashMap=") & jstr(hashMap.toString())) & jstr(" HttpServletRequest=")) & jstr(httpServletRequest)
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR):
                    logUtil.put(error, jstr(factoryName) & jstr("->HelperFactory"), "getInstance(String, String, HashMap, PageContext)", e)
                raise e
            else:
                let e = jexception
                var error: string = "Failed To Get Instance"
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR):
                    logUtil.put(error, jstr(factoryName) & jstr("->HelperFactory"), "getInstance(String, String, HashMap, PageContext)", e)
                return nil

proc getInstance*(t: typedesc[HelperFactory], abeClientInformation: AbeClientInformationInterface, factoryName: string, className: string, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        let logUtil: LogUtil = LogUtil.getInstance()
        try:
            var params: JArray[JObject] = newJArray[JObject](2, default(JObject))
            var classes: JArray[string] = newJArray[system.string](2, "")
            let abeFactory: AbeFactory = AbeFactory.getInstance()
            classes[0] = jClassName(hashMap)
            classes[1] = abeFactory.getClass(abeClientInformation, "javax.servlet.jsp.PageContext")
            params[0] = JObject(JObject(hashMap))
            params[1] = JObject(JObject(pageContext))
            var anyType: JObject = abeFactory.getInstance(abeClientInformation, className, classes, params)
            return anyType
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "LicensingException"):
                let e = LicensingException(jexception)
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR):
                    var error: string = jstr(jstr(jstr("Failed To Get Instance Args: HashMap=") & jstr(hashMap.toString())) & jstr(" PageContext=")) & jstr(pageContext)
                    logUtil.put(error, jstr(factoryName) & jstr("->HelperFactory"), "getInstance(String, String, HashMap, PageContext)", e)
                raise e
            else:
                let e = jexception
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR):
                    let commonStrings: CommonStrings = CommonStrings.getInstance()
                    logUtil.put(commonStrings.EXCEPTION, jstr(factoryName) & jstr("->HelperFactory"), "getInstance(String, String, HashMap, PageContext)", e)
                return nil

proc getInstance*(t: typedesc[HelperFactory], abeClientInformation: AbeClientInformationInterface, factoryName: string, className: string, hashMap: HashMap, specialhashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        let logUtil: LogUtil = LogUtil.getInstance()
        try:
            var params: JArray[JObject] = newJArray[JObject](3, default(JObject))
            var classes: JArray[string] = newJArray[system.string](3, "")
            let abeFactory: AbeFactory = AbeFactory.getInstance()
            classes[0] = jClassName(hashMap)
            classes[1] = jClassName(specialhashMap)
            classes[2] = abeFactory.getClass(abeClientInformation, "javax.servlet.jsp.PageContext")
            params[0] = JObject(JObject(hashMap))
            params[1] = JObject(JObject(specialhashMap))
            params[2] = JObject(JObject(pageContext))
            var anyType: JObject = abeFactory.getInstance(abeClientInformation, className, classes, params)
            return anyType
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "LicensingException"):
                let e = LicensingException(jexception)
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR):
                    var error: string = jstr(jstr(jstr("Failed To Get Instance Args: HashMap=") & jstr(hashMap.toString())) & jstr(" PageContext=")) & jstr(pageContext)
                    logUtil.put(error, jstr(factoryName) & jstr("->HelperFactory"), "getInstance(String, String, HashMap, PageContext)", e)
                raise e
            else:
                let e = jexception
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR):
                    let commonStrings: CommonStrings = CommonStrings.getInstance()
                    logUtil.put(commonStrings.EXCEPTION, jstr(factoryName) & jstr("->HelperFactory"), "getInstance(String, String, HashMap, PageContext)", e)
                return nil

proc getInstance*(t: typedesc[HelperFactory], abeClientInformation: AbeClientInformationInterface, factoryName: string, className: string): JObject {.discardable.} =
        let logUtil: LogUtil = LogUtil.getInstance()
        try:
            var anyType: JObject = AbeFactory.getInstance().getInstance(abeClientInformation, className)
            return anyType
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "LicensingException"):
                let e = LicensingException(jexception)
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR):
                    let commonStrings: CommonStrings = CommonStrings.getInstance()
                    logUtil.put(commonStrings.EXCEPTION, jstr(factoryName) & jstr("->HelperFactory"), "getInstance(String, String, HashMap, PageContext)", e)
                raise e
            else:
                let e = jexception
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR):
                    let commonStrings: CommonStrings = CommonStrings.getInstance()
                    logUtil.put(commonStrings.EXCEPTION, jstr(factoryName) & jstr("->HelperFactory"), "getInstance(String, String, HashMap, PageContext)", e)
                return nil

when defined(jStaticCheck):
    proc jStaticCheckHelperFactory() {.used.} =
        discard HelperFactory.getInstance(default(AbeClientInformationInterface), default(string), default(string), default(HashMap), default(HttpServletRequest))
        discard HelperFactory.getInstance(default(AbeClientInformationInterface), default(string), default(string), default(HashMap), default(PageContext))
        discard HelperFactory.getInstance(default(AbeClientInformationInterface), default(string), default(string), default(HashMap), default(HashMap), default(PageContext))
        discard HelperFactory.getInstance(default(AbeClientInformationInterface), default(string), default(string))


