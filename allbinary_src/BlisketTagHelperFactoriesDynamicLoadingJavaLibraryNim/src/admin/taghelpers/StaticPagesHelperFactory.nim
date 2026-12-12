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
    StaticPagesHelperFactory* = ref object of TagHelperFactoryInterface

proc newStaticPagesHelperFactory*(): StaticPagesHelperFactory
proc initStaticPagesHelperFactory*(this: StaticPagesHelperFactory)
method getInstance*(this: StaticPagesHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.}

var StaticPagesHelperFactory_CLASSNAMEValue: string
var StaticPagesHelperFactory_CLASSNAMESet = false
var StaticPagesHelperFactory_CLASSNAMEFailed = false
proc CLASSNAME*(t: typedesc[StaticPagesHelperFactory]): string =
    if not StaticPagesHelperFactory_CLASSNAMESet:
        StaticPagesHelperFactory_CLASSNAMESet = true
        try:
            StaticPagesHelperFactory_CLASSNAMEValue = "admin.taghelpers.StaticPagesHelper"
        except JException:
            StaticPagesHelperFactory_CLASSNAMEFailed = true
            raise
    elif StaticPagesHelperFactory_CLASSNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class StaticPagesHelperFactory")
    StaticPagesHelperFactory_CLASSNAMEValue

var StaticPagesHelperFactory_FACTORYNAMEValue: string
var StaticPagesHelperFactory_FACTORYNAMESet = false
var StaticPagesHelperFactory_FACTORYNAMEFailed = false
proc FACTORYNAME*(t: typedesc[StaticPagesHelperFactory]): string =
    if not StaticPagesHelperFactory_FACTORYNAMESet:
        StaticPagesHelperFactory_FACTORYNAMESet = true
        try:
            StaticPagesHelperFactory_FACTORYNAMEValue = "StaticPagesHelperFactory"
        except JException:
            StaticPagesHelperFactory_FACTORYNAMEFailed = true
            raise
    elif StaticPagesHelperFactory_FACTORYNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class StaticPagesHelperFactory")
    StaticPagesHelperFactory_FACTORYNAMEValue

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import admin/taghelpers/HelperFactory as HelperFactoryModule
export HelperFactoryModule


proc initStaticPagesHelperFactory*(this: StaticPagesHelperFactory) =
        discard
        discard

proc newStaticPagesHelperFactory*(): StaticPagesHelperFactory =
    result = jnewNamed(StaticPagesHelperFactory(), "admin.taghelpers.StaticPagesHelperFactory")
    initStaticPagesHelperFactory(result)

method getInstance*(this: StaticPagesHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        return HelperFactory.getInstance(StaticPagesHelperFactory.FACTORYNAME, StaticPagesHelperFactory.CLASSNAME, hashMap, pageContext)

