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
# package org.allbinary.business.user.modules.admin.store.order

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/business/user/UserFactoryInterface as UserFactoryInterfaceModule
export UserFactoryInterfaceModule
import org/allbinary/business/user/UserInterface as UserInterfaceModule
export UserInterfaceModule

type
    OrderStoreAdminUserFactory* = ref object of UserFactoryInterface

proc newOrderStoreAdminUserFactory*(): OrderStoreAdminUserFactory
proc initOrderStoreAdminUserFactory*(this: OrderStoreAdminUserFactory)
method getInstance*(this: OrderStoreAdminUserFactory): UserInterface {.discardable.}
method getInstance*(this: OrderStoreAdminUserFactory, hashMap: HashMap): UserInterface {.discardable.}

import org/allbinary/business/user/modules/admin/store/order/OrderStoreAdminUser as OrderStoreAdminUserModule
export OrderStoreAdminUserModule


proc initOrderStoreAdminUserFactory*(this: OrderStoreAdminUserFactory) =
        discard
        discard

proc newOrderStoreAdminUserFactory*(): OrderStoreAdminUserFactory =
    result = jnewNamed(OrderStoreAdminUserFactory(), "org.allbinary.business.user.modules.admin.store.order.OrderStoreAdminUserFactory")
    initOrderStoreAdminUserFactory(result)

method getInstance*(this: OrderStoreAdminUserFactory): UserInterface {.discardable.} =
        return newOrderStoreAdminUser()

method getInstance*(this: OrderStoreAdminUserFactory, hashMap: HashMap): UserInterface {.discardable.} =
        return newOrderStoreAdminUser(hashMap)

