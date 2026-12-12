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
    BasicWeightShippingModule* = ref object of ShippingInterface
        commonStrings*: CommonStrings
        name*: string
        description*: string

proc newBasicWeightShippingModule*(): BasicWeightShippingModule
proc initBasicWeightShippingModule*(this: BasicWeightShippingModule)
method getCost*(this: BasicWeightShippingModule, order: OrderInterface): Money {.discardable.}
method getDescription*(this: BasicWeightShippingModule): string {.discardable.}
method getName*(this: BasicWeightShippingModule): string {.discardable.}

import org/allbinary/business/user/commerce/inventory/basket/BasketInterface as BasketInterfaceModule
export BasketInterfaceModule


# Java field initializers run after the base initializer
proc initFieldsBasicWeightShippingModule(this: BasicWeightShippingModule) =
    this.commonStrings = CommonStrings.getInstance()
    this.name = "Basic Shipping (5 to 7 working days)"
    this.description = "We will soon provide a variety of shipping methods."
    discard

proc initBasicWeightShippingModule*(this: BasicWeightShippingModule) =
        this.initFieldsBasicWeightShippingModule()
        discard

proc newBasicWeightShippingModule*(): BasicWeightShippingModule =
    result = jnewNamed(BasicWeightShippingModule(), "org.allbinary.business.user.commerce.shipping.modules.BasicWeightShippingModule")
    initBasicWeightShippingModule(result)

method getCost*(this: BasicWeightShippingModule, order: OrderInterface): Money {.discardable.} =
        var basket: BasketInterface = order.getBasket()
        var money: Money = newMoney()
        money.add(basket.getTotalWeight())
        money.multiply(1)
        money.add("3.50")
        return money

method getDescription*(this: BasicWeightShippingModule): string {.discardable.} =
        return this.description

method getName*(this: BasicWeightShippingModule): string {.discardable.} =
        return this.name

