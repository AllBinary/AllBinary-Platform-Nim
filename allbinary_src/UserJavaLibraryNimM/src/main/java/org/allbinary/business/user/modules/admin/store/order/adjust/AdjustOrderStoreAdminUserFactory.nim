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
# package org.allbinary.business.user.modules.admin.store.order.adjust

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/business/user/UserFactoryInterface as UserFactoryInterfaceModule
export UserFactoryInterfaceModule
import org/allbinary/business/user/UserInterface as UserInterfaceModule
export UserInterfaceModule

type
    AdjustOrderStoreAdminUserFactory* = ref object of UserFactoryInterface

proc newAdjustOrderStoreAdminUserFactory*(): AdjustOrderStoreAdminUserFactory
proc initAdjustOrderStoreAdminUserFactory*(this: AdjustOrderStoreAdminUserFactory)
method getInstance*(this: AdjustOrderStoreAdminUserFactory): UserInterface {.discardable.}
method getInstance*(this: AdjustOrderStoreAdminUserFactory, hashMap: HashMap): UserInterface {.discardable.}

import org/allbinary/business/user/modules/admin/store/order/adjust/AdjustOrderStoreAdminUser as AdjustOrderStoreAdminUserModule
export AdjustOrderStoreAdminUserModule


proc initAdjustOrderStoreAdminUserFactory*(this: AdjustOrderStoreAdminUserFactory) =
        discard
        discard

proc newAdjustOrderStoreAdminUserFactory*(): AdjustOrderStoreAdminUserFactory =
    result = jnewNamed(AdjustOrderStoreAdminUserFactory(), "org.allbinary.business.user.modules.admin.store.order.adjust.AdjustOrderStoreAdminUserFactory")
    initAdjustOrderStoreAdminUserFactory(result)

method getInstance*(this: AdjustOrderStoreAdminUserFactory): UserInterface {.discardable.} =
        return newAdjustOrderStoreAdminUser()

method getInstance*(this: AdjustOrderStoreAdminUserFactory, hashMap: HashMap): UserInterface {.discardable.} =
        return newAdjustOrderStoreAdminUser(hashMap)

