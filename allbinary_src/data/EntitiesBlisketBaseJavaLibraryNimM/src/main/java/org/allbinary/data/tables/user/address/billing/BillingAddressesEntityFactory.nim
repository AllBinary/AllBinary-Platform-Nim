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
# package org.allbinary.data.tables.user.address.billing

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/data/tables/user/address/StreetAddressesEntity as StreetAddressesEntityModule
export StreetAddressesEntityModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule

type
    BillingAddressesEntityFactory* = ref object of JObject
        logUtil*: LogUtil

proc newBillingAddressesEntityFactory*(): BillingAddressesEntityFactory
proc initBillingAddressesEntityFactory*(this: BillingAddressesEntityFactory)
proc getInstance*(t: typedesc[BillingAddressesEntityFactory]): BillingAddressesEntityFactory {.discardable.}
method getInstance*(this: BillingAddressesEntityFactory, userName: string): StreetAddressesEntity {.base, discardable.}

import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/data/tables/user/address/billing/BillingAddressesEntity as BillingAddressesEntityModule
export BillingAddressesEntityModule

var BillingAddressesEntityFactory_instanceValue: BillingAddressesEntityFactory
var BillingAddressesEntityFactory_instanceSet = false
var BillingAddressesEntityFactory_instanceFailed = false
proc instance*(t: typedesc[BillingAddressesEntityFactory]): BillingAddressesEntityFactory =
    if not BillingAddressesEntityFactory_instanceSet:
        BillingAddressesEntityFactory_instanceSet = true
        try:
            BillingAddressesEntityFactory_instanceValue = newBillingAddressesEntityFactory()
        except JException:
            BillingAddressesEntityFactory_instanceFailed = true
            raise
    elif BillingAddressesEntityFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BillingAddressesEntityFactory")
    BillingAddressesEntityFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsBillingAddressesEntityFactory(this: BillingAddressesEntityFactory) =
    this.logUtil = LogUtil.getInstance()
    discard

proc getInstance*(t: typedesc[BillingAddressesEntityFactory]): BillingAddressesEntityFactory {.discardable.} =
        return BillingAddressesEntityFactory.instance

proc initBillingAddressesEntityFactory*(this: BillingAddressesEntityFactory) =
        this.initFieldsBillingAddressesEntityFactory()
        discard

proc newBillingAddressesEntityFactory*(): BillingAddressesEntityFactory =
    result = jnewNamed(BillingAddressesEntityFactory(), "org.allbinary.data.tables.user.address.billing.BillingAddressesEntityFactory")
    initBillingAddressesEntityFactory(result)

method getInstance*(this: BillingAddressesEntityFactory, userName: string): StreetAddressesEntity {.base, discardable.} =
        try:
            return newBillingAddressesEntity(userName)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR):
                let commonStrings: CommonStrings = CommonStrings.getInstance()
                this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e)
            return nil

when defined(jStaticCheck):
    proc jStaticCheckBillingAddressesEntityFactory() {.used.} =
        discard BillingAddressesEntityFactory.getInstance()
        discard BillingAddressesEntityFactory.instance


when defined(jClinits):
    proc jclinitBillingAddressesEntityFactory*() =
        discard BillingAddressesEntityFactory.instance


