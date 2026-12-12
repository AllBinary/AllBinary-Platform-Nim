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
    InitHelperFactory* = ref object of TagHelperFactoryInterface

proc newInitHelperFactory*(): InitHelperFactory
proc initInitHelperFactory*(this: InitHelperFactory)
method getInstance*(this: InitHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.}

var InitHelperFactory_CLASSNAMEValue: string
var InitHelperFactory_CLASSNAMESet = false
var InitHelperFactory_CLASSNAMEFailed = false
proc CLASSNAME*(t: typedesc[InitHelperFactory]): string =
    if not InitHelperFactory_CLASSNAMESet:
        InitHelperFactory_CLASSNAMESet = true
        try:
            InitHelperFactory_CLASSNAMEValue = "admin.taghelpers.InitHelper"
        except JException:
            InitHelperFactory_CLASSNAMEFailed = true
            raise
    elif InitHelperFactory_CLASSNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class InitHelperFactory")
    InitHelperFactory_CLASSNAMEValue

var InitHelperFactory_FACTORYNAMEValue: string
var InitHelperFactory_FACTORYNAMESet = false
var InitHelperFactory_FACTORYNAMEFailed = false
proc FACTORYNAME*(t: typedesc[InitHelperFactory]): string =
    if not InitHelperFactory_FACTORYNAMESet:
        InitHelperFactory_FACTORYNAMESet = true
        try:
            InitHelperFactory_FACTORYNAMEValue = "InitHelperFactory"
        except JException:
            InitHelperFactory_FACTORYNAMEFailed = true
            raise
    elif InitHelperFactory_FACTORYNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class InitHelperFactory")
    InitHelperFactory_FACTORYNAMEValue

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import admin/taghelpers/HelperFactory as HelperFactoryModule
export HelperFactoryModule


proc initInitHelperFactory*(this: InitHelperFactory) =
        discard
        discard

proc newInitHelperFactory*(): InitHelperFactory =
    result = jnewNamed(InitHelperFactory(), "admin.taghelpers.InitHelperFactory")
    initInitHelperFactory(result)

method getInstance*(this: InitHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        return HelperFactory.getInstance(InitHelperFactory.FACTORYNAME, InitHelperFactory.CLASSNAME, hashMap, pageContext)

