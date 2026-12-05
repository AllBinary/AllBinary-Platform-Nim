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
    AuthenticationRequestHelperFactory* = ref object of TagHelperFactoryInterface

proc newAuthenticationRequestHelperFactory*(): AuthenticationRequestHelperFactory
proc initAuthenticationRequestHelperFactory*(this: AuthenticationRequestHelperFactory)
method getInstance*(this: AuthenticationRequestHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.}
method getInstance*(this: AuthenticationRequestHelperFactory, hashMap: HashMap, httpServletRequest: HttpServletRequest): JObject {.discardable.}

var AuthenticationRequestHelperFactory_CLASSNAMEValue: string
var AuthenticationRequestHelperFactory_CLASSNAMESet = false
proc CLASSNAME*(t: typedesc[AuthenticationRequestHelperFactory]): string =
    if not AuthenticationRequestHelperFactory_CLASSNAMESet:
        AuthenticationRequestHelperFactory_CLASSNAMESet = true
        AuthenticationRequestHelperFactory_CLASSNAMEValue = "admin.taghelpers.AuthenticationRequestHelper"
    AuthenticationRequestHelperFactory_CLASSNAMEValue

var AuthenticationRequestHelperFactory_FACTORYNAMEValue: string
var AuthenticationRequestHelperFactory_FACTORYNAMESet = false
proc FACTORYNAME*(t: typedesc[AuthenticationRequestHelperFactory]): string =
    if not AuthenticationRequestHelperFactory_FACTORYNAMESet:
        AuthenticationRequestHelperFactory_FACTORYNAMESet = true
        AuthenticationRequestHelperFactory_FACTORYNAMEValue = "AuthenticationRequestHelperFactory"
    AuthenticationRequestHelperFactory_FACTORYNAMEValue

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import admin/taghelpers/HelperFactory as HelperFactoryModule
export HelperFactoryModule


proc initAuthenticationRequestHelperFactory*(this: AuthenticationRequestHelperFactory) =
        discard
        discard

proc newAuthenticationRequestHelperFactory*(): AuthenticationRequestHelperFactory =
    result = AuthenticationRequestHelperFactory()
    initAuthenticationRequestHelperFactory(result)

method getInstance*(this: AuthenticationRequestHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        return HelperFactory.getInstance(AuthenticationRequestHelperFactory.FACTORYNAME, AuthenticationRequestHelperFactory.CLASSNAME, hashMap, pageContext)

method getInstance*(this: AuthenticationRequestHelperFactory, hashMap: HashMap, httpServletRequest: HttpServletRequest): JObject {.discardable.} =
        return HelperFactory.getInstance(AuthenticationRequestHelperFactory.FACTORYNAME, AuthenticationRequestHelperFactory.CLASSNAME, hashMap, httpServletRequest)

