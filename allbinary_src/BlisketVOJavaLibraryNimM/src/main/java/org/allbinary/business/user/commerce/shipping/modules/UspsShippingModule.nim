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
import org/allbinary/business/user/commerce/shipping/modules/ShippingInterface as ShippingInterfaceModule
export ShippingInterfaceModule

type
    UspsShippingModule* = ref object of ShippingInterface
        name*: string
        description*: string

proc newUspsShippingModule*(): UspsShippingModule
proc initUspsShippingModule*(this: UspsShippingModule)
method getCost*(this: UspsShippingModule, order: OrderInterface): Money {.discardable.}
method getDescription*(this: UspsShippingModule): string {.discardable.}
method getName*(this: UspsShippingModule): string {.discardable.}



# Java field initializers run after the base initializer
proc initFieldsUspsShippingModule(this: UspsShippingModule) =
    this.name = "USPS"
    this.description = "Snail Mail"
    discard

proc initUspsShippingModule*(this: UspsShippingModule) =
        this.initFieldsUspsShippingModule()
        discard

proc newUspsShippingModule*(): UspsShippingModule =
    result = jnewNamed(UspsShippingModule(), "org.allbinary.business.user.commerce.shipping.modules.UspsShippingModule")
    initUspsShippingModule(result)

method getCost*(this: UspsShippingModule, order: OrderInterface): Money {.discardable.} =
        return newMoney()

method getDescription*(this: UspsShippingModule): string {.discardable.} =
        return this.description

method getName*(this: UspsShippingModule): string {.discardable.} =
        return this.name

