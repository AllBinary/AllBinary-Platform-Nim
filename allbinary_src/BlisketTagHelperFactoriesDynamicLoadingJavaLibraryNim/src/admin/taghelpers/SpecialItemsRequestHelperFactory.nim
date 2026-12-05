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
    SpecialItemsRequestHelperFactory* = ref object of TagHelperFactoryInterface

proc newSpecialItemsRequestHelperFactory*(): SpecialItemsRequestHelperFactory
proc initSpecialItemsRequestHelperFactory*(this: SpecialItemsRequestHelperFactory)
method getInstance*(this: SpecialItemsRequestHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.}

var SpecialItemsRequestHelperFactory_CLASSNAMEValue: string
var SpecialItemsRequestHelperFactory_CLASSNAMESet = false
proc CLASSNAME*(t: typedesc[SpecialItemsRequestHelperFactory]): string =
    if not SpecialItemsRequestHelperFactory_CLASSNAMESet:
        SpecialItemsRequestHelperFactory_CLASSNAMESet = true
        SpecialItemsRequestHelperFactory_CLASSNAMEValue = "admin.taghelpers.SpecialItemsRequestHelper"
    SpecialItemsRequestHelperFactory_CLASSNAMEValue

var SpecialItemsRequestHelperFactory_FACTORYNAMEValue: string
var SpecialItemsRequestHelperFactory_FACTORYNAMESet = false
proc FACTORYNAME*(t: typedesc[SpecialItemsRequestHelperFactory]): string =
    if not SpecialItemsRequestHelperFactory_FACTORYNAMESet:
        SpecialItemsRequestHelperFactory_FACTORYNAMESet = true
        SpecialItemsRequestHelperFactory_FACTORYNAMEValue = "SpecialItemsRequestHelperFactory"
    SpecialItemsRequestHelperFactory_FACTORYNAMEValue

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import admin/taghelpers/HelperFactory as HelperFactoryModule
export HelperFactoryModule


proc initSpecialItemsRequestHelperFactory*(this: SpecialItemsRequestHelperFactory) =
        discard
        discard

proc newSpecialItemsRequestHelperFactory*(): SpecialItemsRequestHelperFactory =
    result = SpecialItemsRequestHelperFactory()
    initSpecialItemsRequestHelperFactory(result)

method getInstance*(this: SpecialItemsRequestHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        return HelperFactory.getInstance(SpecialItemsRequestHelperFactory.FACTORYNAME, SpecialItemsRequestHelperFactory.CLASSNAME, hashMap, pageContext)

