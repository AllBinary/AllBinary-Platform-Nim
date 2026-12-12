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
# package org.allbinary.data.tables.user.commerce.inventory.item.downloads

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/data/tables/user/commerce/inventory/item/downloads/DownloadItemsEntity as DownloadItemsEntityModule
export DownloadItemsEntityModule

type
    DownloadItemsEntityFactory* = ref object of JObject
        logUtil*: LogUtil

proc newDownloadItemsEntityFactory*(): DownloadItemsEntityFactory
proc initDownloadItemsEntityFactory*(this: DownloadItemsEntityFactory)
proc getInstance*(t: typedesc[DownloadItemsEntityFactory]): DownloadItemsEntityFactory {.discardable.}
method getDownloadItemsEntityInstance*(this: DownloadItemsEntityFactory): DownloadItemsEntity {.base, discardable.}

import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule

var DownloadItemsEntityFactory_instanceValue: DownloadItemsEntityFactory
var DownloadItemsEntityFactory_instanceSet = false
var DownloadItemsEntityFactory_instanceFailed = false
proc instance*(t: typedesc[DownloadItemsEntityFactory]): DownloadItemsEntityFactory =
    if not DownloadItemsEntityFactory_instanceSet:
        DownloadItemsEntityFactory_instanceSet = true
        try:
            DownloadItemsEntityFactory_instanceValue = newDownloadItemsEntityFactory()
        except JException:
            DownloadItemsEntityFactory_instanceFailed = true
            raise
    elif DownloadItemsEntityFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class DownloadItemsEntityFactory")
    DownloadItemsEntityFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsDownloadItemsEntityFactory(this: DownloadItemsEntityFactory) =
    this.logUtil = LogUtil.getInstance()
    discard

proc getInstance*(t: typedesc[DownloadItemsEntityFactory]): DownloadItemsEntityFactory {.discardable.} =
        return DownloadItemsEntityFactory.instance

proc initDownloadItemsEntityFactory*(this: DownloadItemsEntityFactory) =
        this.initFieldsDownloadItemsEntityFactory()
        discard

proc newDownloadItemsEntityFactory*(): DownloadItemsEntityFactory =
    result = jnewNamed(DownloadItemsEntityFactory(), "org.allbinary.data.tables.user.commerce.inventory.item.downloads.DownloadItemsEntityFactory")
    initDownloadItemsEntityFactory(result)

method getDownloadItemsEntityInstance*(this: DownloadItemsEntityFactory): DownloadItemsEntity {.base, discardable.} =
        try:
            return newDownloadItemsEntity()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR):
                this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e)
            return nil

when defined(jStaticCheck):
    proc jStaticCheckDownloadItemsEntityFactory() {.used.} =
        discard DownloadItemsEntityFactory.getInstance()
        discard DownloadItemsEntityFactory.instance


when defined(jClinits):
    proc jclinitDownloadItemsEntityFactory*() =
        discard DownloadItemsEntityFactory.instance


