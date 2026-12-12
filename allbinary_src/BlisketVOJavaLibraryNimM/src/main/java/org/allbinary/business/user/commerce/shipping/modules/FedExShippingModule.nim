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
    FedExShippingModule* = ref object of ShippingInterface
        name*: string
        description*: string

proc newFedExShippingModule*(): FedExShippingModule
proc initFedExShippingModule*(this: FedExShippingModule)
method getCost*(this: FedExShippingModule, order: OrderInterface): Money {.discardable.}
method getDescription*(this: FedExShippingModule): string {.discardable.}
method getName*(this: FedExShippingModule): string {.discardable.}



# Java field initializers run after the base initializer
proc initFieldsFedExShippingModule(this: FedExShippingModule) =
    this.name = "FedEx"
    this.description = "Fast Mail"
    discard

proc initFedExShippingModule*(this: FedExShippingModule) =
        this.initFieldsFedExShippingModule()
        discard

proc newFedExShippingModule*(): FedExShippingModule =
    result = jnewNamed(FedExShippingModule(), "org.allbinary.business.user.commerce.shipping.modules.FedExShippingModule")
    initFedExShippingModule(result)

method getCost*(this: FedExShippingModule, order: OrderInterface): Money {.discardable.} =
        return newMoney()

method getDescription*(this: FedExShippingModule): string {.discardable.} =
        return this.description

method getName*(this: FedExShippingModule): string {.discardable.} =
        return this.name

