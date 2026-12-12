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
# package org.allbinary.business.user.commerce.shipping.modules

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/business/user/commerce/inventory/order/OrderInterface as OrderInterfaceModule
export OrderInterfaceModule
import org/allbinary/business/user/commerce/money/Money as MoneyModule
export MoneyModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/business/user/commerce/shipping/modules/ShippingInterface as ShippingInterfaceModule
export ShippingInterfaceModule

type
    NoShippingModule* = ref object of ShippingInterface
        commonStrings*: CommonStrings
        name*: string
        description*: string

proc newNoShippingModule*(): NoShippingModule
proc initNoShippingModule*(this: NoShippingModule)
method getCost*(this: NoShippingModule, order: OrderInterface): Money {.discardable.}
method getDescription*(this: NoShippingModule): string {.discardable.}
method getName*(this: NoShippingModule): string {.discardable.}



# Java field initializers run after the base initializer
proc initFieldsNoShippingModule(this: NoShippingModule) =
    this.commonStrings = CommonStrings.getInstance()
    this.name = "No Shipping"
    this.description = "This shipping method is for items that are not shipped."
    discard

proc initNoShippingModule*(this: NoShippingModule) =
        this.initFieldsNoShippingModule()
        discard

proc newNoShippingModule*(): NoShippingModule =
    result = jnewNamed(NoShippingModule(), "org.allbinary.business.user.commerce.shipping.modules.NoShippingModule")
    initNoShippingModule(result)

method getCost*(this: NoShippingModule, order: OrderInterface): Money {.discardable.} =
        return newMoney()

method getDescription*(this: NoShippingModule): string {.discardable.} =
        return this.description

method getName*(this: NoShippingModule): string {.discardable.} =
        return this.name

