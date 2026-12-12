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
import org/allbinary/data/tree/dom/DomNodeInterface as DomNodeInterfaceModule
export DomNodeInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule

type
    StoreFrontViewFactory* = ref object of JObject
        logUtil*: LogUtil

proc newStoreFrontViewFactory*(): StoreFrontViewFactory
proc initStoreFrontViewFactory*(this: StoreFrontViewFactory)
proc getInstance*(t: typedesc[StoreFrontViewFactory], storeName: string): DomNodeInterface {.discardable.}

import org/allbinary/data/tables/context/module/storefronts/StoreFrontsEntity as StoreFrontsEntityModule
export StoreFrontsEntityModule
import org/allbinary/data/tables/context/module/storefronts/StoreFrontsEntityFactory as StoreFrontsEntityFactoryModule
export StoreFrontsEntityFactoryModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/business/context/modules/storefront/StoreFrontView as StoreFrontViewModule
export StoreFrontViewModule


# Java field initializers run after the base initializer
proc initFieldsStoreFrontViewFactory(this: StoreFrontViewFactory) =
    this.logUtil = LogUtil.getInstance()
    discard

proc initStoreFrontViewFactory*(this: StoreFrontViewFactory) =
        this.initFieldsStoreFrontViewFactory()
        discard

proc newStoreFrontViewFactory*(): StoreFrontViewFactory =
    result = jnewNamed(StoreFrontViewFactory(), "org.allbinary.business.context.modules.storefront.StoreFrontViewFactory")
    initStoreFrontViewFactory(result)

proc getInstance*(t: typedesc[StoreFrontViewFactory], storeName: string): DomNodeInterface {.discardable.} =
        let logUtil: LogUtil = LogUtil.getInstance()
        try:
            var storeFronts: StoreFrontsEntity = StoreFrontsEntityFactory.getInstance().getStoreFrontsEntityInstance()
            return DomNodeInterface(JObject(newStoreFrontView(storeFronts.getStoreFrontInterface(storeName))))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().FACTORYERROR):
                logUtil.put(commonStrings.EXCEPTION, "StoreFrontFactory", commonStrings.GET_INSTANCE, e)
            return nil

when defined(jStaticCheck):
    proc jStaticCheckStoreFrontViewFactory() {.used.} =
        discard StoreFrontViewFactory.getInstance(default(string))


