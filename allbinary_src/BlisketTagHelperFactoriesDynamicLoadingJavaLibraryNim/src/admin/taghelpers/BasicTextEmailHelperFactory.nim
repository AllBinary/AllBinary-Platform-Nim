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
    BasicTextEmailHelperFactory* = ref object of TagHelperFactoryInterface

proc newBasicTextEmailHelperFactory*(): BasicTextEmailHelperFactory
proc initBasicTextEmailHelperFactory*(this: BasicTextEmailHelperFactory)
method getInstance*(this: BasicTextEmailHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.}

var BasicTextEmailHelperFactory_CLASSNAMEValue: string
var BasicTextEmailHelperFactory_CLASSNAMESet = false
var BasicTextEmailHelperFactory_CLASSNAMEFailed = false
proc CLASSNAME*(t: typedesc[BasicTextEmailHelperFactory]): string =
    if not BasicTextEmailHelperFactory_CLASSNAMESet:
        BasicTextEmailHelperFactory_CLASSNAMESet = true
        try:
            BasicTextEmailHelperFactory_CLASSNAMEValue = "admin.taghelpers.BasicTextEmailHelper"
        except JException:
            BasicTextEmailHelperFactory_CLASSNAMEFailed = true
            raise
    elif BasicTextEmailHelperFactory_CLASSNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BasicTextEmailHelperFactory")
    BasicTextEmailHelperFactory_CLASSNAMEValue

var BasicTextEmailHelperFactory_FACTORYNAMEValue: string
var BasicTextEmailHelperFactory_FACTORYNAMESet = false
var BasicTextEmailHelperFactory_FACTORYNAMEFailed = false
proc FACTORYNAME*(t: typedesc[BasicTextEmailHelperFactory]): string =
    if not BasicTextEmailHelperFactory_FACTORYNAMESet:
        BasicTextEmailHelperFactory_FACTORYNAMESet = true
        try:
            BasicTextEmailHelperFactory_FACTORYNAMEValue = "BasicTextEmailHelperFactory"
        except JException:
            BasicTextEmailHelperFactory_FACTORYNAMEFailed = true
            raise
    elif BasicTextEmailHelperFactory_FACTORYNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BasicTextEmailHelperFactory")
    BasicTextEmailHelperFactory_FACTORYNAMEValue

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import admin/taghelpers/HelperFactory as HelperFactoryModule
export HelperFactoryModule


proc initBasicTextEmailHelperFactory*(this: BasicTextEmailHelperFactory) =
        discard
        discard

proc newBasicTextEmailHelperFactory*(): BasicTextEmailHelperFactory =
    result = jnewNamed(BasicTextEmailHelperFactory(), "admin.taghelpers.BasicTextEmailHelperFactory")
    initBasicTextEmailHelperFactory(result)

method getInstance*(this: BasicTextEmailHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        return HelperFactory.getInstance(BasicTextEmailHelperFactory.FACTORYNAME, BasicTextEmailHelperFactory.CLASSNAME, hashMap, pageContext)

