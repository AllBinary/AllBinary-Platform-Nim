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
    PermissionItemsRequestHelperFactory* = ref object of TagHelperFactoryInterface

proc newPermissionItemsRequestHelperFactory*(): PermissionItemsRequestHelperFactory
proc initPermissionItemsRequestHelperFactory*(this: PermissionItemsRequestHelperFactory)
method getInstance*(this: PermissionItemsRequestHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.}

var PermissionItemsRequestHelperFactory_CLASSNAMEValue: string
var PermissionItemsRequestHelperFactory_CLASSNAMESet = false
proc CLASSNAME*(t: typedesc[PermissionItemsRequestHelperFactory]): string =
    if not PermissionItemsRequestHelperFactory_CLASSNAMESet:
        PermissionItemsRequestHelperFactory_CLASSNAMESet = true
        PermissionItemsRequestHelperFactory_CLASSNAMEValue = "admin.taghelpers.PermissionItemsRequestHelper"
    PermissionItemsRequestHelperFactory_CLASSNAMEValue

var PermissionItemsRequestHelperFactory_FACTORYNAMEValue: string
var PermissionItemsRequestHelperFactory_FACTORYNAMESet = false
proc FACTORYNAME*(t: typedesc[PermissionItemsRequestHelperFactory]): string =
    if not PermissionItemsRequestHelperFactory_FACTORYNAMESet:
        PermissionItemsRequestHelperFactory_FACTORYNAMESet = true
        PermissionItemsRequestHelperFactory_FACTORYNAMEValue = "PermissionItemsRequestHelperFactory"
    PermissionItemsRequestHelperFactory_FACTORYNAMEValue

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import admin/taghelpers/HelperFactory as HelperFactoryModule
export HelperFactoryModule


proc initPermissionItemsRequestHelperFactory*(this: PermissionItemsRequestHelperFactory) =
        discard
        discard

proc newPermissionItemsRequestHelperFactory*(): PermissionItemsRequestHelperFactory =
    result = PermissionItemsRequestHelperFactory()
    initPermissionItemsRequestHelperFactory(result)

method getInstance*(this: PermissionItemsRequestHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        return HelperFactory.getInstance(PermissionItemsRequestHelperFactory.FACTORYNAME, PermissionItemsRequestHelperFactory.CLASSNAME, hashMap, pageContext)

