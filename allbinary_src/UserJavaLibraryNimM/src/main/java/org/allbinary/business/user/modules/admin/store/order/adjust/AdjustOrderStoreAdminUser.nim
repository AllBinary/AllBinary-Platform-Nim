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
import org/allbinary/business/user/modules/User as UserModule
export UserModule
import org/allbinary/logic/communication/http/request/session/WeblisketSessionInterface as WeblisketSessionInterfaceModule
export WeblisketSessionInterfaceModule

type
    AdjustOrderStoreAdminUser* = ref object of User

proc newAdjustOrderStoreAdminUser*(): AdjustOrderStoreAdminUser
proc newAdjustOrderStoreAdminUser*(userHashMap: HashMap): AdjustOrderStoreAdminUser
proc initAdjustOrderStoreAdminUser*(this: AdjustOrderStoreAdminUser)
proc initAdjustOrderStoreAdminUser*(this: AdjustOrderStoreAdminUser, userHashMap: HashMap)
method validateSession*(this: AdjustOrderStoreAdminUser, weblisketSession: WeblisketSessionInterface)
method updateSession*(this: AdjustOrderStoreAdminUser, weblisketSession: WeblisketSessionInterface)



proc initAdjustOrderStoreAdminUser*(this: AdjustOrderStoreAdminUser) =
        initUser(this)

proc newAdjustOrderStoreAdminUser*(): AdjustOrderStoreAdminUser =
    result = jnewNamed(AdjustOrderStoreAdminUser(), "org.allbinary.business.user.modules.admin.store.order.adjust.AdjustOrderStoreAdminUser")
    initAdjustOrderStoreAdminUser(result)

proc initAdjustOrderStoreAdminUser*(this: AdjustOrderStoreAdminUser, userHashMap: HashMap) =
        initUser(this, userHashMap)

proc newAdjustOrderStoreAdminUser*(userHashMap: HashMap): AdjustOrderStoreAdminUser =
    result = jnewNamed(AdjustOrderStoreAdminUser(), "org.allbinary.business.user.modules.admin.store.order.adjust.AdjustOrderStoreAdminUser")
    initAdjustOrderStoreAdminUser(result, userHashMap)

method validateSession*(this: AdjustOrderStoreAdminUser, weblisketSession: WeblisketSessionInterface) =
        jSuperStatement(procCall(User(this).validateSession(weblisketSession)))
        this.updateSession(weblisketSession)

method updateSession*(this: AdjustOrderStoreAdminUser, weblisketSession: WeblisketSessionInterface) =
        weblisketSession.setStoreName(this.getPermissions())

when declared(newAdjustOrderStoreAdminUserHook0):
    newAdjustOrderStoreAdminUserHook0 = proc (): User = newAdjustOrderStoreAdminUser()

when declared(newAdjustOrderStoreAdminUserHook1):
    newAdjustOrderStoreAdminUserHook1 = proc (userHashMap: HashMap): User = newAdjustOrderStoreAdminUser(userHashMap)

