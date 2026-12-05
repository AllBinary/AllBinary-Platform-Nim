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
    DownloadItemsHelperFactory* = ref object of TagHelperFactoryInterface

proc newDownloadItemsHelperFactory*(): DownloadItemsHelperFactory
proc initDownloadItemsHelperFactory*(this: DownloadItemsHelperFactory)
method getInstance*(this: DownloadItemsHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.}

var DownloadItemsHelperFactory_CLASSNAMEValue: string
var DownloadItemsHelperFactory_CLASSNAMESet = false
proc CLASSNAME*(t: typedesc[DownloadItemsHelperFactory]): string =
    if not DownloadItemsHelperFactory_CLASSNAMESet:
        DownloadItemsHelperFactory_CLASSNAMESet = true
        DownloadItemsHelperFactory_CLASSNAMEValue = "admin.taghelpers.DownloadItemsHelper"
    DownloadItemsHelperFactory_CLASSNAMEValue

var DownloadItemsHelperFactory_FACTORYNAMEValue: string
var DownloadItemsHelperFactory_FACTORYNAMESet = false
proc FACTORYNAME*(t: typedesc[DownloadItemsHelperFactory]): string =
    if not DownloadItemsHelperFactory_FACTORYNAMESet:
        DownloadItemsHelperFactory_FACTORYNAMESet = true
        DownloadItemsHelperFactory_FACTORYNAMEValue = "DownloadItemsHelperFactory"
    DownloadItemsHelperFactory_FACTORYNAMEValue

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import admin/taghelpers/HelperFactory as HelperFactoryModule
export HelperFactoryModule


proc initDownloadItemsHelperFactory*(this: DownloadItemsHelperFactory) =
        discard
        discard

proc newDownloadItemsHelperFactory*(): DownloadItemsHelperFactory =
    result = DownloadItemsHelperFactory()
    initDownloadItemsHelperFactory(result)

method getInstance*(this: DownloadItemsHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        return HelperFactory.getInstance(DownloadItemsHelperFactory.FACTORYNAME, DownloadItemsHelperFactory.CLASSNAME, hashMap, pageContext)

