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
# package org.allbinary.business.user.modules.admin.store.customer

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/business/user/UserFactoryInterface as UserFactoryInterfaceModule
export UserFactoryInterfaceModule
import org/allbinary/business/user/UserInterface as UserInterfaceModule
export UserInterfaceModule

type
    CustomerStoreAdminUserFactory* = ref object of UserFactoryInterface

proc newCustomerStoreAdminUserFactory*(): CustomerStoreAdminUserFactory
proc initCustomerStoreAdminUserFactory*(this: CustomerStoreAdminUserFactory)
method getInstance*(this: CustomerStoreAdminUserFactory): UserInterface {.discardable.}
method getInstance*(this: CustomerStoreAdminUserFactory, hashMap: HashMap): UserInterface {.discardable.}

import org/allbinary/business/user/modules/admin/store/customer/CustomerStoreAdminUser as CustomerStoreAdminUserModule
export CustomerStoreAdminUserModule


proc initCustomerStoreAdminUserFactory*(this: CustomerStoreAdminUserFactory) =
        discard
        discard

proc newCustomerStoreAdminUserFactory*(): CustomerStoreAdminUserFactory =
    result = jnewNamed(CustomerStoreAdminUserFactory(), "org.allbinary.business.user.modules.admin.store.customer.CustomerStoreAdminUserFactory")
    initCustomerStoreAdminUserFactory(result)

method getInstance*(this: CustomerStoreAdminUserFactory): UserInterface {.discardable.} =
        return newCustomerStoreAdminUser()

method getInstance*(this: CustomerStoreAdminUserFactory, hashMap: HashMap): UserInterface {.discardable.} =
        return newCustomerStoreAdminUser(hashMap)

