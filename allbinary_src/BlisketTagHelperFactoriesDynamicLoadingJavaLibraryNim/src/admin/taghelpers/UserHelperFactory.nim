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
    UserHelperFactory* = ref object of TagHelperFactoryInterface

proc newUserHelperFactory*(): UserHelperFactory
proc initUserHelperFactory*(this: UserHelperFactory)
method getInstance*(this: UserHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.}

var UserHelperFactory_CLASSNAMEValue: string
var UserHelperFactory_CLASSNAMESet = false
var UserHelperFactory_CLASSNAMEFailed = false
proc CLASSNAME*(t: typedesc[UserHelperFactory]): string =
    if not UserHelperFactory_CLASSNAMESet:
        UserHelperFactory_CLASSNAMESet = true
        try:
            UserHelperFactory_CLASSNAMEValue = "admin.taghelpers.UserHelper"
        except JException:
            UserHelperFactory_CLASSNAMEFailed = true
            raise
    elif UserHelperFactory_CLASSNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UserHelperFactory")
    UserHelperFactory_CLASSNAMEValue

var UserHelperFactory_FACTORYNAMEValue: string
var UserHelperFactory_FACTORYNAMESet = false
var UserHelperFactory_FACTORYNAMEFailed = false
proc FACTORYNAME*(t: typedesc[UserHelperFactory]): string =
    if not UserHelperFactory_FACTORYNAMESet:
        UserHelperFactory_FACTORYNAMESet = true
        try:
            UserHelperFactory_FACTORYNAMEValue = "UserHelperFactory"
        except JException:
            UserHelperFactory_FACTORYNAMEFailed = true
            raise
    elif UserHelperFactory_FACTORYNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UserHelperFactory")
    UserHelperFactory_FACTORYNAMEValue

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import admin/taghelpers/HelperFactory as HelperFactoryModule
export HelperFactoryModule


proc initUserHelperFactory*(this: UserHelperFactory) =
        discard
        discard

proc newUserHelperFactory*(): UserHelperFactory =
    result = jnewNamed(UserHelperFactory(), "admin.taghelpers.UserHelperFactory")
    initUserHelperFactory(result)

method getInstance*(this: UserHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        return HelperFactory.getInstance(UserHelperFactory.FACTORYNAME, UserHelperFactory.CLASSNAME, hashMap, pageContext)

