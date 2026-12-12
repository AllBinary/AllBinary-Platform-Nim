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
    UpsShippingModule* = ref object of ShippingInterface
        name*: string
        description*: string

proc newUpsShippingModule*(): UpsShippingModule
proc initUpsShippingModule*(this: UpsShippingModule)
method getCost*(this: UpsShippingModule, order: OrderInterface): Money {.discardable.}
method getDescription*(this: UpsShippingModule): string {.discardable.}
method getName*(this: UpsShippingModule): string {.discardable.}



# Java field initializers run after the base initializer
proc initFieldsUpsShippingModule(this: UpsShippingModule) =
    this.name = "UPS"
    this.description = "Brown Mail"
    discard

proc initUpsShippingModule*(this: UpsShippingModule) =
        this.initFieldsUpsShippingModule()
        discard

proc newUpsShippingModule*(): UpsShippingModule =
    result = jnewNamed(UpsShippingModule(), "org.allbinary.business.user.commerce.shipping.modules.UpsShippingModule")
    initUpsShippingModule(result)

method getCost*(this: UpsShippingModule, order: OrderInterface): Money {.discardable.} =
        return newMoney()

method getDescription*(this: UpsShippingModule): string {.discardable.} =
        return this.description

method getName*(this: UpsShippingModule): string {.discardable.} =
        return this.name

