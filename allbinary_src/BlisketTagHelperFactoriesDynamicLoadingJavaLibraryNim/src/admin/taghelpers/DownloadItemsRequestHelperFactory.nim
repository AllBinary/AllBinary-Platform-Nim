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
    DownloadItemsRequestHelperFactory* = ref object of TagHelperFactoryInterface

proc newDownloadItemsRequestHelperFactory*(): DownloadItemsRequestHelperFactory
proc initDownloadItemsRequestHelperFactory*(this: DownloadItemsRequestHelperFactory)
method getInstance*(this: DownloadItemsRequestHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.}

var DownloadItemsRequestHelperFactory_CLASSNAMEValue: string
var DownloadItemsRequestHelperFactory_CLASSNAMESet = false
var DownloadItemsRequestHelperFactory_CLASSNAMEFailed = false
proc CLASSNAME*(t: typedesc[DownloadItemsRequestHelperFactory]): string =
    if not DownloadItemsRequestHelperFactory_CLASSNAMESet:
        DownloadItemsRequestHelperFactory_CLASSNAMESet = true
        try:
            DownloadItemsRequestHelperFactory_CLASSNAMEValue = "admin.taghelpers.DownloadItemsRequestHelper"
        except JException:
            DownloadItemsRequestHelperFactory_CLASSNAMEFailed = true
            raise
    elif DownloadItemsRequestHelperFactory_CLASSNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class DownloadItemsRequestHelperFactory")
    DownloadItemsRequestHelperFactory_CLASSNAMEValue

var DownloadItemsRequestHelperFactory_FACTORYNAMEValue: string
var DownloadItemsRequestHelperFactory_FACTORYNAMESet = false
var DownloadItemsRequestHelperFactory_FACTORYNAMEFailed = false
proc FACTORYNAME*(t: typedesc[DownloadItemsRequestHelperFactory]): string =
    if not DownloadItemsRequestHelperFactory_FACTORYNAMESet:
        DownloadItemsRequestHelperFactory_FACTORYNAMESet = true
        try:
            DownloadItemsRequestHelperFactory_FACTORYNAMEValue = "DownloadItemsRequestHelperFactory"
        except JException:
            DownloadItemsRequestHelperFactory_FACTORYNAMEFailed = true
            raise
    elif DownloadItemsRequestHelperFactory_FACTORYNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class DownloadItemsRequestHelperFactory")
    DownloadItemsRequestHelperFactory_FACTORYNAMEValue

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import admin/taghelpers/HelperFactory as HelperFactoryModule
export HelperFactoryModule


proc initDownloadItemsRequestHelperFactory*(this: DownloadItemsRequestHelperFactory) =
        discard
        discard

proc newDownloadItemsRequestHelperFactory*(): DownloadItemsRequestHelperFactory =
    result = jnewNamed(DownloadItemsRequestHelperFactory(), "admin.taghelpers.DownloadItemsRequestHelperFactory")
    initDownloadItemsRequestHelperFactory(result)

method getInstance*(this: DownloadItemsRequestHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        return HelperFactory.getInstance(DownloadItemsRequestHelperFactory.FACTORYNAME, DownloadItemsRequestHelperFactory.CLASSNAME, hashMap, pageContext)

