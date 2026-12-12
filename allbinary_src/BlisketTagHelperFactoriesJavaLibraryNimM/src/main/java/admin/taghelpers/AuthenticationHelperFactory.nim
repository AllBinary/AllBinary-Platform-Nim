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
    AuthenticationHelperFactory* = ref object of TagHelperFactory
        logUtil*: LogUtil

proc newAuthenticationHelperFactory*(): AuthenticationHelperFactory
proc initAuthenticationHelperFactory*(this: AuthenticationHelperFactory)
method getInstance*(this: AuthenticationHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.}
method getInstance*(this: AuthenticationHelperFactory, hashMap: HashMap, httpServletRequest: HttpServletRequest): JObject {.discardable.}

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import admin/taghelpers/AuthenticationHelper as AuthenticationHelperModule
export AuthenticationHelperModule


# Java field initializers run after the base initializer
proc initFieldsAuthenticationHelperFactory(this: AuthenticationHelperFactory) =
    this.logUtil = LogUtil.getInstance()
    discard

proc initAuthenticationHelperFactory*(this: AuthenticationHelperFactory) =
        initTagHelperFactory(this)
        this.initFieldsAuthenticationHelperFactory()
        discard

proc newAuthenticationHelperFactory*(): AuthenticationHelperFactory =
    result = jnewNamed(AuthenticationHelperFactory(), "admin.taghelpers.AuthenticationHelperFactory")
    initAuthenticationHelperFactory(result)

method getInstance*(this: AuthenticationHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        try:
            return newAuthenticationHelper(hashMap, pageContext)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.GET_INSTANCE, e)
            return nil

method getInstance*(this: AuthenticationHelperFactory, hashMap: HashMap, httpServletRequest: HttpServletRequest): JObject {.discardable.} =
        try:
            return newAuthenticationHelper(hashMap, httpServletRequest)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.GET_INSTANCE, e)
            return nil

when declared(newAuthenticationHelperFactoryHook0):
    newAuthenticationHelperFactoryHook0 = proc (): TagHelperFactory = newAuthenticationHelperFactory()

