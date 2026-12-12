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
# package taghelpers

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import admin/taghelpers/TagHelperFactoryInterface as TagHelperFactoryInterfaceModule
export TagHelperFactoryInterfaceModule

type
    ViewHelperFactory* = ref object of TagHelperFactoryInterface

proc newViewHelperFactory*(): ViewHelperFactory
proc initViewHelperFactory*(this: ViewHelperFactory)
method getInstance*(this: ViewHelperFactory, propertiesHashMap: HashMap, pageContext: PageContext): JObject {.discardable.}

var ViewHelperFactory_CLASSNAMEValue: string
var ViewHelperFactory_CLASSNAMESet = false
var ViewHelperFactory_CLASSNAMEFailed = false
proc CLASSNAME*(t: typedesc[ViewHelperFactory]): string =
    if not ViewHelperFactory_CLASSNAMESet:
        ViewHelperFactory_CLASSNAMESet = true
        try:
            ViewHelperFactory_CLASSNAMEValue = "taghelpers.ViewHelper"
        except JException:
            ViewHelperFactory_CLASSNAMEFailed = true
            raise
    elif ViewHelperFactory_CLASSNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ViewHelperFactory")
    ViewHelperFactory_CLASSNAMEValue

var ViewHelperFactory_FACTORYNAMEValue: string
var ViewHelperFactory_FACTORYNAMESet = false
var ViewHelperFactory_FACTORYNAMEFailed = false
proc FACTORYNAME*(t: typedesc[ViewHelperFactory]): string =
    if not ViewHelperFactory_FACTORYNAMESet:
        ViewHelperFactory_FACTORYNAMESet = true
        try:
            ViewHelperFactory_FACTORYNAMEValue = "taghelpers.ViewHelperFactory"
        except JException:
            ViewHelperFactory_FACTORYNAMEFailed = true
            raise
    elif ViewHelperFactory_FACTORYNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ViewHelperFactory")
    ViewHelperFactory_FACTORYNAMEValue

import admin/taghelpers/HelperFactory as HelperFactoryModule
export HelperFactoryModule
import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule


proc initViewHelperFactory*(this: ViewHelperFactory) =
        discard
        discard

proc newViewHelperFactory*(): ViewHelperFactory =
    result = jnewNamed(ViewHelperFactory(), "taghelpers.ViewHelperFactory")
    initViewHelperFactory(result)

method getInstance*(this: ViewHelperFactory, propertiesHashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        return HelperFactory.getInstance(ViewHelperFactory.FACTORYNAME, ViewHelperFactory.CLASSNAME, propertiesHashMap, pageContext)

