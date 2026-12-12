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
# package org.allbinary.business.user.modules.admin.store.order.ship

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/business/user/UserFactoryInterface as UserFactoryInterfaceModule
export UserFactoryInterfaceModule
import org/allbinary/business/user/UserInterface as UserInterfaceModule
export UserInterfaceModule

type
    ShipOrderStoreAdminUserFactory* = ref object of UserFactoryInterface

proc newShipOrderStoreAdminUserFactory*(): ShipOrderStoreAdminUserFactory
proc initShipOrderStoreAdminUserFactory*(this: ShipOrderStoreAdminUserFactory)
method getInstance*(this: ShipOrderStoreAdminUserFactory): UserInterface {.discardable.}
method getInstance*(this: ShipOrderStoreAdminUserFactory, hashMap: HashMap): UserInterface {.discardable.}

import org/allbinary/business/user/modules/admin/store/order/ship/ShipOrderStoreAdminUser as ShipOrderStoreAdminUserModule
export ShipOrderStoreAdminUserModule


proc initShipOrderStoreAdminUserFactory*(this: ShipOrderStoreAdminUserFactory) =
        discard
        discard

proc newShipOrderStoreAdminUserFactory*(): ShipOrderStoreAdminUserFactory =
    result = jnewNamed(ShipOrderStoreAdminUserFactory(), "org.allbinary.business.user.modules.admin.store.order.ship.ShipOrderStoreAdminUserFactory")
    initShipOrderStoreAdminUserFactory(result)

method getInstance*(this: ShipOrderStoreAdminUserFactory): UserInterface {.discardable.} =
        return newShipOrderStoreAdminUser()

method getInstance*(this: ShipOrderStoreAdminUserFactory, hashMap: HashMap): UserInterface {.discardable.} =
        return newShipOrderStoreAdminUser(hashMap)

