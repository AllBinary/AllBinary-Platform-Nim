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
# package org.allbinary.business.context.modules.storefronts

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/business/context/modules/storefronts/BasicStoreFrontInterface as BasicStoreFrontInterfaceModule
export BasicStoreFrontInterfaceModule

type
    BasicStoreFrontFactory* = ref object of JObject
        logUtil*: LogUtil

proc newBasicStoreFrontFactory*(): BasicStoreFrontFactory
proc initBasicStoreFrontFactory*(this: BasicStoreFrontFactory)
proc getInstance*(t: typedesc[BasicStoreFrontFactory]): BasicStoreFrontFactory {.discardable.}
method getInstance*(this: BasicStoreFrontFactory, storeName: string): BasicStoreFrontInterface {.base, discardable.}

import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/business/context/modules/storefronts/BasicStoreFrontsEntity as BasicStoreFrontsEntityModule
export BasicStoreFrontsEntityModule

var BasicStoreFrontFactory_instanceValue: BasicStoreFrontFactory
var BasicStoreFrontFactory_instanceSet = false
var BasicStoreFrontFactory_instanceFailed = false
proc instance*(t: typedesc[BasicStoreFrontFactory]): BasicStoreFrontFactory =
    if not BasicStoreFrontFactory_instanceSet:
        BasicStoreFrontFactory_instanceSet = true
        try:
            BasicStoreFrontFactory_instanceValue = newBasicStoreFrontFactory()
        except JException:
            BasicStoreFrontFactory_instanceFailed = true
            raise
    elif BasicStoreFrontFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BasicStoreFrontFactory")
    BasicStoreFrontFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsBasicStoreFrontFactory(this: BasicStoreFrontFactory) =
    this.logUtil = LogUtil.getInstance()
    discard

proc getInstance*(t: typedesc[BasicStoreFrontFactory]): BasicStoreFrontFactory {.discardable.} =
        return BasicStoreFrontFactory.instance

proc initBasicStoreFrontFactory*(this: BasicStoreFrontFactory) =
        this.initFieldsBasicStoreFrontFactory()
        discard

proc newBasicStoreFrontFactory*(): BasicStoreFrontFactory =
    result = jnewNamed(BasicStoreFrontFactory(), "org.allbinary.business.context.modules.storefronts.BasicStoreFrontFactory")
    initBasicStoreFrontFactory(result)

method getInstance*(this: BasicStoreFrontFactory, storeName: string): BasicStoreFrontInterface {.base, discardable.} =
        try:
            var storeFronts: BasicStoreFrontsEntity = newBasicStoreFrontsEntity()
            return storeFronts.getStoreFrontInterface(storeName)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().FACTORYERROR):
                let commonStrings: CommonStrings = CommonStrings.getInstance()
                this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e)
            return nil

when defined(jStaticCheck):
    proc jStaticCheckBasicStoreFrontFactory() {.used.} =
        discard BasicStoreFrontFactory.getInstance()
        discard BasicStoreFrontFactory.instance


when defined(jClinits):
    proc jclinitBasicStoreFrontFactory*() =
        discard BasicStoreFrontFactory.instance


