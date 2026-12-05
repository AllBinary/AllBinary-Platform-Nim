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
# package org.allbinary.data.tables.user.commerce.inventory.item

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/context/modules/storefront/StoreFrontInterface as StoreFrontInterfaceModule
export StoreFrontInterfaceModule
import org/allbinary/business/user/commerce/inventory/item/ItemInterface as ItemInterfaceModule
export ItemInterfaceModule
import org/allbinary/data/tables/BasicDataTableInterface as BasicDataTableInterfaceModule
export BasicDataTableInterfaceModule

type
    InventoryEntityInterface* = ref object of BasicDataTableInterface

proc newInventoryEntityInterface*(): InventoryEntityInterface = InventoryEntityInterface()

import org/allbinary/business/user/commerce/money/MoneyException as MoneyExceptionModule
export MoneyExceptionModule


method getItem*(this: InventoryEntityInterface, id: string): ItemInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "getItem")

method getItems*(this: InventoryEntityInterface, storeFrontInterface: StoreFrontInterface): BasicArrayList {.base, discardable.} =
        raise newJException("AbstractMethodError", "getItems")

method getWeight*(this: InventoryEntityInterface, id: string): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getWeight")

method deleteWhere*(this: InventoryEntityInterface, key: string, value: string) {.base.} =
        raise newJException("AbstractMethodError", "deleteWhere")

method insert*(this: InventoryEntityInterface, values: BasicArrayList) {.base.} =
        raise newJException("AbstractMethodError", "insert")

method update*(this: InventoryEntityInterface, updatedValues: HashMap) {.base.} =
        raise newJException("AbstractMethodError", "update")

