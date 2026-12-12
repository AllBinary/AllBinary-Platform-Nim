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
    DownloadItemsHelperFactory* = ref object of TagHelperFactory
        logUtil*: LogUtil

proc newDownloadItemsHelperFactory*(): DownloadItemsHelperFactory
proc initDownloadItemsHelperFactory*(this: DownloadItemsHelperFactory)
method getInstance*(this: DownloadItemsHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.}

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import admin/taghelpers/DownloadItemsHelper as DownloadItemsHelperModule
export DownloadItemsHelperModule


# Java field initializers run after the base initializer
proc initFieldsDownloadItemsHelperFactory(this: DownloadItemsHelperFactory) =
    this.logUtil = LogUtil.getInstance()
    discard

proc initDownloadItemsHelperFactory*(this: DownloadItemsHelperFactory) =
        initTagHelperFactory(this)
        this.initFieldsDownloadItemsHelperFactory()
        discard

proc newDownloadItemsHelperFactory*(): DownloadItemsHelperFactory =
    result = jnewNamed(DownloadItemsHelperFactory(), "admin.taghelpers.DownloadItemsHelperFactory")
    initDownloadItemsHelperFactory(result)

method getInstance*(this: DownloadItemsHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        try:
            return newDownloadItemsHelper(hashMap, pageContext)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.GET_INSTANCE, e)
            return nil

when declared(newDownloadItemsHelperFactoryHook0):
    newDownloadItemsHelperFactoryHook0 = proc (): TagHelperFactory = newDownloadItemsHelperFactory()

