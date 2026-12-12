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
    LogHelperFactory* = ref object of TagHelperFactoryInterface

proc newLogHelperFactory*(): LogHelperFactory
proc initLogHelperFactory*(this: LogHelperFactory)
method getInstance*(this: LogHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.}

var LogHelperFactory_CLASSNAMEValue: string
var LogHelperFactory_CLASSNAMESet = false
var LogHelperFactory_CLASSNAMEFailed = false
proc CLASSNAME*(t: typedesc[LogHelperFactory]): string =
    if not LogHelperFactory_CLASSNAMESet:
        LogHelperFactory_CLASSNAMESet = true
        try:
            LogHelperFactory_CLASSNAMEValue = "admin.taghelpers.LogHelper"
        except JException:
            LogHelperFactory_CLASSNAMEFailed = true
            raise
    elif LogHelperFactory_CLASSNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class LogHelperFactory")
    LogHelperFactory_CLASSNAMEValue

var LogHelperFactory_FACTORYNAMEValue: string
var LogHelperFactory_FACTORYNAMESet = false
var LogHelperFactory_FACTORYNAMEFailed = false
proc FACTORYNAME*(t: typedesc[LogHelperFactory]): string =
    if not LogHelperFactory_FACTORYNAMESet:
        LogHelperFactory_FACTORYNAMESet = true
        try:
            LogHelperFactory_FACTORYNAMEValue = "LogelperFactory"
        except JException:
            LogHelperFactory_FACTORYNAMEFailed = true
            raise
    elif LogHelperFactory_FACTORYNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class LogHelperFactory")
    LogHelperFactory_FACTORYNAMEValue

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import admin/taghelpers/HelperFactory as HelperFactoryModule
export HelperFactoryModule


proc initLogHelperFactory*(this: LogHelperFactory) =
        discard
        discard

proc newLogHelperFactory*(): LogHelperFactory =
    result = jnewNamed(LogHelperFactory(), "admin.taghelpers.LogHelperFactory")
    initLogHelperFactory(result)

method getInstance*(this: LogHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        return HelperFactory.getInstance(LogHelperFactory.FACTORYNAME, LogHelperFactory.CLASSNAME, hashMap, pageContext)

