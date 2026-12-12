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
# package org.allbinary.business.user.modules.customer.wholesale

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/business/user/modules/User as UserModule
export UserModule
import org/allbinary/logic/communication/http/request/session/WeblisketSessionInterface as WeblisketSessionInterfaceModule
export WeblisketSessionInterfaceModule

type
    WholesaleUser* = ref object of User

proc newWholesaleUser*(): WholesaleUser
proc newWholesaleUser*(userHashMap: HashMap): WholesaleUser
proc initWholesaleUser*(this: WholesaleUser)
proc initWholesaleUser*(this: WholesaleUser, userHashMap: HashMap)
method validateSession*(this: WholesaleUser, weblisketSession: WeblisketSessionInterface)
method updateSession*(this: WholesaleUser, weblisketSession: WeblisketSessionInterface)



proc initWholesaleUser*(this: WholesaleUser) =
        initUser(this)

proc newWholesaleUser*(): WholesaleUser =
    result = jnewNamed(WholesaleUser(), "org.allbinary.business.user.modules.customer.wholesale.WholesaleUser")
    initWholesaleUser(result)

proc initWholesaleUser*(this: WholesaleUser, userHashMap: HashMap) =
        initUser(this, userHashMap)

proc newWholesaleUser*(userHashMap: HashMap): WholesaleUser =
    result = jnewNamed(WholesaleUser(), "org.allbinary.business.user.modules.customer.wholesale.WholesaleUser")
    initWholesaleUser(result, userHashMap)

method validateSession*(this: WholesaleUser, weblisketSession: WeblisketSessionInterface) =
        jSuperStatement(procCall(User(this).validateSession(weblisketSession)))
        this.updateSession(weblisketSession)

method updateSession*(this: WholesaleUser, weblisketSession: WeblisketSessionInterface) =
        weblisketSession.setStoreName(this.getPermissions())

when declared(newWholesaleUserHook0):
    newWholesaleUserHook0 = proc (): User = newWholesaleUser()

when declared(newWholesaleUserHook1):
    newWholesaleUserHook1 = proc (userHashMap: HashMap): User = newWholesaleUser(userHashMap)

