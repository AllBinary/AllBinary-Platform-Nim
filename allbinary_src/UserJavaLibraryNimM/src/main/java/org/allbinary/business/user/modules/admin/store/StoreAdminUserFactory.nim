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
# package org.allbinary.business.user.modules.admin.store

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/business/user/UserFactoryInterface as UserFactoryInterfaceModule
export UserFactoryInterfaceModule
import org/allbinary/business/user/UserInterface as UserInterfaceModule
export UserInterfaceModule

type
    StoreAdminUserFactory* = ref object of UserFactoryInterface

proc newStoreAdminUserFactory*(): StoreAdminUserFactory
proc initStoreAdminUserFactory*(this: StoreAdminUserFactory)
method getInstance*(this: StoreAdminUserFactory): UserInterface {.discardable.}
method getInstance*(this: StoreAdminUserFactory, hashMap: HashMap): UserInterface {.discardable.}

import org/allbinary/business/user/modules/admin/store/StoreAdminUser as StoreAdminUserModule
export StoreAdminUserModule


proc initStoreAdminUserFactory*(this: StoreAdminUserFactory) =
        discard
        discard

proc newStoreAdminUserFactory*(): StoreAdminUserFactory =
    result = jnewNamed(StoreAdminUserFactory(), "org.allbinary.business.user.modules.admin.store.StoreAdminUserFactory")
    initStoreAdminUserFactory(result)

method getInstance*(this: StoreAdminUserFactory): UserInterface {.discardable.} =
        return newStoreAdminUser()

method getInstance*(this: StoreAdminUserFactory, hashMap: HashMap): UserInterface {.discardable.} =
        return newStoreAdminUser(hashMap)

