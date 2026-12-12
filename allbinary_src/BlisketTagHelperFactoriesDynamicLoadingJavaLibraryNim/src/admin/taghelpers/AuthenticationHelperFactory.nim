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
import admin/taghelpers/TagHelperFactoryInterface as TagHelperFactoryInterfaceModule
export TagHelperFactoryInterfaceModule

type
    AuthenticationHelperFactory* = ref object of TagHelperFactoryInterface

proc newAuthenticationHelperFactory*(): AuthenticationHelperFactory
proc initAuthenticationHelperFactory*(this: AuthenticationHelperFactory)
method getInstance*(this: AuthenticationHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.}
method getInstance*(this: AuthenticationHelperFactory, hashMap: HashMap, httpServletRequest: HttpServletRequest): JObject {.discardable.}

var AuthenticationHelperFactory_CLASSNAMEValue: string
var AuthenticationHelperFactory_CLASSNAMESet = false
var AuthenticationHelperFactory_CLASSNAMEFailed = false
proc CLASSNAME*(t: typedesc[AuthenticationHelperFactory]): string =
    if not AuthenticationHelperFactory_CLASSNAMESet:
        AuthenticationHelperFactory_CLASSNAMESet = true
        try:
            AuthenticationHelperFactory_CLASSNAMEValue = "admin.taghelpers.AuthenticationHelper"
        except JException:
            AuthenticationHelperFactory_CLASSNAMEFailed = true
            raise
    elif AuthenticationHelperFactory_CLASSNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AuthenticationHelperFactory")
    AuthenticationHelperFactory_CLASSNAMEValue

var AuthenticationHelperFactory_FACTORYNAMEValue: string
var AuthenticationHelperFactory_FACTORYNAMESet = false
var AuthenticationHelperFactory_FACTORYNAMEFailed = false
proc FACTORYNAME*(t: typedesc[AuthenticationHelperFactory]): string =
    if not AuthenticationHelperFactory_FACTORYNAMESet:
        AuthenticationHelperFactory_FACTORYNAMESet = true
        try:
            AuthenticationHelperFactory_FACTORYNAMEValue = "AuthenticationHelperFactory"
        except JException:
            AuthenticationHelperFactory_FACTORYNAMEFailed = true
            raise
    elif AuthenticationHelperFactory_FACTORYNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AuthenticationHelperFactory")
    AuthenticationHelperFactory_FACTORYNAMEValue

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import admin/taghelpers/HelperFactory as HelperFactoryModule
export HelperFactoryModule


proc initAuthenticationHelperFactory*(this: AuthenticationHelperFactory) =
        discard
        discard

proc newAuthenticationHelperFactory*(): AuthenticationHelperFactory =
    result = jnewNamed(AuthenticationHelperFactory(), "admin.taghelpers.AuthenticationHelperFactory")
    initAuthenticationHelperFactory(result)

method getInstance*(this: AuthenticationHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        return HelperFactory.getInstance(AuthenticationHelperFactory.FACTORYNAME, AuthenticationHelperFactory.CLASSNAME, hashMap, pageContext)

method getInstance*(this: AuthenticationHelperFactory, hashMap: HashMap, httpServletRequest: HttpServletRequest): JObject {.discardable.} =
        return HelperFactory.getInstance(AuthenticationHelperFactory.FACTORYNAME, AuthenticationHelperFactory.CLASSNAME, hashMap, httpServletRequest)

