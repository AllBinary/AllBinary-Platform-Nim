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
    SpecialItemsHelperFactory* = ref object of TagHelperFactoryInterface

proc newSpecialItemsHelperFactory*(): SpecialItemsHelperFactory
proc initSpecialItemsHelperFactory*(this: SpecialItemsHelperFactory)
method getInstance*(this: SpecialItemsHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.}

var SpecialItemsHelperFactory_CLASSNAMEValue: string
var SpecialItemsHelperFactory_CLASSNAMESet = false
var SpecialItemsHelperFactory_CLASSNAMEFailed = false
proc CLASSNAME*(t: typedesc[SpecialItemsHelperFactory]): string =
    if not SpecialItemsHelperFactory_CLASSNAMESet:
        SpecialItemsHelperFactory_CLASSNAMESet = true
        try:
            SpecialItemsHelperFactory_CLASSNAMEValue = "admin.taghelpers.SpecialItemsHelper"
        except JException:
            SpecialItemsHelperFactory_CLASSNAMEFailed = true
            raise
    elif SpecialItemsHelperFactory_CLASSNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class SpecialItemsHelperFactory")
    SpecialItemsHelperFactory_CLASSNAMEValue

var SpecialItemsHelperFactory_FACTORYNAMEValue: string
var SpecialItemsHelperFactory_FACTORYNAMESet = false
var SpecialItemsHelperFactory_FACTORYNAMEFailed = false
proc FACTORYNAME*(t: typedesc[SpecialItemsHelperFactory]): string =
    if not SpecialItemsHelperFactory_FACTORYNAMESet:
        SpecialItemsHelperFactory_FACTORYNAMESet = true
        try:
            SpecialItemsHelperFactory_FACTORYNAMEValue = "SpecialItemsHelperFactory"
        except JException:
            SpecialItemsHelperFactory_FACTORYNAMEFailed = true
            raise
    elif SpecialItemsHelperFactory_FACTORYNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class SpecialItemsHelperFactory")
    SpecialItemsHelperFactory_FACTORYNAMEValue

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import admin/taghelpers/HelperFactory as HelperFactoryModule
export HelperFactoryModule


proc initSpecialItemsHelperFactory*(this: SpecialItemsHelperFactory) =
        discard
        discard

proc newSpecialItemsHelperFactory*(): SpecialItemsHelperFactory =
    result = jnewNamed(SpecialItemsHelperFactory(), "admin.taghelpers.SpecialItemsHelperFactory")
    initSpecialItemsHelperFactory(result)

method getInstance*(this: SpecialItemsHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        return HelperFactory.getInstance(SpecialItemsHelperFactory.FACTORYNAME, SpecialItemsHelperFactory.CLASSNAME, hashMap, pageContext)

