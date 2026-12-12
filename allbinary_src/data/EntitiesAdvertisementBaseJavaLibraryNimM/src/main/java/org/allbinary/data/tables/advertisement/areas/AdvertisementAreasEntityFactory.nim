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
# package org.allbinary.data.tables.advertisement.areas

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/data/tables/advertisement/areas/AdvertisementAreasEntityInterface as AdvertisementAreasEntityInterfaceModule
export AdvertisementAreasEntityInterfaceModule

type
    AdvertisementAreasEntityFactory* = ref object of JObject

proc newAdvertisementAreasEntityFactory*(): AdvertisementAreasEntityFactory
proc initAdvertisementAreasEntityFactory*(this: AdvertisementAreasEntityFactory)
proc getInstance*(t: typedesc[AdvertisementAreasEntityFactory]): AdvertisementAreasEntityInterface {.discardable.}

var AdvertisementAreasEntityFactory_CLASSNAMEValue: string
var AdvertisementAreasEntityFactory_CLASSNAMESet = false
var AdvertisementAreasEntityFactory_CLASSNAMEFailed = false
proc CLASSNAME*(t: typedesc[AdvertisementAreasEntityFactory]): string =
    if not AdvertisementAreasEntityFactory_CLASSNAMESet:
        AdvertisementAreasEntityFactory_CLASSNAMESet = true
        try:
            AdvertisementAreasEntityFactory_CLASSNAMEValue = "org.allbinary.data.tables.AdvertisementEntity"
        except JException:
            AdvertisementAreasEntityFactory_CLASSNAMEFailed = true
            raise
    elif AdvertisementAreasEntityFactory_CLASSNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AdvertisementAreasEntityFactory")
    AdvertisementAreasEntityFactory_CLASSNAMEValue

import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/data/tables/advertisement/areas/AdvertisementAreasEntity as AdvertisementAreasEntityModule
export AdvertisementAreasEntityModule


proc initAdvertisementAreasEntityFactory*(this: AdvertisementAreasEntityFactory) =
        discard
        discard

proc newAdvertisementAreasEntityFactory*(): AdvertisementAreasEntityFactory =
    result = jnewNamed(AdvertisementAreasEntityFactory(), "org.allbinary.data.tables.advertisement.areas.AdvertisementAreasEntityFactory")
    initAdvertisementAreasEntityFactory(result)

proc getInstance*(t: typedesc[AdvertisementAreasEntityFactory]): AdvertisementAreasEntityInterface {.discardable.} =
        let logUtil: LogUtil = LogUtil.getInstance()
        try:
            return AdvertisementAreasEntityInterface(JObject(newAdvertisementAreasEntity()))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR):
                let commonStrings: CommonStrings = CommonStrings.getInstance()
                logUtil.put(commonStrings.EXCEPTION, "AdvertisementAreasEntityFactory", commonStrings.GET_INSTANCE, e)
            return nil

when defined(jStaticCheck):
    proc jStaticCheckAdvertisementAreasEntityFactory() {.used.} =
        discard AdvertisementAreasEntityFactory.getInstance()


