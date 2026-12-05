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
    UpdateOrderHelperFactory* = ref object of TagHelperFactoryInterface

proc newUpdateOrderHelperFactory*(): UpdateOrderHelperFactory
proc initUpdateOrderHelperFactory*(this: UpdateOrderHelperFactory)
method getInstance*(this: UpdateOrderHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.}

var UpdateOrderHelperFactory_CLASSNAMEValue: string
var UpdateOrderHelperFactory_CLASSNAMESet = false
proc CLASSNAME*(t: typedesc[UpdateOrderHelperFactory]): string =
    if not UpdateOrderHelperFactory_CLASSNAMESet:
        UpdateOrderHelperFactory_CLASSNAMESet = true
        UpdateOrderHelperFactory_CLASSNAMEValue = "admin.taghelpers.UpdateOrderHelper"
    UpdateOrderHelperFactory_CLASSNAMEValue

var UpdateOrderHelperFactory_FACTORYNAMEValue: string
var UpdateOrderHelperFactory_FACTORYNAMESet = false
proc FACTORYNAME*(t: typedesc[UpdateOrderHelperFactory]): string =
    if not UpdateOrderHelperFactory_FACTORYNAMESet:
        UpdateOrderHelperFactory_FACTORYNAMESet = true
        UpdateOrderHelperFactory_FACTORYNAMEValue = "UpdateOrderHelperFactory"
    UpdateOrderHelperFactory_FACTORYNAMEValue

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import admin/taghelpers/HelperFactory as HelperFactoryModule
export HelperFactoryModule


proc initUpdateOrderHelperFactory*(this: UpdateOrderHelperFactory) =
        discard
        discard

proc newUpdateOrderHelperFactory*(): UpdateOrderHelperFactory =
    result = UpdateOrderHelperFactory()
    initUpdateOrderHelperFactory(result)

method getInstance*(this: UpdateOrderHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        return HelperFactory.getInstance(UpdateOrderHelperFactory.FACTORYNAME, UpdateOrderHelperFactory.CLASSNAME, hashMap, pageContext)

