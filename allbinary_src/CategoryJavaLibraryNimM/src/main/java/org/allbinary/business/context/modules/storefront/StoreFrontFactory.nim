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
# package org.allbinary.business.context.modules.storefront

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/business/context/modules/storefront/StoreFront as StoreFrontModule
export StoreFrontModule

type
    StoreFrontFactory* = ref object of JObject

proc newStoreFrontFactory*(): StoreFrontFactory
proc initStoreFrontFactory*(this: StoreFrontFactory)
proc getInstance*(t: typedesc[StoreFrontFactory], storeName: string): StoreFront {.discardable.}

import org/allbinary/data/tables/context/module/storefronts/StoreFrontsEntity as StoreFrontsEntityModule
export StoreFrontsEntityModule
import org/allbinary/data/tables/context/module/storefronts/StoreFrontsEntityFactory as StoreFrontsEntityFactoryModule
export StoreFrontsEntityFactoryModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


proc initStoreFrontFactory*(this: StoreFrontFactory) =
        discard
        discard

proc newStoreFrontFactory*(): StoreFrontFactory =
    result = jnewNamed(StoreFrontFactory(), "org.allbinary.business.context.modules.storefront.StoreFrontFactory")
    initStoreFrontFactory(result)

proc getInstance*(t: typedesc[StoreFrontFactory], storeName: string): StoreFront {.discardable.} =
        let logUtil: LogUtil = LogUtil.getInstance()
        try:
            let storeFronts: StoreFrontsEntity = StoreFrontsEntityFactory.getInstance().getStoreFrontsEntityInstance()
            return storeFronts.getStoreFrontInterface(storeName)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().FACTORYERROR):
                logUtil.put(commonStrings.EXCEPTION, "StoreFrontFactory", commonStrings.GET_INSTANCE, e)
            return nil

when defined(jStaticCheck):
    proc jStaticCheckStoreFrontFactory() {.used.} =
        discard StoreFrontFactory.getInstance(default(string))


