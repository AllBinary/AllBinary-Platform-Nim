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
# package org.allbinary.data.tables.advertisement

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/data/tables/advertisement/AdvertisementsEntityInterface as AdvertisementsEntityInterfaceModule
export AdvertisementsEntityInterfaceModule

type
    AdvertisementsEntityFactory* = ref object of JObject

proc newAdvertisementsEntityFactory*(): AdvertisementsEntityFactory
proc initAdvertisementsEntityFactory*(this: AdvertisementsEntityFactory)
proc getInstance*(t: typedesc[AdvertisementsEntityFactory]): AdvertisementsEntityInterface {.discardable.}

var AdvertisementsEntityFactory_CLASSNAMEValue: string
var AdvertisementsEntityFactory_CLASSNAMESet = false
var AdvertisementsEntityFactory_CLASSNAMEFailed = false
proc CLASSNAME*(t: typedesc[AdvertisementsEntityFactory]): string =
    if not AdvertisementsEntityFactory_CLASSNAMESet:
        AdvertisementsEntityFactory_CLASSNAMESet = true
        try:
            AdvertisementsEntityFactory_CLASSNAMEValue = "org.allbinary.data.tables.AdvertisementEntity"
        except JException:
            AdvertisementsEntityFactory_CLASSNAMEFailed = true
            raise
    elif AdvertisementsEntityFactory_CLASSNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AdvertisementsEntityFactory")
    AdvertisementsEntityFactory_CLASSNAMEValue

import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/data/tables/advertisement/AdvertisementsEntity as AdvertisementsEntityModule
export AdvertisementsEntityModule


proc initAdvertisementsEntityFactory*(this: AdvertisementsEntityFactory) =
        discard
        discard

proc newAdvertisementsEntityFactory*(): AdvertisementsEntityFactory =
    result = jnewNamed(AdvertisementsEntityFactory(), "org.allbinary.data.tables.advertisement.AdvertisementsEntityFactory")
    initAdvertisementsEntityFactory(result)

proc getInstance*(t: typedesc[AdvertisementsEntityFactory]): AdvertisementsEntityInterface {.discardable.} =
        let logUtil: LogUtil = LogUtil.getInstance()
        try:
            return AdvertisementsEntityInterface(JObject(newAdvertisementsEntity()))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR):
                let commonStrings: CommonStrings = CommonStrings.getInstance()
                logUtil.put(commonStrings.EXCEPTION, "AdvertisementEntityFactory", commonStrings.GET_INSTANCE, e)
            return nil

when defined(jStaticCheck):
    proc jStaticCheckAdvertisementsEntityFactory() {.used.} =
        discard AdvertisementsEntityFactory.getInstance()


