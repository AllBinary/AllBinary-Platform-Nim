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
# package admin.tags

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/reflect/Method as MethodModule
export MethodModule
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import tags/CustomTagSupport as CustomTagSupportModule
export CustomTagSupportModule

type
    CustomLoaderTag* = ref object of CustomTagSupport
        logUtil*: LogUtil
        command*: string
        webappPath*: string
        propertiesHashMap*: HashMap

proc newCustomLoaderTag*(): CustomLoaderTag
proc initCustomLoaderTag*(this: CustomLoaderTag)
method setCommand*(this: CustomLoaderTag, command: string)
method setWebappPath*(this: CustomLoaderTag, value: string)
method setCustomLoaderWebappPath*(this: CustomLoaderTag)
method doStartTag*(this: CustomLoaderTag): int32 {.discardable.}

import admin/taghelpers/CustomLoaderHelperFactory as CustomLoaderHelperFactoryModule
export CustomLoaderHelperFactoryModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/communication/http/request/AbResponseHandler as AbResponseHandlerModule
export AbResponseHandlerModule
import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import org/allbinary/globals/GLOBALS2 as GLOBALS2Module
export GLOBALS2Module
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsCustomLoaderTag(this: CustomLoaderTag) =
    this.logUtil = LogUtil.getInstance()
    this.command = ""
    this.webappPath = ""
    
    discard

proc initCustomLoaderTag*(this: CustomLoaderTag) =
        initCustomTagSupport(this)
        this.initFieldsCustomLoaderTag()
        discard

proc newCustomLoaderTag*(): CustomLoaderTag =
    result = jnewNamed(CustomLoaderTag(), "admin.tags.CustomLoaderTag")
    initCustomLoaderTag(result)

method setCommand*(this: CustomLoaderTag, command: string) =
        this.command = command

method setWebappPath*(this: CustomLoaderTag, value: string) =
        this.webappPath = value

method setCustomLoaderWebappPath*(this: CustomLoaderTag) =
        try:
            var anyType: JObject = newCustomLoaderHelperFactory().getInstance(this.propertiesHashMap, this.pageContext)
            var helperClass: string = jClassName(anyType)
            var methodParams: JArray[string] = newJArrayFrom[string]([jClassName(this.webappPath)])
            var methodArgs: JArray[JObject] = newJArrayFromRefs[JObject](this.webappPath)
            var setMethod: Method = helperClass.getMethod("setWebappPath", methodParams)
            setMethod.invoke(anyType, methodArgs)
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "LicensingException"):
                let e = LicensingException(jexception)
                raise e
            else:
                let e = jexception
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGERROR):
                    this.logUtil.put(this.commonStrings.EXCEPTION, this, "setCustomLoaderWebappPath()", e)

method doStartTag*(this: CustomLoaderTag): int32 {.discardable.} =
        try:
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG):
                this.logUtil.putF(this.commonStrings.START, this, this.tagStrings.DO_START_TAG)
            if (not jIsNil(this.command)):
                this.propertiesHashMap = StdUtil.getInstance().createHashMap()
                if jCompareTo(this.command, GLOBALS2.SET) == 0:
                    this.setCustomLoaderWebappPath()
            return CustomTagSupport.SKIP_BODY
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "LicensingException"):
                let e = LicensingException(jexception)
                AbResponseHandler.sendJspTagLicensingRedirect(this.pageContext, e)
                return CustomTagSupport.SKIP_BODY
            else:
                let e = jexception
                AbResponseHandler.sendJspTagRedirect(this.pageContext, e)
                return CustomTagSupport.SKIP_BODY

when declared(newCustomLoaderTagHook0):
    newCustomLoaderTagHook0 = proc (): CustomTagSupport = newCustomLoaderTag()

