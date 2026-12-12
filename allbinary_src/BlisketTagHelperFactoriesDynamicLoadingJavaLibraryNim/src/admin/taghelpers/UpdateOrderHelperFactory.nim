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
var UpdateOrderHelperFactory_CLASSNAMEFailed = false
proc CLASSNAME*(t: typedesc[UpdateOrderHelperFactory]): string =
    if not UpdateOrderHelperFactory_CLASSNAMESet:
        UpdateOrderHelperFactory_CLASSNAMESet = true
        try:
            UpdateOrderHelperFactory_CLASSNAMEValue = "admin.taghelpers.UpdateOrderHelper"
        except JException:
            UpdateOrderHelperFactory_CLASSNAMEFailed = true
            raise
    elif UpdateOrderHelperFactory_CLASSNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UpdateOrderHelperFactory")
    UpdateOrderHelperFactory_CLASSNAMEValue

var UpdateOrderHelperFactory_FACTORYNAMEValue: string
var UpdateOrderHelperFactory_FACTORYNAMESet = false
var UpdateOrderHelperFactory_FACTORYNAMEFailed = false
proc FACTORYNAME*(t: typedesc[UpdateOrderHelperFactory]): string =
    if not UpdateOrderHelperFactory_FACTORYNAMESet:
        UpdateOrderHelperFactory_FACTORYNAMESet = true
        try:
            UpdateOrderHelperFactory_FACTORYNAMEValue = "UpdateOrderHelperFactory"
        except JException:
            UpdateOrderHelperFactory_FACTORYNAMEFailed = true
            raise
    elif UpdateOrderHelperFactory_FACTORYNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UpdateOrderHelperFactory")
    UpdateOrderHelperFactory_FACTORYNAMEValue

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import admin/taghelpers/HelperFactory as HelperFactoryModule
export HelperFactoryModule


proc initUpdateOrderHelperFactory*(this: UpdateOrderHelperFactory) =
        discard
        discard

proc newUpdateOrderHelperFactory*(): UpdateOrderHelperFactory =
    result = jnewNamed(UpdateOrderHelperFactory(), "admin.taghelpers.UpdateOrderHelperFactory")
    initUpdateOrderHelperFactory(result)

method getInstance*(this: UpdateOrderHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        return HelperFactory.getInstance(UpdateOrderHelperFactory.FACTORYNAME, UpdateOrderHelperFactory.CLASSNAME, hashMap, pageContext)

