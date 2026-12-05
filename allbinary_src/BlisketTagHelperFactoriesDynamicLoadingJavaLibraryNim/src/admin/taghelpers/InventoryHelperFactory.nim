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
    InventoryHelperFactory* = ref object of TagHelperFactoryInterface

proc newInventoryHelperFactory*(): InventoryHelperFactory
proc initInventoryHelperFactory*(this: InventoryHelperFactory)
method getInstance*(this: InventoryHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.}

var InventoryHelperFactory_CLASSNAMEValue: string
var InventoryHelperFactory_CLASSNAMESet = false
proc CLASSNAME*(t: typedesc[InventoryHelperFactory]): string =
    if not InventoryHelperFactory_CLASSNAMESet:
        InventoryHelperFactory_CLASSNAMESet = true
        InventoryHelperFactory_CLASSNAMEValue = "admin.taghelpers.InventoryHelper"
    InventoryHelperFactory_CLASSNAMEValue

var InventoryHelperFactory_FACTORYNAMEValue: string
var InventoryHelperFactory_FACTORYNAMESet = false
proc FACTORYNAME*(t: typedesc[InventoryHelperFactory]): string =
    if not InventoryHelperFactory_FACTORYNAMESet:
        InventoryHelperFactory_FACTORYNAMESet = true
        InventoryHelperFactory_FACTORYNAMEValue = "InventoryHelperFactory"
    InventoryHelperFactory_FACTORYNAMEValue

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import admin/taghelpers/HelperFactory as HelperFactoryModule
export HelperFactoryModule


proc initInventoryHelperFactory*(this: InventoryHelperFactory) =
        discard
        discard

proc newInventoryHelperFactory*(): InventoryHelperFactory =
    result = InventoryHelperFactory()
    initInventoryHelperFactory(result)

method getInstance*(this: InventoryHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        return HelperFactory.getInstance(InventoryHelperFactory.FACTORYNAME, InventoryHelperFactory.CLASSNAME, hashMap, pageContext)

