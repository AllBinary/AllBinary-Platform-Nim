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
import admin/taghelpers/TagHelperFactory as TagHelperFactoryModule
export TagHelperFactoryModule

type
    AuthenticationRequestHelperFactory* = ref object of TagHelperFactory
        logUtil*: LogUtil

proc newAuthenticationRequestHelperFactory*(): AuthenticationRequestHelperFactory
proc initAuthenticationRequestHelperFactory*(this: AuthenticationRequestHelperFactory)
method getInstance*(this: AuthenticationRequestHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.}
method getInstance*(this: AuthenticationRequestHelperFactory, hashMap: HashMap, httpServletRequest: HttpServletRequest): JObject {.discardable.}

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import admin/taghelpers/AuthenticationRequestHelper as AuthenticationRequestHelperModule
export AuthenticationRequestHelperModule


# Java field initializers run after the base initializer
proc initFieldsAuthenticationRequestHelperFactory(this: AuthenticationRequestHelperFactory) =
    this.logUtil = LogUtil.getInstance()
    discard

proc initAuthenticationRequestHelperFactory*(this: AuthenticationRequestHelperFactory) =
        initTagHelperFactory(this)
        this.initFieldsAuthenticationRequestHelperFactory()
        discard

proc newAuthenticationRequestHelperFactory*(): AuthenticationRequestHelperFactory =
    result = jnewNamed(AuthenticationRequestHelperFactory(), "admin.taghelpers.AuthenticationRequestHelperFactory")
    initAuthenticationRequestHelperFactory(result)

method getInstance*(this: AuthenticationRequestHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        try:
            return newAuthenticationRequestHelper(hashMap, pageContext)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.GET_INSTANCE, e)
            return nil

method getInstance*(this: AuthenticationRequestHelperFactory, hashMap: HashMap, httpServletRequest: HttpServletRequest): JObject {.discardable.} =
        try:
            return newAuthenticationRequestHelper(hashMap, httpServletRequest)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.GET_INSTANCE, e)
            return nil

when declared(newAuthenticationRequestHelperFactoryHook0):
    newAuthenticationRequestHelperFactoryHook0 = proc (): TagHelperFactory = newAuthenticationRequestHelperFactory()

