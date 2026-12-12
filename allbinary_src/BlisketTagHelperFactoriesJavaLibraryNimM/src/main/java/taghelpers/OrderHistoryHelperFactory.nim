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
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule

type
    OrderHistoryHelperFactory* = ref object of JObject
        logUtil*: LogUtil

proc newOrderHistoryHelperFactory*(): OrderHistoryHelperFactory
proc initOrderHistoryHelperFactory*(this: OrderHistoryHelperFactory)
method getInstance*(this: OrderHistoryHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.base, discardable.}

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import taghelpers/OrderHistoryHelper as OrderHistoryHelperModule
export OrderHistoryHelperModule


# Java field initializers run after the base initializer
proc initFieldsOrderHistoryHelperFactory(this: OrderHistoryHelperFactory) =
    this.logUtil = LogUtil.getInstance()
    discard

proc initOrderHistoryHelperFactory*(this: OrderHistoryHelperFactory) =
        this.initFieldsOrderHistoryHelperFactory()
        discard

proc newOrderHistoryHelperFactory*(): OrderHistoryHelperFactory =
    result = jnewNamed(OrderHistoryHelperFactory(), "taghelpers.OrderHistoryHelperFactory")
    initOrderHistoryHelperFactory(result)

method getInstance*(this: OrderHistoryHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.base, discardable.} =
        try:
            return newOrderHistoryHelper(hashMap, pageContext)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR):
                let commonStrings: CommonStrings = CommonStrings.getInstance()
                this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e)
            return nil

