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
# package org.allbinary.business.user.commerce.inventory.basket

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Integer as IntegerModule
export IntegerModule
import java/util/HashMap as HashMapModule
export HashMapModule
import java/util/Set as SetModule
export SetModule
import org/allbinary/business/user/commerce/money/Money as MoneyModule
export MoneyModule

type
    BasketInterface* = ref object of JObject

proc newBasketInterface*(): BasketInterface = BasketInterface()

import org/allbinary/business/user/commerce/money/MoneyException as MoneyExceptionModule
export MoneyExceptionModule


method addItem*(this: BasketInterface, id: string, num: string) {.base.} =
        raise newJException("AbstractMethodError", "addItem")

method removeItem*(this: BasketInterface, id: string) {.base.} =
        raise newJException("AbstractMethodError", "removeItem")

method adjustItem*(this: BasketInterface, id: string, num: string) {.base.} =
        raise newJException("AbstractMethodError", "adjustItem")

method getTotalWeight*(this: BasketInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getTotalWeight")

method getNumberOfItems*(this: BasketInterface): int32 {.base, discardable.} =
        raise newJException("AbstractMethodError", "getNumberOfItems")

method getIds*(this: BasketInterface): Set {.base, discardable.} =
        raise newJException("AbstractMethodError", "getIds")

method getItems*(this: BasketInterface): HashMap {.base, discardable.} =
        raise newJException("AbstractMethodError", "getItems")

method getNumberOf*(this: BasketInterface, product: string): int32 {.base, discardable.} =
        raise newJException("AbstractMethodError", "getNumberOf")

method getSubTotal*(this: BasketInterface): Money {.base, discardable.} =
        raise newJException("AbstractMethodError", "getSubTotal")

