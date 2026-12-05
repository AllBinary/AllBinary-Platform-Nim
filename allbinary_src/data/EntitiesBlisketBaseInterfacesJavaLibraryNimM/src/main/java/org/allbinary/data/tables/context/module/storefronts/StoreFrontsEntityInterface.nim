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
# package org.allbinary.data.tables.context.module.storefronts

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/context/modules/storefront/StoreFrontInterface as StoreFrontInterfaceModule
export StoreFrontInterfaceModule
import org/allbinary/data/tables/BasicDataTableInterface as BasicDataTableInterfaceModule
export BasicDataTableInterfaceModule

type
    StoreFrontsEntityInterface* = ref object of BasicDataTableInterface

proc newStoreFrontsEntityInterface*(): StoreFrontsEntityInterface = StoreFrontsEntityInterface()



method getStoreFrontInterface*(this: StoreFrontsEntityInterface, name: string): StoreFrontInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "getStoreFrontInterface")

method getStoreFrontNames*(this: StoreFrontsEntityInterface): BasicArrayList {.base, discardable.} =
        raise newJException("AbstractMethodError", "getStoreFrontNames")

method delete*(this: StoreFrontsEntityInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "delete")

method insert*(this: StoreFrontsEntityInterface, values: BasicArrayList) {.base.} =
        raise newJException("AbstractMethodError", "insert")

method update*(this: StoreFrontsEntityInterface, updatedValues: HashMap) {.base.} =
        raise newJException("AbstractMethodError", "update")

