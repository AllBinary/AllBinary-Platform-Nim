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
    ShippingHelperFactory* = ref object of TagHelperFactory
        logUtil*: LogUtil

proc newShippingHelperFactory*(): ShippingHelperFactory
proc initShippingHelperFactory*(this: ShippingHelperFactory)
method getInstance*(this: ShippingHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.}

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import admin/taghelpers/ShippingHelper as ShippingHelperModule
export ShippingHelperModule


# Java field initializers run after the base initializer
proc initFieldsShippingHelperFactory(this: ShippingHelperFactory) =
    this.logUtil = LogUtil.getInstance()
    discard

proc initShippingHelperFactory*(this: ShippingHelperFactory) =
        initTagHelperFactory(this)
        this.initFieldsShippingHelperFactory()
        discard

proc newShippingHelperFactory*(): ShippingHelperFactory =
    result = jnewNamed(ShippingHelperFactory(), "admin.taghelpers.ShippingHelperFactory")
    initShippingHelperFactory(result)

method getInstance*(this: ShippingHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        try:
            return newShippingHelper(hashMap, pageContext)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.GET_INSTANCE, e)
            return nil

when declared(newShippingHelperFactoryHook0):
    newShippingHelperFactoryHook0 = proc (): TagHelperFactory = newShippingHelperFactory()

