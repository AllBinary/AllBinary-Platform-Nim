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
import org/allbinary/business/user/modules/User as UserModule
export UserModule
import org/allbinary/logic/communication/http/request/session/WeblisketSessionInterface as WeblisketSessionInterfaceModule
export WeblisketSessionInterfaceModule

type
    CustomerStoreAdminUser* = ref object of User

proc newCustomerStoreAdminUser*(): CustomerStoreAdminUser
proc newCustomerStoreAdminUser*(userHashMap: HashMap): CustomerStoreAdminUser
proc initCustomerStoreAdminUser*(this: CustomerStoreAdminUser)
proc initCustomerStoreAdminUser*(this: CustomerStoreAdminUser, userHashMap: HashMap)
method validateSession*(this: CustomerStoreAdminUser, weblisketSession: WeblisketSessionInterface)
method updateSession*(this: CustomerStoreAdminUser, weblisketSession: WeblisketSessionInterface)



proc initCustomerStoreAdminUser*(this: CustomerStoreAdminUser) =
        initUser(this)

proc newCustomerStoreAdminUser*(): CustomerStoreAdminUser =
    result = jnewNamed(CustomerStoreAdminUser(), "org.allbinary.business.user.modules.admin.store.customer.CustomerStoreAdminUser")
    initCustomerStoreAdminUser(result)

proc initCustomerStoreAdminUser*(this: CustomerStoreAdminUser, userHashMap: HashMap) =
        initUser(this, userHashMap)

proc newCustomerStoreAdminUser*(userHashMap: HashMap): CustomerStoreAdminUser =
    result = jnewNamed(CustomerStoreAdminUser(), "org.allbinary.business.user.modules.admin.store.customer.CustomerStoreAdminUser")
    initCustomerStoreAdminUser(result, userHashMap)

method validateSession*(this: CustomerStoreAdminUser, weblisketSession: WeblisketSessionInterface) =
        jSuperStatement(procCall(User(this).validateSession(weblisketSession)))
        this.updateSession(weblisketSession)

method updateSession*(this: CustomerStoreAdminUser, weblisketSession: WeblisketSessionInterface) =
        weblisketSession.setStoreName(this.getPermissions())

when declared(newCustomerStoreAdminUserHook0):
    newCustomerStoreAdminUserHook0 = proc (): User = newCustomerStoreAdminUser()

when declared(newCustomerStoreAdminUserHook1):
    newCustomerStoreAdminUserHook1 = proc (userHashMap: HashMap): User = newCustomerStoreAdminUser(userHashMap)

