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
    AdminConfigurationHelperFactory* = ref object of TagHelperFactoryInterface

proc newAdminConfigurationHelperFactory*(): AdminConfigurationHelperFactory
proc initAdminConfigurationHelperFactory*(this: AdminConfigurationHelperFactory)
method getInstance*(this: AdminConfigurationHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.}

var AdminConfigurationHelperFactory_CLASSNAMEValue: string
var AdminConfigurationHelperFactory_CLASSNAMESet = false
var AdminConfigurationHelperFactory_CLASSNAMEFailed = false
proc CLASSNAME*(t: typedesc[AdminConfigurationHelperFactory]): string =
    if not AdminConfigurationHelperFactory_CLASSNAMESet:
        AdminConfigurationHelperFactory_CLASSNAMESet = true
        try:
            AdminConfigurationHelperFactory_CLASSNAMEValue = "admin.taghelpers.AdminConfigurationHelper"
        except JException:
            AdminConfigurationHelperFactory_CLASSNAMEFailed = true
            raise
    elif AdminConfigurationHelperFactory_CLASSNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AdminConfigurationHelperFactory")
    AdminConfigurationHelperFactory_CLASSNAMEValue

var AdminConfigurationHelperFactory_FACTORYNAMEValue: string
var AdminConfigurationHelperFactory_FACTORYNAMESet = false
var AdminConfigurationHelperFactory_FACTORYNAMEFailed = false
proc FACTORYNAME*(t: typedesc[AdminConfigurationHelperFactory]): string =
    if not AdminConfigurationHelperFactory_FACTORYNAMESet:
        AdminConfigurationHelperFactory_FACTORYNAMESet = true
        try:
            AdminConfigurationHelperFactory_FACTORYNAMEValue = "AdminConfigurationHelperFactory"
        except JException:
            AdminConfigurationHelperFactory_FACTORYNAMEFailed = true
            raise
    elif AdminConfigurationHelperFactory_FACTORYNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AdminConfigurationHelperFactory")
    AdminConfigurationHelperFactory_FACTORYNAMEValue

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import admin/taghelpers/HelperFactory as HelperFactoryModule
export HelperFactoryModule


proc initAdminConfigurationHelperFactory*(this: AdminConfigurationHelperFactory) =
        discard
        discard

proc newAdminConfigurationHelperFactory*(): AdminConfigurationHelperFactory =
    result = jnewNamed(AdminConfigurationHelperFactory(), "admin.taghelpers.AdminConfigurationHelperFactory")
    initAdminConfigurationHelperFactory(result)

method getInstance*(this: AdminConfigurationHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        return HelperFactory.getInstance(AdminConfigurationHelperFactory.FACTORYNAME, AdminConfigurationHelperFactory.CLASSNAME, hashMap, pageContext)

