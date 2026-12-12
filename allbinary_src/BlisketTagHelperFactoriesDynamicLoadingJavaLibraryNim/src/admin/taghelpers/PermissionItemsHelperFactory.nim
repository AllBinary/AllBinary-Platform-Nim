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
    PermissionItemsHelperFactory* = ref object of TagHelperFactoryInterface

proc newPermissionItemsHelperFactory*(): PermissionItemsHelperFactory
proc initPermissionItemsHelperFactory*(this: PermissionItemsHelperFactory)
method getInstance*(this: PermissionItemsHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.}

var PermissionItemsHelperFactory_CLASSNAMEValue: string
var PermissionItemsHelperFactory_CLASSNAMESet = false
var PermissionItemsHelperFactory_CLASSNAMEFailed = false
proc CLASSNAME*(t: typedesc[PermissionItemsHelperFactory]): string =
    if not PermissionItemsHelperFactory_CLASSNAMESet:
        PermissionItemsHelperFactory_CLASSNAMESet = true
        try:
            PermissionItemsHelperFactory_CLASSNAMEValue = "admin.taghelpers.PermissionItemsHelper"
        except JException:
            PermissionItemsHelperFactory_CLASSNAMEFailed = true
            raise
    elif PermissionItemsHelperFactory_CLASSNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PermissionItemsHelperFactory")
    PermissionItemsHelperFactory_CLASSNAMEValue

var PermissionItemsHelperFactory_FACTORYNAMEValue: string
var PermissionItemsHelperFactory_FACTORYNAMESet = false
var PermissionItemsHelperFactory_FACTORYNAMEFailed = false
proc FACTORYNAME*(t: typedesc[PermissionItemsHelperFactory]): string =
    if not PermissionItemsHelperFactory_FACTORYNAMESet:
        PermissionItemsHelperFactory_FACTORYNAMESet = true
        try:
            PermissionItemsHelperFactory_FACTORYNAMEValue = "PermissionItemsHelperFactory"
        except JException:
            PermissionItemsHelperFactory_FACTORYNAMEFailed = true
            raise
    elif PermissionItemsHelperFactory_FACTORYNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PermissionItemsHelperFactory")
    PermissionItemsHelperFactory_FACTORYNAMEValue

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import admin/taghelpers/HelperFactory as HelperFactoryModule
export HelperFactoryModule


proc initPermissionItemsHelperFactory*(this: PermissionItemsHelperFactory) =
        discard
        discard

proc newPermissionItemsHelperFactory*(): PermissionItemsHelperFactory =
    result = jnewNamed(PermissionItemsHelperFactory(), "admin.taghelpers.PermissionItemsHelperFactory")
    initPermissionItemsHelperFactory(result)

method getInstance*(this: PermissionItemsHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        return HelperFactory.getInstance(PermissionItemsHelperFactory.FACTORYNAME, PermissionItemsHelperFactory.CLASSNAME, hashMap, pageContext)

