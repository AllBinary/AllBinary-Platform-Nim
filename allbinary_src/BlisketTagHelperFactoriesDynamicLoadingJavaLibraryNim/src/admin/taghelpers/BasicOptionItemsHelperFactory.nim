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
    BasicOptionItemsHelperFactory* = ref object of TagHelperFactoryInterface

proc newBasicOptionItemsHelperFactory*(): BasicOptionItemsHelperFactory
proc initBasicOptionItemsHelperFactory*(this: BasicOptionItemsHelperFactory)
method getInstance*(this: BasicOptionItemsHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.}

var BasicOptionItemsHelperFactory_CLASSNAMEValue: string
var BasicOptionItemsHelperFactory_CLASSNAMESet = false
proc CLASSNAME*(t: typedesc[BasicOptionItemsHelperFactory]): string =
    if not BasicOptionItemsHelperFactory_CLASSNAMESet:
        BasicOptionItemsHelperFactory_CLASSNAMESet = true
        BasicOptionItemsHelperFactory_CLASSNAMEValue = "admin.taghelpers.BasicOptionItemsHelper"
    BasicOptionItemsHelperFactory_CLASSNAMEValue

var BasicOptionItemsHelperFactory_FACTORYNAMEValue: string
var BasicOptionItemsHelperFactory_FACTORYNAMESet = false
proc FACTORYNAME*(t: typedesc[BasicOptionItemsHelperFactory]): string =
    if not BasicOptionItemsHelperFactory_FACTORYNAMESet:
        BasicOptionItemsHelperFactory_FACTORYNAMESet = true
        BasicOptionItemsHelperFactory_FACTORYNAMEValue = "BasicOptionItemsHelperFactory"
    BasicOptionItemsHelperFactory_FACTORYNAMEValue

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import admin/taghelpers/HelperFactory as HelperFactoryModule
export HelperFactoryModule


proc initBasicOptionItemsHelperFactory*(this: BasicOptionItemsHelperFactory) =
        discard
        discard

proc newBasicOptionItemsHelperFactory*(): BasicOptionItemsHelperFactory =
    result = BasicOptionItemsHelperFactory()
    initBasicOptionItemsHelperFactory(result)

method getInstance*(this: BasicOptionItemsHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        return HelperFactory.getInstance(BasicOptionItemsHelperFactory.FACTORYNAME, BasicOptionItemsHelperFactory.CLASSNAME, hashMap, pageContext)

