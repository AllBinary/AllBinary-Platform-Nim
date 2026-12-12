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
    AdminConfigurationRequestHelperFactory* = ref object of TagHelperFactoryInterface

proc newAdminConfigurationRequestHelperFactory*(): AdminConfigurationRequestHelperFactory
proc initAdminConfigurationRequestHelperFactory*(this: AdminConfigurationRequestHelperFactory)
method getInstance*(this: AdminConfigurationRequestHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.}

var AdminConfigurationRequestHelperFactory_CLASSNAMEValue: string
var AdminConfigurationRequestHelperFactory_CLASSNAMESet = false
var AdminConfigurationRequestHelperFactory_CLASSNAMEFailed = false
proc CLASSNAME*(t: typedesc[AdminConfigurationRequestHelperFactory]): string =
    if not AdminConfigurationRequestHelperFactory_CLASSNAMESet:
        AdminConfigurationRequestHelperFactory_CLASSNAMESet = true
        try:
            AdminConfigurationRequestHelperFactory_CLASSNAMEValue = "admin.taghelpers.AdminConfigurationRequestHelper"
        except JException:
            AdminConfigurationRequestHelperFactory_CLASSNAMEFailed = true
            raise
    elif AdminConfigurationRequestHelperFactory_CLASSNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AdminConfigurationRequestHelperFactory")
    AdminConfigurationRequestHelperFactory_CLASSNAMEValue

var AdminConfigurationRequestHelperFactory_FACTORYNAMEValue: string
var AdminConfigurationRequestHelperFactory_FACTORYNAMESet = false
var AdminConfigurationRequestHelperFactory_FACTORYNAMEFailed = false
proc FACTORYNAME*(t: typedesc[AdminConfigurationRequestHelperFactory]): string =
    if not AdminConfigurationRequestHelperFactory_FACTORYNAMESet:
        AdminConfigurationRequestHelperFactory_FACTORYNAMESet = true
        try:
            AdminConfigurationRequestHelperFactory_FACTORYNAMEValue = "AdminConfigurationRequestHelperFactory"
        except JException:
            AdminConfigurationRequestHelperFactory_FACTORYNAMEFailed = true
            raise
    elif AdminConfigurationRequestHelperFactory_FACTORYNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AdminConfigurationRequestHelperFactory")
    AdminConfigurationRequestHelperFactory_FACTORYNAMEValue

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import admin/taghelpers/HelperFactory as HelperFactoryModule
export HelperFactoryModule


proc initAdminConfigurationRequestHelperFactory*(this: AdminConfigurationRequestHelperFactory) =
        discard
        discard

proc newAdminConfigurationRequestHelperFactory*(): AdminConfigurationRequestHelperFactory =
    result = jnewNamed(AdminConfigurationRequestHelperFactory(), "admin.taghelpers.AdminConfigurationRequestHelperFactory")
    initAdminConfigurationRequestHelperFactory(result)

method getInstance*(this: AdminConfigurationRequestHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        return HelperFactory.getInstance(AdminConfigurationRequestHelperFactory.FACTORYNAME, AdminConfigurationRequestHelperFactory.CLASSNAME, hashMap, pageContext)

