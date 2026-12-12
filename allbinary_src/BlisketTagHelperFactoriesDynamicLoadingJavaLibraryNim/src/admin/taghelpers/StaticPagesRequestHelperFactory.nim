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
    StaticPagesRequestHelperFactory* = ref object of TagHelperFactoryInterface

proc newStaticPagesRequestHelperFactory*(): StaticPagesRequestHelperFactory
proc initStaticPagesRequestHelperFactory*(this: StaticPagesRequestHelperFactory)
method getInstance*(this: StaticPagesRequestHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.}

var StaticPagesRequestHelperFactory_CLASSNAMEValue: string
var StaticPagesRequestHelperFactory_CLASSNAMESet = false
var StaticPagesRequestHelperFactory_CLASSNAMEFailed = false
proc CLASSNAME*(t: typedesc[StaticPagesRequestHelperFactory]): string =
    if not StaticPagesRequestHelperFactory_CLASSNAMESet:
        StaticPagesRequestHelperFactory_CLASSNAMESet = true
        try:
            StaticPagesRequestHelperFactory_CLASSNAMEValue = "admin.taghelpers.StaticPagesRequestHelper"
        except JException:
            StaticPagesRequestHelperFactory_CLASSNAMEFailed = true
            raise
    elif StaticPagesRequestHelperFactory_CLASSNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class StaticPagesRequestHelperFactory")
    StaticPagesRequestHelperFactory_CLASSNAMEValue

var StaticPagesRequestHelperFactory_FACTORYNAMEValue: string
var StaticPagesRequestHelperFactory_FACTORYNAMESet = false
var StaticPagesRequestHelperFactory_FACTORYNAMEFailed = false
proc FACTORYNAME*(t: typedesc[StaticPagesRequestHelperFactory]): string =
    if not StaticPagesRequestHelperFactory_FACTORYNAMESet:
        StaticPagesRequestHelperFactory_FACTORYNAMESet = true
        try:
            StaticPagesRequestHelperFactory_FACTORYNAMEValue = "StaticPagesRequestHelperFactory"
        except JException:
            StaticPagesRequestHelperFactory_FACTORYNAMEFailed = true
            raise
    elif StaticPagesRequestHelperFactory_FACTORYNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class StaticPagesRequestHelperFactory")
    StaticPagesRequestHelperFactory_FACTORYNAMEValue

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import admin/taghelpers/HelperFactory as HelperFactoryModule
export HelperFactoryModule


proc initStaticPagesRequestHelperFactory*(this: StaticPagesRequestHelperFactory) =
        discard
        discard

proc newStaticPagesRequestHelperFactory*(): StaticPagesRequestHelperFactory =
    result = jnewNamed(StaticPagesRequestHelperFactory(), "admin.taghelpers.StaticPagesRequestHelperFactory")
    initStaticPagesRequestHelperFactory(result)

method getInstance*(this: StaticPagesRequestHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        return HelperFactory.getInstance(StaticPagesRequestHelperFactory.FACTORYNAME, StaticPagesRequestHelperFactory.CLASSNAME, hashMap, pageContext)

