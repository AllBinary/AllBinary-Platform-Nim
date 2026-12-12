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
import org/allbinary/business/user/modules/User as UserModule
export UserModule
import org/allbinary/logic/communication/http/request/session/WeblisketSessionInterface as WeblisketSessionInterfaceModule
export WeblisketSessionInterfaceModule

type
    ProductStoreAdminUser* = ref object of User

proc newProductStoreAdminUser*(): ProductStoreAdminUser
proc newProductStoreAdminUser*(userHashMap: HashMap): ProductStoreAdminUser
proc initProductStoreAdminUser*(this: ProductStoreAdminUser)
proc initProductStoreAdminUser*(this: ProductStoreAdminUser, userHashMap: HashMap)
method validateSession*(this: ProductStoreAdminUser, weblisketSession: WeblisketSessionInterface)
method updateSession*(this: ProductStoreAdminUser, weblisketSession: WeblisketSessionInterface)



proc initProductStoreAdminUser*(this: ProductStoreAdminUser) =
        initUser(this)

proc newProductStoreAdminUser*(): ProductStoreAdminUser =
    result = jnewNamed(ProductStoreAdminUser(), "org.allbinary.business.user.modules.admin.store.product.ProductStoreAdminUser")
    initProductStoreAdminUser(result)

proc initProductStoreAdminUser*(this: ProductStoreAdminUser, userHashMap: HashMap) =
        initUser(this, userHashMap)

proc newProductStoreAdminUser*(userHashMap: HashMap): ProductStoreAdminUser =
    result = jnewNamed(ProductStoreAdminUser(), "org.allbinary.business.user.modules.admin.store.product.ProductStoreAdminUser")
    initProductStoreAdminUser(result, userHashMap)

method validateSession*(this: ProductStoreAdminUser, weblisketSession: WeblisketSessionInterface) =
        jSuperStatement(procCall(User(this).validateSession(weblisketSession)))
        this.updateSession(weblisketSession)

method updateSession*(this: ProductStoreAdminUser, weblisketSession: WeblisketSessionInterface) =
        weblisketSession.setStoreName(this.getPermissions())

when declared(newProductStoreAdminUserHook0):
    newProductStoreAdminUserHook0 = proc (): User = newProductStoreAdminUser()

when declared(newProductStoreAdminUserHook1):
    newProductStoreAdminUserHook1 = proc (userHashMap: HashMap): User = newProductStoreAdminUser(userHashMap)

