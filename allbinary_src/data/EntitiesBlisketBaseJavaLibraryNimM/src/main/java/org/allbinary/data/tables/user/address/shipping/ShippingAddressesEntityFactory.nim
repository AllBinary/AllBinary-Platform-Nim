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
# package org.allbinary.data.tables.user.address.shipping

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/data/tables/user/address/StreetAddressesEntity as StreetAddressesEntityModule
export StreetAddressesEntityModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule

type
    ShippingAddressesEntityFactory* = ref object of JObject
        logUtil*: LogUtil

proc newShippingAddressesEntityFactory*(): ShippingAddressesEntityFactory
proc initShippingAddressesEntityFactory*(this: ShippingAddressesEntityFactory)
proc getInstance*(t: typedesc[ShippingAddressesEntityFactory]): ShippingAddressesEntityFactory {.discardable.}
method getInstance*(this: ShippingAddressesEntityFactory, userName: string): StreetAddressesEntity {.base, discardable.}

import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/data/tables/user/address/shipping/ShippingAddressesEntity as ShippingAddressesEntityModule
export ShippingAddressesEntityModule

var ShippingAddressesEntityFactory_instanceValue: ShippingAddressesEntityFactory
var ShippingAddressesEntityFactory_instanceSet = false
var ShippingAddressesEntityFactory_instanceFailed = false
proc instance*(t: typedesc[ShippingAddressesEntityFactory]): ShippingAddressesEntityFactory =
    if not ShippingAddressesEntityFactory_instanceSet:
        ShippingAddressesEntityFactory_instanceSet = true
        try:
            ShippingAddressesEntityFactory_instanceValue = newShippingAddressesEntityFactory()
        except JException:
            ShippingAddressesEntityFactory_instanceFailed = true
            raise
    elif ShippingAddressesEntityFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ShippingAddressesEntityFactory")
    ShippingAddressesEntityFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsShippingAddressesEntityFactory(this: ShippingAddressesEntityFactory) =
    this.logUtil = LogUtil.getInstance()
    discard

proc getInstance*(t: typedesc[ShippingAddressesEntityFactory]): ShippingAddressesEntityFactory {.discardable.} =
        return ShippingAddressesEntityFactory.instance

proc initShippingAddressesEntityFactory*(this: ShippingAddressesEntityFactory) =
        this.initFieldsShippingAddressesEntityFactory()
        discard

proc newShippingAddressesEntityFactory*(): ShippingAddressesEntityFactory =
    result = jnewNamed(ShippingAddressesEntityFactory(), "org.allbinary.data.tables.user.address.shipping.ShippingAddressesEntityFactory")
    initShippingAddressesEntityFactory(result)

method getInstance*(this: ShippingAddressesEntityFactory, userName: string): StreetAddressesEntity {.base, discardable.} =
        try:
            return newShippingAddressesEntity(userName)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR):
                this.logUtil.put(commonStrings.EXCEPTION, this, "getShippingAddressesEntityInstance()", e)
            return nil

when defined(jStaticCheck):
    proc jStaticCheckShippingAddressesEntityFactory() {.used.} =
        discard ShippingAddressesEntityFactory.getInstance()
        discard ShippingAddressesEntityFactory.instance


when defined(jClinits):
    proc jclinitShippingAddressesEntityFactory*() =
        discard ShippingAddressesEntityFactory.instance


