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
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import admin/taghelpers/TagHelperFactory as TagHelperFactoryModule
export TagHelperFactoryModule

type
    DownloadItemsRequestHelperFactory* = ref object of TagHelperFactory
        logUtil*: LogUtil

proc newDownloadItemsRequestHelperFactory*(): DownloadItemsRequestHelperFactory
proc initDownloadItemsRequestHelperFactory*(this: DownloadItemsRequestHelperFactory)
method getInstance*(this: DownloadItemsRequestHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.}

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import admin/taghelpers/DownloadItemsRequestHelper as DownloadItemsRequestHelperModule
export DownloadItemsRequestHelperModule


# Java field initializers run after the base initializer
proc initFieldsDownloadItemsRequestHelperFactory(this: DownloadItemsRequestHelperFactory) =
    this.logUtil = LogUtil.getInstance()
    discard

proc initDownloadItemsRequestHelperFactory*(this: DownloadItemsRequestHelperFactory) =
        initTagHelperFactory(this)
        this.initFieldsDownloadItemsRequestHelperFactory()
        discard

proc newDownloadItemsRequestHelperFactory*(): DownloadItemsRequestHelperFactory =
    result = jnewNamed(DownloadItemsRequestHelperFactory(), "admin.taghelpers.DownloadItemsRequestHelperFactory")
    initDownloadItemsRequestHelperFactory(result)

method getInstance*(this: DownloadItemsRequestHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        try:
            return newDownloadItemsRequestHelper(hashMap, pageContext)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.GET_INSTANCE, e)
            return nil

when declared(newDownloadItemsRequestHelperFactoryHook0):
    newDownloadItemsRequestHelperFactoryHook0 = proc (): TagHelperFactory = newDownloadItemsRequestHelperFactory()

