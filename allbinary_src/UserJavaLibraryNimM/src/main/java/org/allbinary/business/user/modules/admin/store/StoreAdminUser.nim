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
import org/allbinary/business/user/modules/User as UserModule
export UserModule
import org/allbinary/logic/communication/http/request/session/WeblisketSessionInterface as WeblisketSessionInterfaceModule
export WeblisketSessionInterfaceModule

type
    StoreAdminUser* = ref object of User

proc newStoreAdminUser*(): StoreAdminUser
proc newStoreAdminUser*(userHashMap: HashMap): StoreAdminUser
proc initStoreAdminUser*(this: StoreAdminUser)
proc initStoreAdminUser*(this: StoreAdminUser, userHashMap: HashMap)
method validateSession*(this: StoreAdminUser, weblisketSession: WeblisketSessionInterface)
method updateSession*(this: StoreAdminUser, weblisketSession: WeblisketSessionInterface)



proc initStoreAdminUser*(this: StoreAdminUser) =
        initUser(this)

proc newStoreAdminUser*(): StoreAdminUser =
    result = jnewNamed(StoreAdminUser(), "org.allbinary.business.user.modules.admin.store.StoreAdminUser")
    initStoreAdminUser(result)

proc initStoreAdminUser*(this: StoreAdminUser, userHashMap: HashMap) =
        initUser(this, userHashMap)

proc newStoreAdminUser*(userHashMap: HashMap): StoreAdminUser =
    result = jnewNamed(StoreAdminUser(), "org.allbinary.business.user.modules.admin.store.StoreAdminUser")
    initStoreAdminUser(result, userHashMap)

method validateSession*(this: StoreAdminUser, weblisketSession: WeblisketSessionInterface) =
        jSuperStatement(procCall(User(this).validateSession(weblisketSession)))
        this.updateSession(weblisketSession)

method updateSession*(this: StoreAdminUser, weblisketSession: WeblisketSessionInterface) =
        weblisketSession.setStoreName(this.getPermissions())

when declared(newStoreAdminUserHook0):
    newStoreAdminUserHook0 = proc (): User = newStoreAdminUser()

when declared(newStoreAdminUserHook1):
    newStoreAdminUserHook1 = proc (userHashMap: HashMap): User = newStoreAdminUser(userHashMap)

