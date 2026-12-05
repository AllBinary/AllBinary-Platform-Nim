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
proc CLASSNAME*(t: typedesc[DownloadItemsRequestHelperFactory]): string =
    if not DownloadItemsRequestHelperFactory_CLASSNAMESet:
        DownloadItemsRequestHelperFactory_CLASSNAMESet = true
        DownloadItemsRequestHelperFactory_CLASSNAMEValue = "admin.taghelpers.DownloadItemsRequestHelper"
    DownloadItemsRequestHelperFactory_CLASSNAMEValue

var DownloadItemsRequestHelperFactory_FACTORYNAMEValue: string
var DownloadItemsRequestHelperFactory_FACTORYNAMESet = false
proc FACTORYNAME*(t: typedesc[DownloadItemsRequestHelperFactory]): string =
    if not DownloadItemsRequestHelperFactory_FACTORYNAMESet:
        DownloadItemsRequestHelperFactory_FACTORYNAMESet = true
        DownloadItemsRequestHelperFactory_FACTORYNAMEValue = "DownloadItemsRequestHelperFactory"
    DownloadItemsRequestHelperFactory_FACTORYNAMEValue

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import admin/taghelpers/HelperFactory as HelperFactoryModule
export HelperFactoryModule


proc initDownloadItemsRequestHelperFactory*(this: DownloadItemsRequestHelperFactory) =
        discard
        discard

proc newDownloadItemsRequestHelperFactory*(): DownloadItemsRequestHelperFactory =
    result = DownloadItemsRequestHelperFactory()
    initDownloadItemsRequestHelperFactory(result)

method getInstance*(this: DownloadItemsRequestHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        return HelperFactory.getInstance(DownloadItemsRequestHelperFactory.FACTORYNAME, DownloadItemsRequestHelperFactory.CLASSNAME, hashMap, pageContext)

