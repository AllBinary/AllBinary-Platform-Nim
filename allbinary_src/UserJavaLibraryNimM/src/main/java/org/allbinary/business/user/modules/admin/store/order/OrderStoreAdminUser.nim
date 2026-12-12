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
import org/allbinary/business/user/modules/User as UserModule
export UserModule
import org/allbinary/logic/communication/http/request/session/WeblisketSessionInterface as WeblisketSessionInterfaceModule
export WeblisketSessionInterfaceModule

type
    OrderStoreAdminUser* = ref object of User

proc newOrderStoreAdminUser*(): OrderStoreAdminUser
proc newOrderStoreAdminUser*(userHashMap: HashMap): OrderStoreAdminUser
proc initOrderStoreAdminUser*(this: OrderStoreAdminUser)
proc initOrderStoreAdminUser*(this: OrderStoreAdminUser, userHashMap: HashMap)
method validateSession*(this: OrderStoreAdminUser, weblisketSession: WeblisketSessionInterface)
method updateSession*(this: OrderStoreAdminUser, weblisketSession: WeblisketSessionInterface)



proc initOrderStoreAdminUser*(this: OrderStoreAdminUser) =
        initUser(this)

proc newOrderStoreAdminUser*(): OrderStoreAdminUser =
    result = jnewNamed(OrderStoreAdminUser(), "org.allbinary.business.user.modules.admin.store.order.OrderStoreAdminUser")
    initOrderStoreAdminUser(result)

proc initOrderStoreAdminUser*(this: OrderStoreAdminUser, userHashMap: HashMap) =
        initUser(this, userHashMap)

proc newOrderStoreAdminUser*(userHashMap: HashMap): OrderStoreAdminUser =
    result = jnewNamed(OrderStoreAdminUser(), "org.allbinary.business.user.modules.admin.store.order.OrderStoreAdminUser")
    initOrderStoreAdminUser(result, userHashMap)

method validateSession*(this: OrderStoreAdminUser, weblisketSession: WeblisketSessionInterface) =
        jSuperStatement(procCall(User(this).validateSession(weblisketSession)))
        this.updateSession(weblisketSession)

method updateSession*(this: OrderStoreAdminUser, weblisketSession: WeblisketSessionInterface) =
        weblisketSession.setStoreName(this.getPermissions())

when declared(newOrderStoreAdminUserHook0):
    newOrderStoreAdminUserHook0 = proc (): User = newOrderStoreAdminUser()

when declared(newOrderStoreAdminUserHook1):
    newOrderStoreAdminUserHook1 = proc (userHashMap: HashMap): User = newOrderStoreAdminUser(userHashMap)

