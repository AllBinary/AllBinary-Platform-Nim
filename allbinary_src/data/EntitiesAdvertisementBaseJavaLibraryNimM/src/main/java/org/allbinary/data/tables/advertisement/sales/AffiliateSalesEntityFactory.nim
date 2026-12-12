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
# package org.allbinary.data.tables.advertisement.sales

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/data/tables/advertisement/sales/AffiliateSalesEntityInterface as AffiliateSalesEntityInterfaceModule
export AffiliateSalesEntityInterfaceModule

type
    AffiliateSalesEntityFactory* = ref object of JObject

proc newAffiliateSalesEntityFactory*(): AffiliateSalesEntityFactory
proc initAffiliateSalesEntityFactory*(this: AffiliateSalesEntityFactory)
proc getInstance*(t: typedesc[AffiliateSalesEntityFactory]): AffiliateSalesEntityInterface {.discardable.}

var AffiliateSalesEntityFactory_CLASSNAMEValue: string
var AffiliateSalesEntityFactory_CLASSNAMESet = false
var AffiliateSalesEntityFactory_CLASSNAMEFailed = false
proc CLASSNAME*(t: typedesc[AffiliateSalesEntityFactory]): string =
    if not AffiliateSalesEntityFactory_CLASSNAMESet:
        AffiliateSalesEntityFactory_CLASSNAMESet = true
        try:
            AffiliateSalesEntityFactory_CLASSNAMEValue = "org.allbinary.data.tables.AffiliatesSalesEntity"
        except JException:
            AffiliateSalesEntityFactory_CLASSNAMEFailed = true
            raise
    elif AffiliateSalesEntityFactory_CLASSNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AffiliateSalesEntityFactory")
    AffiliateSalesEntityFactory_CLASSNAMEValue

import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/data/tables/advertisement/sales/AffiliateSalesEntity as AffiliateSalesEntityModule
export AffiliateSalesEntityModule


proc initAffiliateSalesEntityFactory*(this: AffiliateSalesEntityFactory) =
        discard
        discard

proc newAffiliateSalesEntityFactory*(): AffiliateSalesEntityFactory =
    result = jnewNamed(AffiliateSalesEntityFactory(), "org.allbinary.data.tables.advertisement.sales.AffiliateSalesEntityFactory")
    initAffiliateSalesEntityFactory(result)

proc getInstance*(t: typedesc[AffiliateSalesEntityFactory]): AffiliateSalesEntityInterface {.discardable.} =
        let logUtil: LogUtil = LogUtil.getInstance()
        try:
            return AffiliateSalesEntityInterface(JObject(newAffiliateSalesEntity()))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR):
                let commonStrings: CommonStrings = CommonStrings.getInstance()
                logUtil.put(commonStrings.EXCEPTION, "AffiliateEntityFactory", commonStrings.GET_INSTANCE, e)
            return nil

when defined(jStaticCheck):
    proc jStaticCheckAffiliateSalesEntityFactory() {.used.} =
        discard AffiliateSalesEntityFactory.getInstance()


