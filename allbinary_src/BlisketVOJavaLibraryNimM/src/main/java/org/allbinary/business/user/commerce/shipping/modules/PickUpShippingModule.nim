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
    PickUpShippingModule* = ref object of ShippingInterface
        commonStrings*: CommonStrings
        name*: string
        description*: string

proc newPickUpShippingModule*(): PickUpShippingModule
proc initPickUpShippingModule*(this: PickUpShippingModule)
method getCost*(this: PickUpShippingModule, order: OrderInterface): Money {.discardable.}
method getDescription*(this: PickUpShippingModule): string {.discardable.}
method getName*(this: PickUpShippingModule): string {.discardable.}



# Java field initializers run after the base initializer
proc initFieldsPickUpShippingModule(this: PickUpShippingModule) =
    this.commonStrings = CommonStrings.getInstance()
    this.name = "No Shipping (For Pickup Orders Only)"
    this.description = "This shipping method is for pickup orders only."
    discard

proc initPickUpShippingModule*(this: PickUpShippingModule) =
        this.initFieldsPickUpShippingModule()
        discard

proc newPickUpShippingModule*(): PickUpShippingModule =
    result = jnewNamed(PickUpShippingModule(), "org.allbinary.business.user.commerce.shipping.modules.PickUpShippingModule")
    initPickUpShippingModule(result)

method getCost*(this: PickUpShippingModule, order: OrderInterface): Money {.discardable.} =
        return newMoney()

method getDescription*(this: PickUpShippingModule): string {.discardable.} =
        return this.description

method getName*(this: PickUpShippingModule): string {.discardable.} =
        return this.name

