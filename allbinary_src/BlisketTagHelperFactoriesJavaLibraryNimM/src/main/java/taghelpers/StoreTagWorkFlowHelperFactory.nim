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
import admin/taghelpers/TagHelperFactory as TagHelperFactoryModule
export TagHelperFactoryModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule

type
    StoreTagWorkFlowHelperFactory* = ref object of TagHelperFactory
        logUtil*: LogUtil

proc newStoreTagWorkFlowHelperFactory*(): StoreTagWorkFlowHelperFactory
proc initStoreTagWorkFlowHelperFactory*(this: StoreTagWorkFlowHelperFactory)
method getInstance*(this: StoreTagWorkFlowHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.}

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import taghelpers/StoreTagWorkFlowHelper as StoreTagWorkFlowHelperModule
export StoreTagWorkFlowHelperModule


# Java field initializers run after the base initializer
proc initFieldsStoreTagWorkFlowHelperFactory(this: StoreTagWorkFlowHelperFactory) =
    this.logUtil = LogUtil.getInstance()
    discard

proc initStoreTagWorkFlowHelperFactory*(this: StoreTagWorkFlowHelperFactory) =
        initTagHelperFactory(this)
        this.initFieldsStoreTagWorkFlowHelperFactory()
        discard

proc newStoreTagWorkFlowHelperFactory*(): StoreTagWorkFlowHelperFactory =
    result = jnewNamed(StoreTagWorkFlowHelperFactory(), "taghelpers.StoreTagWorkFlowHelperFactory")
    initStoreTagWorkFlowHelperFactory(result)

method getInstance*(this: StoreTagWorkFlowHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        try:
            return newStoreTagWorkFlowHelper(hashMap, pageContext)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.GET_INSTANCE, e)
            return nil

when declared(newStoreTagWorkFlowHelperFactoryHook0):
    newStoreTagWorkFlowHelperFactoryHook0 = proc (): TagHelperFactory = newStoreTagWorkFlowHelperFactory()

