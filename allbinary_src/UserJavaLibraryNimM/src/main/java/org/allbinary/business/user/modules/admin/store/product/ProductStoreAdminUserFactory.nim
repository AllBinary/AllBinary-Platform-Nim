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
# package org.allbinary.business.user.modules.admin.store.product

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/business/user/UserFactoryInterface as UserFactoryInterfaceModule
export UserFactoryInterfaceModule
import org/allbinary/business/user/UserInterface as UserInterfaceModule
export UserInterfaceModule

type
    ProductStoreAdminUserFactory* = ref object of UserFactoryInterface

proc newProductStoreAdminUserFactory*(): ProductStoreAdminUserFactory
proc initProductStoreAdminUserFactory*(this: ProductStoreAdminUserFactory)
method getInstance*(this: ProductStoreAdminUserFactory): UserInterface {.discardable.}
method getInstance*(this: ProductStoreAdminUserFactory, hashMap: HashMap): UserInterface {.discardable.}

import org/allbinary/business/user/modules/admin/store/product/ProductStoreAdminUser as ProductStoreAdminUserModule
export ProductStoreAdminUserModule


proc initProductStoreAdminUserFactory*(this: ProductStoreAdminUserFactory) =
        discard
        discard

proc newProductStoreAdminUserFactory*(): ProductStoreAdminUserFactory =
    result = jnewNamed(ProductStoreAdminUserFactory(), "org.allbinary.business.user.modules.admin.store.product.ProductStoreAdminUserFactory")
    initProductStoreAdminUserFactory(result)

method getInstance*(this: ProductStoreAdminUserFactory): UserInterface {.discardable.} =
        return newProductStoreAdminUser()

method getInstance*(this: ProductStoreAdminUserFactory, hashMap: HashMap): UserInterface {.discardable.} =
        return newProductStoreAdminUser(hashMap)

