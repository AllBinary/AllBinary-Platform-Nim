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
    StoreFrontsRequestHelperFactory* = ref object of TagHelperFactoryInterface

proc newStoreFrontsRequestHelperFactory*(): StoreFrontsRequestHelperFactory
proc initStoreFrontsRequestHelperFactory*(this: StoreFrontsRequestHelperFactory)
method getInstance*(this: StoreFrontsRequestHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.}

var StoreFrontsRequestHelperFactory_CLASSNAMEValue: string
var StoreFrontsRequestHelperFactory_CLASSNAMESet = false
proc CLASSNAME*(t: typedesc[StoreFrontsRequestHelperFactory]): string =
    if not StoreFrontsRequestHelperFactory_CLASSNAMESet:
        StoreFrontsRequestHelperFactory_CLASSNAMESet = true
        StoreFrontsRequestHelperFactory_CLASSNAMEValue = "admin.taghelpers.StoreFrontsRequestHelper"
    StoreFrontsRequestHelperFactory_CLASSNAMEValue

var StoreFrontsRequestHelperFactory_FACTORYNAMEValue: string
var StoreFrontsRequestHelperFactory_FACTORYNAMESet = false
proc FACTORYNAME*(t: typedesc[StoreFrontsRequestHelperFactory]): string =
    if not StoreFrontsRequestHelperFactory_FACTORYNAMESet:
        StoreFrontsRequestHelperFactory_FACTORYNAMESet = true
        StoreFrontsRequestHelperFactory_FACTORYNAMEValue = "StoreFrontsRequestHelperFactory"
    StoreFrontsRequestHelperFactory_FACTORYNAMEValue

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import admin/taghelpers/HelperFactory as HelperFactoryModule
export HelperFactoryModule


proc initStoreFrontsRequestHelperFactory*(this: StoreFrontsRequestHelperFactory) =
        discard
        discard

proc newStoreFrontsRequestHelperFactory*(): StoreFrontsRequestHelperFactory =
    result = StoreFrontsRequestHelperFactory()
    initStoreFrontsRequestHelperFactory(result)

method getInstance*(this: StoreFrontsRequestHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        return HelperFactory.getInstance(StoreFrontsRequestHelperFactory.FACTORYNAME, StoreFrontsRequestHelperFactory.CLASSNAME, hashMap, pageContext)

