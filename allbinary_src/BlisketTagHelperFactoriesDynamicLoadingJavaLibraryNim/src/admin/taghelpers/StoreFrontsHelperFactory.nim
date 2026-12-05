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
    StoreFrontsHelperFactory* = ref object of TagHelperFactoryInterface

proc newStoreFrontsHelperFactory*(): StoreFrontsHelperFactory
proc initStoreFrontsHelperFactory*(this: StoreFrontsHelperFactory)
method getInstance*(this: StoreFrontsHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.}

var StoreFrontsHelperFactory_CLASSNAMEValue: string
var StoreFrontsHelperFactory_CLASSNAMESet = false
proc CLASSNAME*(t: typedesc[StoreFrontsHelperFactory]): string =
    if not StoreFrontsHelperFactory_CLASSNAMESet:
        StoreFrontsHelperFactory_CLASSNAMESet = true
        StoreFrontsHelperFactory_CLASSNAMEValue = "admin.taghelpers.StoreFrontsHelper"
    StoreFrontsHelperFactory_CLASSNAMEValue

var StoreFrontsHelperFactory_FACTORYNAMEValue: string
var StoreFrontsHelperFactory_FACTORYNAMESet = false
proc FACTORYNAME*(t: typedesc[StoreFrontsHelperFactory]): string =
    if not StoreFrontsHelperFactory_FACTORYNAMESet:
        StoreFrontsHelperFactory_FACTORYNAMESet = true
        StoreFrontsHelperFactory_FACTORYNAMEValue = "StoreFrontsHelperFactory"
    StoreFrontsHelperFactory_FACTORYNAMEValue

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import admin/taghelpers/HelperFactory as HelperFactoryModule
export HelperFactoryModule


proc initStoreFrontsHelperFactory*(this: StoreFrontsHelperFactory) =
        discard
        discard

proc newStoreFrontsHelperFactory*(): StoreFrontsHelperFactory =
    result = StoreFrontsHelperFactory()
    initStoreFrontsHelperFactory(result)

method getInstance*(this: StoreFrontsHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        return HelperFactory.getInstance(StoreFrontsHelperFactory.FACTORYNAME, StoreFrontsHelperFactory.CLASSNAME, hashMap, pageContext)

