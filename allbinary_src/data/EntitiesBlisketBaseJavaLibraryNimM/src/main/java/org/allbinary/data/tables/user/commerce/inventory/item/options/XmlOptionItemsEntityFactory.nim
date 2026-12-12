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
# package org.allbinary.data.tables.user.commerce.inventory.item.options

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/data/tables/user/commerce/inventory/item/options/XmlOptionItemsEntity as XmlOptionItemsEntityModule
export XmlOptionItemsEntityModule

type
    XmlOptionItemsEntityFactory* = ref object of JObject
        logUtil*: LogUtil

proc newXmlOptionItemsEntityFactory*(): XmlOptionItemsEntityFactory
proc initXmlOptionItemsEntityFactory*(this: XmlOptionItemsEntityFactory)
proc getInstance*(t: typedesc[XmlOptionItemsEntityFactory]): XmlOptionItemsEntityFactory {.discardable.}
method getXmlOptionItemsEntityInstance*(this: XmlOptionItemsEntityFactory): XmlOptionItemsEntity {.base, discardable.}

import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule

var XmlOptionItemsEntityFactory_instanceValue: XmlOptionItemsEntityFactory
var XmlOptionItemsEntityFactory_instanceSet = false
var XmlOptionItemsEntityFactory_instanceFailed = false
proc instance*(t: typedesc[XmlOptionItemsEntityFactory]): XmlOptionItemsEntityFactory =
    if not XmlOptionItemsEntityFactory_instanceSet:
        XmlOptionItemsEntityFactory_instanceSet = true
        try:
            XmlOptionItemsEntityFactory_instanceValue = newXmlOptionItemsEntityFactory()
        except JException:
            XmlOptionItemsEntityFactory_instanceFailed = true
            raise
    elif XmlOptionItemsEntityFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class XmlOptionItemsEntityFactory")
    XmlOptionItemsEntityFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsXmlOptionItemsEntityFactory(this: XmlOptionItemsEntityFactory) =
    this.logUtil = LogUtil.getInstance()
    discard

proc getInstance*(t: typedesc[XmlOptionItemsEntityFactory]): XmlOptionItemsEntityFactory {.discardable.} =
        return XmlOptionItemsEntityFactory.instance

proc initXmlOptionItemsEntityFactory*(this: XmlOptionItemsEntityFactory) =
        this.initFieldsXmlOptionItemsEntityFactory()
        discard

proc newXmlOptionItemsEntityFactory*(): XmlOptionItemsEntityFactory =
    result = jnewNamed(XmlOptionItemsEntityFactory(), "org.allbinary.data.tables.user.commerce.inventory.item.options.XmlOptionItemsEntityFactory")
    initXmlOptionItemsEntityFactory(result)

method getXmlOptionItemsEntityInstance*(this: XmlOptionItemsEntityFactory): XmlOptionItemsEntity {.base, discardable.} =
        try:
            return newXmlOptionItemsEntity()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR):
                this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e)
            return nil

when defined(jStaticCheck):
    proc jStaticCheckXmlOptionItemsEntityFactory() {.used.} =
        discard XmlOptionItemsEntityFactory.getInstance()
        discard XmlOptionItemsEntityFactory.instance


when defined(jClinits):
    proc jclinitXmlOptionItemsEntityFactory*() =
        discard XmlOptionItemsEntityFactory.instance


