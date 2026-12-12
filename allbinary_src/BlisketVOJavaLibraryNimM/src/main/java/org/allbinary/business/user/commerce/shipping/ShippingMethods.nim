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
# package org.allbinary.business.user.commerce.shipping

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/context/modules/storefront/StoreFrontInterface as StoreFrontInterfaceModule
export StoreFrontInterfaceModule
import org/allbinary/business/user/commerce/shipping/modules/ShippingInterface as ShippingInterfaceModule
export ShippingInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/system/security/licensing/AbeClientInformationInterface as AbeClientInformationInterfaceModule
export AbeClientInformationInterfaceModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/business/user/commerce/shipping/ShippingMethodsInterface as ShippingMethodsInterfaceModule
export ShippingMethodsInterfaceModule

type
    ShippingMethods* = ref object of ShippingMethodsInterface
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        shippingVector*: BasicArrayList
        defaultShippingMethodInterface*: ShippingInterface

proc newShippingMethods*(abeClientInformation: AbeClientInformationInterface, storeFrontInterface: StoreFrontInterface): ShippingMethods
proc initShippingMethods*(this: ShippingMethods, abeClientInformation: AbeClientInformationInterface, storeFrontInterface: StoreFrontInterface)
method get*(this: ShippingMethods): BasicArrayList {.discardable.}
method getShippingInterface*(this: ShippingMethods, name: string): ShippingInterface {.discardable.}
method getDefault*(this: ShippingMethods): ShippingInterface {.discardable.}

import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/business/user/commerce/shipping/ShippingMethodsFactory as ShippingMethodsFactoryModule
export ShippingMethodsFactoryModule


# Java field initializers run after the base initializer
proc initFieldsShippingMethods(this: ShippingMethods) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    
    
    discard

proc initShippingMethods*(this: ShippingMethods, abeClientInformation: AbeClientInformationInterface, storeFrontInterface: StoreFrontInterface) =
        this.initFieldsShippingMethods()
        this.defaultShippingMethodInterface = newShippingMethodsFactory(abeClientInformation, storeFrontInterface).getDefaultInstance()
        this.shippingVector = newShippingMethodsFactory(abeClientInformation, storeFrontInterface).getInstance()

proc newShippingMethods*(abeClientInformation: AbeClientInformationInterface, storeFrontInterface: StoreFrontInterface): ShippingMethods =
    result = jnewNamed(ShippingMethods(), "org.allbinary.business.user.commerce.shipping.ShippingMethods")
    initShippingMethods(result, abeClientInformation, storeFrontInterface)

method get*(this: ShippingMethods): BasicArrayList {.discardable.} =
        return this.shippingVector

method getShippingInterface*(this: ShippingMethods, name: string): ShippingInterface {.discardable.} =
        var shipping: ShippingInterface = nil
        let size: int32 = this.shippingVector.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                shipping = ShippingInterface(JObject(this.shippingVector.get(index)))
                if jCompareTo(name, shipping.getName()) == 0:
                    return shipping
        var error: string = jstr("Error Finding Shipping: ") & jstr(name)
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SHIPPINGERROR):
            this.logUtil.putF(this.commonStrings.EXCEPTION, this, "getShippingInterface(String name)")
        raise newJException("Exception", error)

method getDefault*(this: ShippingMethods): ShippingInterface {.discardable.} =
        return this.defaultShippingMethodInterface

