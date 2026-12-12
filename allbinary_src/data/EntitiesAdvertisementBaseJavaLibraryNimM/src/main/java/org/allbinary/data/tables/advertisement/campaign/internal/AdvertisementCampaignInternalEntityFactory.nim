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
# package org.allbinary.data.tables.advertisement.campaign.internal

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/data/tables/advertisement/campaign/internal/AdvertisementCampaignInternalEntityInterface as AdvertisementCampaignInternalEntityInterfaceModule
export AdvertisementCampaignInternalEntityInterfaceModule

type
    AdvertisementCampaignInternalEntityFactory* = ref object of JObject

proc newAdvertisementCampaignInternalEntityFactory*(): AdvertisementCampaignInternalEntityFactory
proc initAdvertisementCampaignInternalEntityFactory*(this: AdvertisementCampaignInternalEntityFactory)
proc getInstance*(t: typedesc[AdvertisementCampaignInternalEntityFactory]): AdvertisementCampaignInternalEntityInterface {.discardable.}

var AdvertisementCampaignInternalEntityFactory_CLASSNAMEValue: string
var AdvertisementCampaignInternalEntityFactory_CLASSNAMESet = false
var AdvertisementCampaignInternalEntityFactory_CLASSNAMEFailed = false
proc CLASSNAME*(t: typedesc[AdvertisementCampaignInternalEntityFactory]): string =
    if not AdvertisementCampaignInternalEntityFactory_CLASSNAMESet:
        AdvertisementCampaignInternalEntityFactory_CLASSNAMESet = true
        try:
            AdvertisementCampaignInternalEntityFactory_CLASSNAMEValue = "org.allbinary.data.tables.AdvertisementCampaignEntity"
        except JException:
            AdvertisementCampaignInternalEntityFactory_CLASSNAMEFailed = true
            raise
    elif AdvertisementCampaignInternalEntityFactory_CLASSNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AdvertisementCampaignInternalEntityFactory")
    AdvertisementCampaignInternalEntityFactory_CLASSNAMEValue

import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/data/tables/advertisement/campaign/internal/AdvertisementCampaignInternalEntity as AdvertisementCampaignInternalEntityModule
export AdvertisementCampaignInternalEntityModule


proc initAdvertisementCampaignInternalEntityFactory*(this: AdvertisementCampaignInternalEntityFactory) =
        discard
        discard

proc newAdvertisementCampaignInternalEntityFactory*(): AdvertisementCampaignInternalEntityFactory =
    result = jnewNamed(AdvertisementCampaignInternalEntityFactory(), "org.allbinary.data.tables.advertisement.campaign.internal.AdvertisementCampaignInternalEntityFactory")
    initAdvertisementCampaignInternalEntityFactory(result)

proc getInstance*(t: typedesc[AdvertisementCampaignInternalEntityFactory]): AdvertisementCampaignInternalEntityInterface {.discardable.} =
        let logUtil: LogUtil = LogUtil.getInstance()
        try:
            return AdvertisementCampaignInternalEntityInterface(JObject(newAdvertisementCampaignInternalEntity()))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR):
                let commonStrings: CommonStrings = CommonStrings.getInstance()
                logUtil.put(commonStrings.EXCEPTION, "AdvertisementCampaignEntityFactory", commonStrings.GET_INSTANCE, e)
            return nil

when defined(jStaticCheck):
    proc jStaticCheckAdvertisementCampaignInternalEntityFactory() {.used.} =
        discard AdvertisementCampaignInternalEntityFactory.getInstance()


