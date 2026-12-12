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
    InventoryRequestHelperFactory* = ref object of TagHelperFactoryInterface

proc newInventoryRequestHelperFactory*(): InventoryRequestHelperFactory
proc initInventoryRequestHelperFactory*(this: InventoryRequestHelperFactory)
method getInstance*(this: InventoryRequestHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.}

var InventoryRequestHelperFactory_CLASSNAMEValue: string
var InventoryRequestHelperFactory_CLASSNAMESet = false
var InventoryRequestHelperFactory_CLASSNAMEFailed = false
proc CLASSNAME*(t: typedesc[InventoryRequestHelperFactory]): string =
    if not InventoryRequestHelperFactory_CLASSNAMESet:
        InventoryRequestHelperFactory_CLASSNAMESet = true
        try:
            InventoryRequestHelperFactory_CLASSNAMEValue = "admin.taghelpers.InventoryRequestHelper"
        except JException:
            InventoryRequestHelperFactory_CLASSNAMEFailed = true
            raise
    elif InventoryRequestHelperFactory_CLASSNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class InventoryRequestHelperFactory")
    InventoryRequestHelperFactory_CLASSNAMEValue

var InventoryRequestHelperFactory_FACTORYNAMEValue: string
var InventoryRequestHelperFactory_FACTORYNAMESet = false
var InventoryRequestHelperFactory_FACTORYNAMEFailed = false
proc FACTORYNAME*(t: typedesc[InventoryRequestHelperFactory]): string =
    if not InventoryRequestHelperFactory_FACTORYNAMESet:
        InventoryRequestHelperFactory_FACTORYNAMESet = true
        try:
            InventoryRequestHelperFactory_FACTORYNAMEValue = "InventoryRequestHelperFactory"
        except JException:
            InventoryRequestHelperFactory_FACTORYNAMEFailed = true
            raise
    elif InventoryRequestHelperFactory_FACTORYNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class InventoryRequestHelperFactory")
    InventoryRequestHelperFactory_FACTORYNAMEValue

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import admin/taghelpers/HelperFactory as HelperFactoryModule
export HelperFactoryModule


proc initInventoryRequestHelperFactory*(this: InventoryRequestHelperFactory) =
        discard
        discard

proc newInventoryRequestHelperFactory*(): InventoryRequestHelperFactory =
    result = jnewNamed(InventoryRequestHelperFactory(), "admin.taghelpers.InventoryRequestHelperFactory")
    initInventoryRequestHelperFactory(result)

method getInstance*(this: InventoryRequestHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        return HelperFactory.getInstance(InventoryRequestHelperFactory.FACTORYNAME, InventoryRequestHelperFactory.CLASSNAME, hashMap, pageContext)

