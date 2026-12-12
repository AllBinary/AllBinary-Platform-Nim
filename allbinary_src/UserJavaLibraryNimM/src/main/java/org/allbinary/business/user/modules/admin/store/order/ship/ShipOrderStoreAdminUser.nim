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
# package org.allbinary.business.user.modules.admin.store.order.ship

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/business/user/modules/User as UserModule
export UserModule
import org/allbinary/logic/communication/http/request/session/WeblisketSessionInterface as WeblisketSessionInterfaceModule
export WeblisketSessionInterfaceModule

type
    ShipOrderStoreAdminUser* = ref object of User

proc newShipOrderStoreAdminUser*(): ShipOrderStoreAdminUser
proc newShipOrderStoreAdminUser*(userHashMap: HashMap): ShipOrderStoreAdminUser
proc initShipOrderStoreAdminUser*(this: ShipOrderStoreAdminUser)
proc initShipOrderStoreAdminUser*(this: ShipOrderStoreAdminUser, userHashMap: HashMap)
method validateSession*(this: ShipOrderStoreAdminUser, weblisketSession: WeblisketSessionInterface)
method updateSession*(this: ShipOrderStoreAdminUser, weblisketSession: WeblisketSessionInterface)



proc initShipOrderStoreAdminUser*(this: ShipOrderStoreAdminUser) =
        initUser(this)

proc newShipOrderStoreAdminUser*(): ShipOrderStoreAdminUser =
    result = jnewNamed(ShipOrderStoreAdminUser(), "org.allbinary.business.user.modules.admin.store.order.ship.ShipOrderStoreAdminUser")
    initShipOrderStoreAdminUser(result)

proc initShipOrderStoreAdminUser*(this: ShipOrderStoreAdminUser, userHashMap: HashMap) =
        initUser(this, userHashMap)

proc newShipOrderStoreAdminUser*(userHashMap: HashMap): ShipOrderStoreAdminUser =
    result = jnewNamed(ShipOrderStoreAdminUser(), "org.allbinary.business.user.modules.admin.store.order.ship.ShipOrderStoreAdminUser")
    initShipOrderStoreAdminUser(result, userHashMap)

method validateSession*(this: ShipOrderStoreAdminUser, weblisketSession: WeblisketSessionInterface) =
        jSuperStatement(procCall(User(this).validateSession(weblisketSession)))
        this.updateSession(weblisketSession)

method updateSession*(this: ShipOrderStoreAdminUser, weblisketSession: WeblisketSessionInterface) =
        weblisketSession.setStoreName(this.getPermissions())

when declared(newShipOrderStoreAdminUserHook0):
    newShipOrderStoreAdminUserHook0 = proc (): User = newShipOrderStoreAdminUser()

when declared(newShipOrderStoreAdminUserHook1):
    newShipOrderStoreAdminUserHook1 = proc (userHashMap: HashMap): User = newShipOrderStoreAdminUser(userHashMap)

